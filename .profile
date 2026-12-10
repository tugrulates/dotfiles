# path
PATH="$PATH:$HOME/.local/bin"
PATH="$PATH:$HOME/.deno/bin"
if [ -d "$(python3 -m site --user-base)/bin" ]; then
    PATH="$PATH:$(python3 -m site --user-base)/bin"
fi
if [ -d /opt/homebrew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi
export PATH

# editor
if [[ -n $SSH_CONNECTION ]]; then
    EDITOR='vi'
elif command -v zed &>/dev/null; then
    EDITOR='zed --wait --add'
elif command -v code &>/dev/null; then
    EDITOR='code --wait'
else
    EDITOR='vi'
fi
export EDITOR

# gpg
export GPG_TTY=$(tty)

# telemetry
export DO_NOT_TRACK=1
export DISABLE_TELEMETRY=1
export ASTRO_TELEMETRY_DISABLED=1
export GH_TELEMETRY=0
export GLAB_SEND_TELEMETRY=0
export VERCEL_TELEMETRY_DISABLED=1
