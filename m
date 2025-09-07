From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 17:35:11 +0000
Message-ID: <440794.rc2328776926@nixpkgs.nixlore.dev>
In-Reply-To: <440794.rc2328601543@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.rc2328601543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328776926
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
> @@ -591,12 +581,6 @@ let
>        language-nix = released;
>        nix-paths = released;
>        titlecase = released;
> -      ghc-api-compat = [
> -        compilerNames.ghc8107
> -      ];

> Unfortunately, Hackage packages are case sensitive and the database `hackage2nix` uses is file system based, so it is very difficult to regenerate the package set on Darwin.

I do use a case‐sensitive `/nix/store` with a case‐sensitive `temp-dir = /nix/tmp`. So depending on where the database is, I could potentially make it work by setting `$TMPDIR` appropriately, I suppose.
