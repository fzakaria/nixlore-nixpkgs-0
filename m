From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc9{24,63,84}Binary: drop unnecessary libnuma dep
Date: Mon, 13 Oct 2025 15:50:52 +0000
Message-ID: <451699.rc2426723797@nixpkgs.nixlore.dev>
In-Reply-To: <451699.rc2426706944@nixpkgs.nixlore.dev>
References: <451699@nixpkgs.nixlore.dev> <451699.rc2426706944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451699#discussion_r2426723797
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.8.4-binary.nix b/pkgs/development/compilers/ghc/9.8.4-binary.nix
> @@ -100,10 +100,6 @@ let
>              nixPackage = ncurses6;
>              fileToCheckFor = "libtinfo.so.6";
>            }
> -          {
> -            nixPackage = numactl;
> -            fileToCheckFor = null;
> -          }

I think it is preferrable to have the different `-binary.nix` file matching each other closely, so we can hopefully unify them soon without much difficulty. `numa` is still supported by GHC and may crop up again in the future. (Exception to the rule is ofc eliminating code relating to the make bindists.)
