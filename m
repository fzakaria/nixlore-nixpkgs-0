From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Wed, 08 Apr 2026 13:51:35 +0000
Message-ID: <506489.rc3051791149@nixpkgs.nixlore.dev>
In-Reply-To: <506489.patch.85b05720d343@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev> <506489.patch.85b05720d343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#discussion_r3051791149
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2102,6 +2102,63 @@ with haskellLib;
> [...]
> +    # this package also violated PVP with a breaking change on 0.1.5
> +    # https://github.com/Tritlo/duckdb-haskell/issues/6
> +    # https://github.com/Tritlo/duckdb-haskell/pull/11
> +    # TODO: remove patch once merged
> +    patches = (drv.patches or [ ]) ++ [
> +      (pkgs.fetchpatch2 {
> +        name = "abstract-rowparser-to-internal";
> +        url = "https://github.com/Tritlo/duckdb-haskell/compare/4ed900b...d470028.patch";

Why apply this patch when it has no upstream feedback? Rather downgrade the packages in questio to < 0.1.5
