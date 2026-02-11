From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild-ng: add --diff argument
Date: Wed, 11 Feb 2026 00:33:15 +0000
Message-ID: <489208.rc2790944332@nixpkgs.nixlore.dev>
In-Reply-To: <489208.patch.e3a7e3dcf536@nixpkgs.nixlore.dev>
References: <489208@nixpkgs.nixlore.dev> <489208.patch.e3a7e3dcf536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489208#discussion_r2790944332
X-GitHub-Login: thiagokokada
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

This is a no-no. Please add a `diff_closures` inside the `nix` package, and don't forget to pass the `NIX_FLAKE_ARGS` or something similar since otherwise this command will fail if the user doesn't have the experimental options enabled.
