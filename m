From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 02:20:18 +0000
Message-ID: <489208.rc2791130755@nixpkgs.nixlore.dev>
In-Reply-To: <489208.rc2790944332@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.rc2790944332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2791130755
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
> @@ -321,6 +321,14 @@ def build_and_activate_system(
> [...]
>  
> +    if args.diff and args.action in (
> +        Action.SWITCH.value,
> +        Action.BOOT.value,
> +        Action.BUILD.value,
> +        Action.TEST.value
> +    ):
> +        nix.run_wrapper(["nix", "store", "diff-closures", "/run/current-system", path_to_config])

This should be fixed; sorry for the oversight, I forgot that the command was experimental.
