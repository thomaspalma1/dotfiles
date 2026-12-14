# ~/.zshrc: interactive Zsh configuration
#
# Sections, in load order (each one depends on the ones above it):
#   1. Oh My Zsh  - framework, fallback theme and plugins
#   2. Prompt     - Oh My Posh, which replaces the Oh My Zsh theme
#   3. Aliases    - defined after Oh My Zsh so they override its aliases
#   4. Functions
#   5. Local      - per-machine settings and secrets, not versioned

# -- 1. Oh My Zsh --
export ZSH="$HOME/.oh-my-zsh"   # Oh My Zsh installation directory
ZSH_THEME="robbyrussell"        # Fallback prompt when Oh My Posh is not installed

# zsh-autosuggestions and zsh-syntax-highlighting are not bundled with
# Oh My Zsh: clone them into $ZSH_CUSTOM/plugins. Keep syntax highlighting last.
plugins=(
  git                       # Git aliases and completion
  zsh-autosuggestions       # Suggest commands from history as you type
  zsh-syntax-highlighting   # Color commands while typing
)

source "$ZSH/oh-my-zsh.sh"

# -- 2. Prompt --
# Oh My Posh lives in ~/.local/bin, which ~/.profile adds to PATH at login.
if command -v oh-my-posh >/dev/null 2>&1; then
  eval "$(oh-my-posh init zsh --config 'https://github.com/JanDeDobbeleer/oh-my-posh/blob/main/themes/spaceship.omp.json')"
fi

# -- 3. Aliases --
# Navigation
alias cgh="cd $HOME/Documentos/GitHub"   # Go to the GitHub projects folder
# alias gh='cd ~/Documentos/GitHub && ls'

# Replacements for standard commands
# cat through bat, without pager or decorations. Debian and Ubuntu name the
# command batcat; other distributions, such as Fedora, name it bat.
if command -v batcat >/dev/null 2>&1; then
  alias cat='batcat --paging=never --style=plain'
elif command -v bat >/dev/null 2>&1; then
  alias cat='bat --paging=never --style=plain'
fi
alias diff='git --no-pager diff HEAD'             # Uncommitted changes (staged and unstaged) in the current repo

# Shortcuts
alias k='kubectl'

# -- 4. Functions --
# Copy standard input to the clipboard. Usage: echo "text" | ctrlc
ctrlc() {
  xclip -selection clipboard
}

# Download a video as MP4. Usage: download <url>
download() {
  yt-dlp -f "bv*[ext=mp4]+ba[ext=m4a]/b[ext=mp4]" "$1"
}

# -- 5. Local --
# Per-machine settings (PATH entries for tools such as Go or nvm) and secrets
# (tokens, API keys) go in ~/.zshrc.local, which is not versioned.
# Loaded last so it can override anything above.
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"
