From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] adms: fix build with c23
Date: Mon, 29 Dec 2025 09:35:39 +0000
Message-ID: <474585.rc2650568463@nixpkgs.nixlore.dev>
In-Reply-To: <474585.rc2650529454@nixpkgs.nixlore.dev>
References: <474585@nixpkgs.nixlore.dev> <474585.rc2650529454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474585#discussion_r2650568463
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/adms/package.nix b/pkgs/by-name/ad/adms/package.nix
> @@ -23,6 +23,13 @@ stdenv.mkDerivation rec {
>      sha256 = "0i37c9k6q1iglmzp9736rrgsnx7sw8xn3djqbbjw29zsyl3pf62c";
>    };
>  
> +  # fix build with c23
> +  #   admsXml.c:645:8: error: too many arguments to function 'verilogaparse'; expected 0, have 1
> +  postPatch = ''
> +    substituteInPlace admsXml/admsXml.c \
> +      --replace-fail 'verilogaparse(root())' 'verilogaparse()'

https://sources.debian.org/patches/adms/2.3.7-2/0002-fix-ftbfs-gcc-15.patch/

Debian did so. As seen in `verilogaYacc.y.in:1 %name-prefix "veriloga"`, and in  the [bison](https://github.com/akimd/bison/blob/25b3d0e1a3f97a33615099e4b211f3953990c203/lib/main.c#L24) source code, it's defined as void.
