From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc{948,967,984,9102,9103,9121,9122}: backport patches for LLVM support
Date: Wed, 15 Oct 2025 15:26:11 +0000
Message-ID: <440774.rc2433019699@nixpkgs.nixlore.dev>
In-Reply-To: <440774.rc2431670247@nixpkgs.nixlore.dev>
References: <440774@nixpkgs.nixlore.dev> <440774.rc2431670247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440774#discussion_r2433019699
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
> @@ -386,7 +386,11 @@ stdenv.mkDerivation (
>        # elimination on aarch64-darwin. (see
>        # https://github.com/NixOS/nixpkgs/issues/140774 for details).
>        ./Cabal-at-least-3.6-paths-fix-cycle-aarch64-darwin.patch
> -    ];
> +    ]
> +
> +    ++ lib.optionals (lib.versionAtLeast version "9.4") (

Fixed, thanks.
