From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild-ng: use typed CLI arguments
Date: Mon, 13 Apr 2026 08:46:33 +0000
Message-ID: <508503.rc3071827934@nixpkgs.nixlore.dev>
In-Reply-To: <508503.patch.8a2b787de887@nixpkgs.nixlore.dev>
References: <508503@nixpkgs.nixlore.dev> <508503.patch.8a2b787de887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508503#discussion_r3071827934
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -266,55 +278,65 @@ def parser_warn(msg: str) -> None:
> [...]
>          ):
> -            parser.error(f"--store-path cannot be used with '{args.action}'")
> -        if args.flake is None:
> +            parser.error(f"--store-path cannot be used with '{action}'")
> +        if flake is None:
>              # Disable flake auto-detection since we're using a pre-built store path
> -            args.flake = False
> +            flake = False

This is just an idea but I really wanted to move all those code from here to somewhere else. Conceptually this seems like it would be good to move to the new `NixOSRebuildArgs` data class, and we could have a new method like `def normalized_args` that would do all normalization and warns.

Not sure what you think though @limwa ?
