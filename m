From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.tblgen: only install the tools we use
Date: Tue, 05 Aug 2025 18:26:36 +0000
Message-ID: <430770.rc2255039780@nixpkgs.nixlore.dev>
In-Reply-To: <430770.rc2251287638@nixpkgs.nixlore.dev>
References: <430770@nixpkgs.nixlore.dev> <430770.rc2251287638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430770#discussion_r2255039780
X-GitHub-Login: emilazy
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

Yeah, fair enough. Done.

I don’t know if we can even do the proper install targets, because several of these binaries have no separate install target. I think LLVM just expects you to build and install a full LLVM for host tools, which is… reasonable enough. But if we don’t want to do that, then hacks it is.
