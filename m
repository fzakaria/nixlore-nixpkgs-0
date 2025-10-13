From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Mon, 13 Oct 2025 15:20:26 +0000
Message-ID: <444249.rc2426653677@nixpkgs.nixlore.dev>
In-Reply-To: <444249.rc2362460446@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev> <444249.rc2362460446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249#discussion_r2426653677
X-GitHub-Login: sternenseemann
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

We have a native stdenv bootstrap for i686, so I really don't see why we should arbitrarily remove support for i686 when it is not very difficult to keep it around. We can debate whether it is time to say goodbye when we have a multilib stdenv, but I don't like removing it before we have a replacement.

Upstream has decent enough support for i686 for the moment and re-introducing support downstream is nontrivial.

> it’s gated on `bootstrapAvailable` – so affecting that is the mechanism we have to keep GHC out of closures.

This is true, but relying on `bootstrapAvailable` to keep closures minimal is not a good solution. This is a general problem with Nixpkgs that needs a different solution. Would we remove musl support in GHC to make the tew CI builds of musl packages cheaper?
