From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: allow deploying closures
Date: Wed, 21 Jan 2026 22:26:36 +0000
Message-ID: <482430.rc2714573821@nixpkgs.nixlore.dev>
In-Reply-To: <482430.patch.978a08c88fbd@nixpkgs.nixlore.dev>
References: <482430@nixpkgs.nixlore.dev> <482430.patch.978a08c88fbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482430#discussion_r2714573821
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/services.py
> @@ -297,6 +297,15 @@ def build_and_activate_system(
> [...]
> +        path_to_config = Path(args.store_path)
> +        # Copy closure to target host if needed
> +        if target_host:
> +            nix.copy_closure(
> +                path_to_config,
> +                to_host=target_host,
> +                copy_flags=grouped_nix_args.copy_flags,
> +            )

No need to check `target_host` here. `nix.copy_closure()` should do the right thing already.
