From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Fri, 26 Sep 2025 23:45:33 +0000
Message-ID: <444249.rc2383684588@nixpkgs.nixlore.dev>
In-Reply-To: <444249.rc2362460446@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev> <444249.rc2362460446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249#discussion_r2383684588
X-GitHub-Login: emilazy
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

There’s a general desire to reduce (and hopefully eventually eliminate through multilib or cross or similar) the `i686-linux` closure we have to build, to reduce its use of Hydra resources and to minimize the amount of `i686-linux`‐specific regressions we have to triage given its decreasing level of support in various upstreams. GHC is essentially optional for many packages, but it’s gated on `bootstrapAvailable` – so affecting that is the mechanism we have to keep GHC out of closures.

If @sternenseemann is okay with this PR if the bootstrap conditionals are restored then I’m also fine keeping it, though. Just seems like unnecessary complexity for something that isn’t being used, probably shouldn’t be used in anything we build on Hydra, and that clearly has problems already (the bootstrap failing is evidence of that).
