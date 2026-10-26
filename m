From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Mon, 26 Oct 2026 19:36:38 +0000
Message-ID: <577231.rc4381634288@nixpkgs.nixlore.dev>
In-Reply-To: <577231.rc4348201395@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.rc4348201395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4381634288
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

Here is a permanent link: https://github.com/NixOS/nixpkgs/blob/b9d42978c1c77872c60cc1f025c19e32f9062eb7/pkgs/top-level/all-packages.nix#L5963
