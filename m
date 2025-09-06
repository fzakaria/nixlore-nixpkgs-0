From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 11:53:54 +0000
Message-ID: <440271.rc2327107936@nixpkgs.nixlore.dev>
In-Reply-To: <440271.r3192387270@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.r3192387270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2327107936
X-GitHub-Login: sternenseemann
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

Can we float the check into a let, e.g. `hasLlvmPatches` and use that to conditionalize the `autoreconfHook` as well?
