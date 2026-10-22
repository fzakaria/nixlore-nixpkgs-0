From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 13:22:04 +0000
Message-ID: <577231.rc4348835038@nixpkgs.nixlore.dev>
In-Reply-To: <577231.rc4348201395@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.rc4348201395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4348835038
X-GitHub-Login: 7c6f434c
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

Maybe add a comment then? A macOS-only gotcha forcing slightly less natural code sounds like a prime candidate to be messed up by Linux-only users like me whenever an update is not a pure version bump.
