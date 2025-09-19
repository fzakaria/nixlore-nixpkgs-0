From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Fri, 19 Sep 2025 10:23:40 +0000
Message-ID: <444249.rc2362460446@nixpkgs.nixlore.dev>
In-Reply-To: <444249.patch.5df6c9a28f1d@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev> <444249.patch.5df6c9a28f1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249#discussion_r2362460446
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -108,11 +105,7 @@ in
> [...]
>        ghc96 = compiler.ghc967;
>        ghc984 = callPackage ../development/compilers/ghc/9.8.4.nix {
> -        bootPkgs =
> -          if stdenv.buildPlatform.isAarch64 && stdenv.buildPlatform.isMusl then
> -            bb.packages.ghc984Binary
> -          else
> -            bb.packages.ghc963Binary;
> +        bootPkgs = if stdenv.buildPlatform.isi686 then bb.packages.ghc948 else bb.packages.ghc984Binary;

We could also switch to bootstrapping from `ghc948` here for all platforms. I didn't test it, yet, but with the "we'll want to create our own cross bindists for 9.4.8" plan, this is probably needed anyway.

This would currently make the bootstrap path longer, so this should only happen together with the stackage bump, bumping the default compiler to GHC 9.10. But it would be another step into the direction of simple, consistent, straight-forward bootstrap paths for all builds.
