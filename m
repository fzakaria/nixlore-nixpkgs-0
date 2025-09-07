From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sun, 07 Sep 2025 23:52:20 +0000
Message-ID: <440271.rc2328899290@nixpkgs.nixlore.dev>
In-Reply-To: <440271.rc2328849104@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.rc2328849104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2328899290
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.2.4-binary.nix b/pkgs/development/compilers/ghc/9.2.4-binary.nix
> @@ -207,16 +204,15 @@ let
> [...]
>    ++ lib.optionals (stdenv.targetPlatform.linker == "cctools") [
>      targetPackages.stdenv.cc.bintools.bintools
>    ];
>  
>  in
>  
> +assert import ./common-have-ncg.nix { inherit lib stdenv version; };
> +

Fixed in https://github.com/NixOS/nixpkgs/pull/441069.
