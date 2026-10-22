From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 12:45:37 +0000
Message-ID: <577231.rc4348461334@nixpkgs.nixlore.dev>
In-Reply-To: <577231.rc4348201395@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.rc4348201395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4348461334
X-GitHub-Login: Gordon01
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

Great question! I've tried this approach but unfortunately `$SDKROOT` does not expand to a real path when declared in env attrset and build fails. 

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L6087-L6098
