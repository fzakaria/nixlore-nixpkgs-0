From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 13:42:26 +0000
Message-ID: <487045.rc2777560623@nixpkgs.nixlore.dev>
In-Reply-To: <487045.r3767089662@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.r3767089662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2777560623
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -66,25 +70,81 @@ in
> [...]
> -              prevLibs ++ additionalLibs;
> -            extraPkgs = p: (cfg.extraPackages ++ lib.optionals (prev ? extraPkgs) (prev.extraPkgs p));
> +              if cfg.millennium.enable then
> +                ''
> +                  MILLENNIUM_VENV="$HOME/.local/share/millennium/.venv"
> +                  VENV_PYTHON="$MILLENNIUM_VENV/bin/python3.11"
> +                  EXPECTED_PYTHON=$(readlink -f "${pkgs.millennium.python}/bin/python3.11")
> +

The Millennium venv cleanup logic hardcodes `python3.11` in both `$MILLENNIUM_VENV/bin/...` and the expected store path. This will stop working when Nixpkgs bumps the default Python minor version (or if `pkgs.millennium.python` changes). Consider deriving the executable name/path from `pkgs.millennium.python` (or passing it explicitly) rather than hardcoding `3.11`.
