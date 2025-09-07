From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 09:56:42 +0000
Message-ID: <440794.rc2328603260@nixpkgs.nixlore.dev>
In-Reply-To: <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.patch.3b7e7e362b58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328603260
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
> @@ -506,7 +472,9 @@ stdenv.mkDerivation (
>      ''
>      # HACK: allow bootstrapping with GHC 8.10 which works fine, as we don't have
>      # binary 9.0 packaged. Bootstrapping with 9.2 is broken without hadrian.
> -    + lib.optionalString (lib.versions.majorMinor version == "9.4") ''
> +    #
> +    # TODO: Remove this, as we don’t do this any more.
> +    + ''

Why not here, does this cause rebuilds (?).
