From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.compiler.ghc{8107{,Binary},928}: drop
Date: Sun, 07 Sep 2025 16:01:14 +0000
Message-ID: <440794.rc2328742738@nixpkgs.nixlore.dev>
In-Reply-To: <440794.rc2328601543@nixpkgs.nixlore.dev>
References: <440794@nixpkgs.nixlore.dev> <440794.rc2328601543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440794#discussion_r2328742738
X-GitHub-Login: sternenseemann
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

The fun has to stop somewhere! Unfortunately, Hackage packages are case sensitive and the database `hackage2nix` uses is file system based, so it is very difficult to regenerate the package set on Darwin. (The database cabal-install uses has since added cryptographic hashes for the tarballs, so we can potentially switch to that in the future though I suspect we need to remove packages first since hashes are only tracked for packages uploaded after some point in time, it seems.)



> Should I also be doing something about the `integer-simple` Hackage package that is, uh, marked broken? (Was any of that stuff _actually working_?)

integer-simple works fine, it's just bundled with GHC 8.10.7.
