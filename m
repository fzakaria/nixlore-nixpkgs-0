From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sun, 07 Sep 2025 22:05:10 +0000
Message-ID: <440271.rc2328864415@nixpkgs.nixlore.dev>
In-Reply-To: <440271.rc2328849104@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev> <440271.rc2328849104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#discussion_r2328864415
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

`broken` sounds like the way to go. Although frankly I can't imagine when we'd add other architectures for these that need LLVM without noticing that they don't work to do the bootstrap they're intended for, so I'm not sure how much value the check adds.

Can put up a PR in an hour or so.
