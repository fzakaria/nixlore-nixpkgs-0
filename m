From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [RFC]python-venv: append system python's home when activating python venv
Date: Tue, 04 Nov 2025 15:42:16 +0000
Message-ID: <458510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458510
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

follow https://github.com/NixOS/nixpkgs/pull/442540
FYI @mweinelt @imincik @gabyx @ruro

# The issue
now we can create python virtual env with system packages in nixos.
the common way we create a mixed python venv looks like
```
# Using --run for non-interactive execution, with $HOME/nixpkgs on latest master branch
> nix-shell -I nixpkgs=$HOME/nixpkgs -p "python3.withPackages (ps: [ps.pytest])" --run "python -m venv --system-site-packages venv"
> source venv/bin/activate

> cat $VIRTUAL_ENV/pyvenv.cfg
home = /nix/store/3h4nkzka4kj8lf7hywpiqjspf1h1pwx4-python3-3.13.9-env/bin
include-system-site-packages = true
version = 3.13.9
executable = /nix/store/3h4nkzka4kj8lf7hywpiqjspf1h1pwx4-python3-3.13.9-env/bin/python3.13
command = /nix/store/3h4nkzka4kj8lf7hywpiqjspf1h1pwx4-python3-3.13.9-env/bin/python -m venv --system-site-packages /home/qbisi/venv

> python -m pytest --version
pytest 8.4.2

> which pytest 
pytest not found

> nix-shell -I nixpkgs=$HOME/nixpkgs -p "python3.withPackages (ps: [ps.pytest])"
> which pytest
/nix/store/3h4nkzka4kj8lf7hywpiqjspf1h1pwx4-python3-3.13.9-env/bin/pytest
```
We can make use of the system python3Packages.pytest package after venv activation. However, we can't call the pytest script directly since base python's home path (see pyvenv.cfg) is not appended to PATH. Although we have access to pytest from the temporary interactive nix shell, we lost access to pytest when we exit the shell.

# The sollution

read pyvenv.cfg, if system site packages are enabled, prepend the system's Python home to PATH so global Python scripts remain accessible.

## modify activate script
this is the most favorable, i open this issue mainly to discuss whether we can upstream this change to upstream cpython/pypy/uv.
```
diff --git a/Lib/venv/scripts/common/activate b/Lib/venv/scripts/common/activate
index 70673a265d4..5554217dc41 100644
--- a/Lib/venv/scripts/common/activate
+++ b/Lib/venv/scripts/common/activate
@@ -51,6 +51,28 @@ case "$(uname)" in
 esac
 
 _OLD_VIRTUAL_PATH="$PATH"
+
+PYVENV_CFG="$VIRTUAL_ENV/pyvenv.cfg"
+# Parse pyenv.cfg and store values in an associative array pyvenvConfig
+if [ -f "$PYVENV_CFG" ]; then
+    declare -A pyvenvConfig
+    while IFS='=' read -r key value; do
+        key=$(echo "$key" | xargs)
+        value=$(echo "$value" | xargs)
+        [ -z "$key" ] && continue
+        [ -z "$value" ] && continue
+        pyvenvConfig["$key"]="$value"
+    done < "$PYVENV_CFG"
+
+    # If system site packages are enabled, prepend the system's Python home
+    # to PATH so global Python scripts remain accessible.
+    include_sys="${pyvenvConfig[include-system-site-packages]:-false}"
+    home_path="${pyvenvConfig[home]:-}"
+    if [ "$include_sys" = "true" ] && [ -n "$home_path" ]; then
+        PATH="$home_path:$PATH"
+    fi
+fi
+
 PATH="$VIRTUAL_ENV/"__VENV_BIN_NAME__":$PATH"
 export PATH
```
## temporary solution
use a shell hook (only works for zsh)
```
# -----------------------------------------------------------------------------
# virtualenv-path-hook.zsh
# A Zsh plugin that reacts to Python virtualenv changes.
#
# When $VIRTUAL_ENV changes:
#   - If pyvenv.cfg exists and include-system-site-packages = true,
#     append its 'home' path to the original system PATH.
#   - Restores the original PATH on deactivate or env change.
#
# Author: crower-style version by ChatGPT
# -----------------------------------------------------------------------------

# Ensure we have add-zsh-hook
autoload -Uz add-zsh-hook

# -----------------------------------------------------------------------------
# Internal state
# -----------------------------------------------------------------------------
typeset -g __VENV_LAST_PATH=""
typeset -g __VENV_LAST_VIRTUAL_ENV=""

# -----------------------------------------------------------------------------
# Read a key=value from pyvenv.cfg
# -----------------------------------------------------------------------------
__venv_read_cfg() {
  local cfg="$1"
  local key="$2"
  awk -F' = ' -v key="$key" '$1 == key {print $2}' "$cfg" 2>/dev/null
}

# -----------------------------------------------------------------------------
# React when VIRTUAL_ENV changes
# -----------------------------------------------------------------------------
__venv_on_change() {
  local old="$1"
  local new="$2"

  if [[ -n "$new" && -d "$new" ]]; then
    local cfg="$new/pyvenv.cfg"
    if [[ -f "$cfg" ]]; then
      local include_system
      include_system=$(__venv_read_cfg "$cfg" "include-system-site-packages")
      include_system=${include_system//[[:space:]]/}

      if [[ "$include_system" == "true" ]]; then
        local home_dir
        home_dir=$(__venv_read_cfg "$cfg" "home")
        home_dir=${home_dir//[[:space:]]/}
        if [[ -d "$home_dir" ]]; then
          export PATH="$PATH:$home_dir"
          print -P "%F{green}✅ include-system-site-packages=true → appended '$home_dir' to PATH%f"
        fi
      fi
    fi
  fi
}

# -----------------------------------------------------------------------------
# Hook function run before each prompt
# -----------------------------------------------------------------------------
__venv_precmd_hook() {
  if [[ "$VIRTUAL_ENV" != "$__VENV_LAST_VIRTUAL_ENV" ]]; then
    __venv_on_change "$__VENV_LAST_VIRTUAL_ENV" "$VIRTUAL_ENV"
    __VENV_LAST_VIRTUAL_ENV="$VIRTUAL_ENV"
  fi
}

# -----------------------------------------------------------------------------
# Register the hook
# -----------------------------------------------------------------------------
add-zsh-hook precmd __venv_precmd_hook
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/458510
