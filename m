From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: flake repl: resolve flake url with `nix flake metadata`
Date: Tue, 28 Jul 2026 22:39:05 +0000
Message-ID: <546840.rc3669661083@nixpkgs.nixlore.dev>
In-Reply-To: <546840.patch.f914a7e33e5c@nixpkgs.nixlore.dev>
References: <546840@nixpkgs.nixlore.dev> <546840.patch.f914a7e33e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546840#discussion_r3669661083
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/nix.py
> @@ -576,12 +576,31 @@ def repl(build_attr: BuildAttr, nix_flags: Args | None = None) -> None:
>      run_wrapper([*run_args, *dict_to_flags(nix_flags)])
>  
>  
> +def get_flake_metadata(flake: Flake, flake_flags: Args | None = None) -> dict[str, Any]:

Can we please do not use `Any`? Declare a simple model using `TypedDict`. You don't need to declare the whole schema, just `resolvedUrl`.
