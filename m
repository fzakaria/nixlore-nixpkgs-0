From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc{948,967,984,9101,9121,9122}: fix build with gcc15
Date: Tue, 30 Sep 2025 13:49:55 +0000
Message-ID: <447396.rc2391571735@nixpkgs.nixlore.dev>
In-Reply-To: <447396.rc2391519168@nixpkgs.nixlore.dev>
References: <447396@nixpkgs.nixlore.dev> <447396.rc2391519168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447396#discussion_r2391571735
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
> @@ -345,6 +345,17 @@ stdenv.mkDerivation (
>        })
>      ]
>  
> +    # Fix build with gcc15
> +    # https://gitlab.haskell.org/ghc/ghc/-/issues/25662
> +    # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13863
> +    ++ lib.optionals (version == "9.4.8") [

Done, thank you.
