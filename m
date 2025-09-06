From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 21:28:54 +0000
Message-ID: <440271.rc2328371588@nixpkgs.nixlore.dev>
In-Reply-To: <440271.rc2327107936@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.rc2327107936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2328371588
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
> @@ -429,7 +430,11 @@ stdenv.mkDerivation (
>          else
>            ./Cabal-3.2-3.4-paths-fix-cycle-aarch64-darwin.patch
>        )
> -    ];
> +    ]
> +
> +    ++ lib.optionals (lib.versionAtLeast version "9.4") (

I could do this, but is there any point, with versions below 9.4 due for removal anyway, and `autoreconfHook` used unconditionally in `common-hadrian.nix`?
