From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: allow configuring gmp when cross compiling
Date: Sun, 18 Jan 2026 10:32:35 +0000
Message-ID: <481162.rc2702293679@nixpkgs.nixlore.dev>
In-Reply-To: <481162.patch.b6af0dc28ee0@nixpkgs.nixlore.dev>
References: <481162@nixpkgs.nixlore.dev> <481162.patch.b6af0dc28ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481162#discussion_r2702293679
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -50,7 +50,9 @@
>    # If enabled, GHC will be built with the GPL-free but slightly slower native
>    # bignum backend instead of the faster but GPLed gmp backend.
>    enableNativeBignum ?
> -    !(lib.meta.availableOn stdenv.hostPlatform gmp && lib.meta.availableOn stdenv.targetPlatform gmp)
> +    !(lib.meta.availableOn stdenv.hostPlatform gmp)
> +    || !(lib.meta.availableOn stdenv.targetPlatform gmp)
> +    || stdenv.targetPlatform.isStatic

This is a bad change. It is possible to build statically with GMP enabled and this may even be useful sometimes. It is also not a problem legally per se, you just have to ensure that it is possible for users to relink the resulting executable with another version of GMP. This is ostensibly possible when providing the user with the Nix expressions via overriding etc.
