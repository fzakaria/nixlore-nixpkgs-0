From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.6.6-debian-binary for powerpc64le, too
Date: Sun, 15 Feb 2026 21:17:14 +0000
Message-ID: <489139.rc2809971967@nixpkgs.nixlore.dev>
In-Reply-To: <489139.rc2790294172@nixpkgs.nixlore.dev>
References: <489139@nixpkgs.nixlore.dev> <489139.rc2790294172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489139#discussion_r2809971967
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/haskell-packages.nix b/pkgs/top-level/haskell-packages.nix
> @@ -89,6 +90,14 @@ in
>    compiler = pkgs.lib.recurseIntoAttrs (
>      let
>        bb = pkgsBuildBuild.haskell;
> +
> +      # No bindist, "borrowing" the GHC from Debian
> +      useDebianBinaryOr =
> +        pkg:
> +        if lib.meta.availableOn stdenv.hostPlatform bb.packages.ghc966DebianBinary.ghc then

For better or worse, the conditions should be written out in `haskell-packages.nix`. We don't want to evaluate anything from `ghc966DebianBinary` unless we are actually going to use it.
