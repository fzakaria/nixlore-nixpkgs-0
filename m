From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.tblgen: only install the tools we use
Date: Mon, 04 Aug 2025 12:10:15 +0000
Message-ID: <430770.rc2251287638@nixpkgs.nixlore.dev>
In-Reply-To: <430770.patch.cbe92242d016@nixpkgs.nixlore.dev>
References: <430770@nixpkgs.nixlore.dev> <430770.patch.cbe92242d016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430770#discussion_r2251287638
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/tblgen.nix b/pkgs/development/compilers/llvm/common/tblgen.nix
> @@ -118,8 +120,8 @@ let
>          ];
>  
>      installPhase = ''
> -      mkdir -p $out
> -      cp -ar bin $out/bin
> +      mkdir -p $out/bin
> +      cp "''${ninjaFlags[@]/#/bin/}" $out/bin

Not a fan of reusing `ninjaFlags` here, but I could live with a different binding that was used as the value of `ninjaFlags` and here, if you don't feel like doing the proper install targets is worth it.
