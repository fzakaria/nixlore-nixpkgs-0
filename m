From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: allow deploying closures
Date: Wed, 21 Jan 2026 22:23:40 +0000
Message-ID: <482430.rc2714566725@nixpkgs.nixlore.dev>
In-Reply-To: <482430.patch.978a08c88fbd@nixpkgs.nixlore.dev>
References: <482430@nixpkgs.nixlore.dev> <482430.patch.978a08c88fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482430#discussion_r2714566725
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -269,6 +274,21 @@ def parser_warn(msg: str) -> None:
> [...]
> +            Action.SWITCH.value,
> +            Action.BOOT.value,
> +            Action.TEST.value,
> +            Action.DRY_ACTIVATE.value,
> +        ):
> +            parser.error(f"--store-path cannot be used with '{args.action}'")
> +        # Disable flake auto-detection since we're using a pre-built store path
> +        args.flake = False

I don't like this. If `--flake` is incompatible with `--store-path` I would prefer to raise an error here.
