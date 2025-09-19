From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Fri, 19 Sep 2025 18:34:50 +0000
Message-ID: <444249.rc2364071159@nixpkgs.nixlore.dev>
In-Reply-To: <444249.rc2362460446@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev> <444249.rc2362460446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249#discussion_r2364071159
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

Not sure if hosting GHC on `i686-linux` is relevant, since we only really maintain/build that platform for the sake of GPU drivers, Steam, and Wine, and at least `'flake:nixpkgs/nixos-unstable#legacyPackages.x86_64-linux.steam' does not depend on 'flake:nixpkgs/nixos-unstable#legacyPackages.x86_64-linux.pkgsi686Linux.ghc'`… so it may be fine to just let it break. (The long‐term hope is to do some kind of multilib thing so that we’re not pulling in so many build dependencies for the platform, in which case ShellCheck or Pandoc ending up in closures would not be a risk.)

That said, shortening Darwin bootstrap paths in return for lengthening `i686-linux` ones seems like a clear win for now to me, and rooting stuff back to 9.4.8 also seems plausible if that is in fact how we are going to end up bootstrapping new platforms (though the recent developments for LoongArch and PowerPC make me question that assumption).
