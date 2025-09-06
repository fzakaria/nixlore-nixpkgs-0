From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 11:47:01 +0000
Message-ID: <440271.rc2327085299@nixpkgs.nixlore.dev>
In-Reply-To: <440271.patch.1bda5b199d3b@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.patch.1bda5b199d3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2327085299
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
> @@ -193,8 +192,6 @@ let
>        ) binDistUsed.archSpecificLibraries
>      )).nixPackage;
>  
> -  useLLVM = !(import ./common-have-ncg.nix { inherit lib stdenv version; });

I think an explicit `assert (import ./common-have-ncg.nix { inherit lib stdenv version; })` would make sense.
