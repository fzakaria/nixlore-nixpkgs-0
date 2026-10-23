From: "r4v3n6101" <r4v3n6101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Fri, 23 Oct 2026 08:36:53 +0000
Message-ID: <577231.rc4357666591@nixpkgs.nixlore.dev>
In-Reply-To: <577231.rc4348201395@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.rc4348201395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4357666591
X-GitHub-Login: r4v3n6101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
> @@ -95,34 +130,10 @@ stdenv.mkDerivation rec {
> [...]
> -        "-lQt${qtVersion}Pas"
> -      ]
> -    );
> -  };
> +  env = { inherit LCL_PLATFORM; };
>  
>    preBuild = ''
> +    export NIX_LDFLAGS="${toString linkerFlags}"

+1 for this
It is common for macOS to specify $SDKROOT. I've seen it somewhere, probably in nixpkgs' telegram-desktop package
