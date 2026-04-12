From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: add warning on no updated channels
Date: Sun, 12 Apr 2026 18:28:13 +0000
Message-ID: <508121.rc3069960988@nixpkgs.nixlore.dev>
In-Reply-To: <508121.rc3069717597@nixpkgs.nixlore.dev>
References: <508121@nixpkgs.nixlore.dev> <508121.rc3069717597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508121#discussion_r3069960988
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/__init__.py
> @@ -323,6 +323,9 @@ def execute(argv: list[str]) -> None:
>      build_attr = BuildAttr.from_arg(args.attr, args.file)
>      flake = Flake.from_arg(args.flake, target_host)
>  
> +    if flake and (args.upgrade or args.upgrade_all):
> +        logger.warning("upgrading channels does not upgrade your flake-based system!");

Since this is a nit, I'll reply in kind: "flake" is not a proper noun, so it should not be capitalized.

https://nix.dev/manual/nix/2.34/command-ref/new-cli/nix3-flake
