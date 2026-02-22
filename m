From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.6.6-debian-binary for powerpc64le, too
Date: Sun, 22 Feb 2026 18:31:34 +0000
Message-ID: <489139.rc2838352251@nixpkgs.nixlore.dev>
In-Reply-To: <489139.rc2790294172@nixpkgs.nixlore.dev>
References: <489139@nixpkgs.nixlore.dev> <489139.rc2790294172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489139#discussion_r2838352251
X-GitHub-Login: nwf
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

Is such evaluation expensive?

ETA: tweaked the PR so that it asks the Debian ghc package from `9.6.6-debian-binary.nix‎` directly rather than going through the gyrations of building up and evaluating `packagesBuildBuild.haskell.ghc966DebianBinary.ghc` .
