From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:06 +0000
Message-ID: <487045.rc2766015880@nixpkgs.nixlore.dev>
In-Reply-To: <487045.r3753353633@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.r3753353633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015880
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -66,25 +70,74 @@ in
> [...]
> +                ''
> +                  MILLENNIUM_VENV="$HOME/.local/share/millennium/.venv"
> +                  VENV_PYTHON="$MILLENNIUM_VENV/bin/python3.11"
> +                  EXPECTED_PYTHON=$(readlink -f "${pkgs.millennium.python}/bin/python3.11")
> +
> +                  if [ -d "$MILLENNIUM_VENV" ]; then
> +                    if [ ! -x "$VENV_PYTHON" ] || [ "$(readlink -f "$VENV_PYTHON")" != "$EXPECTED_PYTHON" ]; then
> +                      rm -rf "$MILLENNIUM_VENV"

The shell script logic removes the Millennium venv if the Python version doesn't match, but there's a potential issue: if the directory exists but VENV_PYTHON doesn't exist (not executable), the readlink command on line 120 will fail. Consider adding error handling or checking if the file exists before attempting to readlink it. The condition should handle the case where the venv is corrupted or incomplete.
```suggestion
                    if [ ! -x "$VENV_PYTHON" ]; then
                      rm -rf "$MILLENNIUM_VENV"
                    else
                      CURRENT_PYTHON=$(readlink -f "$VENV_PYTHON" || true)
                      if [ "$CURRENT_PYTHON" != "$EXPECTED_PYTHON" ]; then
                        rm -rf "$MILLENNIUM_VENV"
                      fi
```
