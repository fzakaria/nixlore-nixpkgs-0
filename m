From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Tue, 27 Oct 2026 20:32:07 +0000
Message-ID: <577231.rc4393809201@nixpkgs.nixlore.dev>
In-Reply-To: <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.patch.76390bb2d75d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4393809201
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/fpc/default.nix b/pkgs/development/compilers/fpc/default.nix
> @@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
>  
>    glibc = stdenv.cc.libc.out;
>  
> +  # fpc only uses clang to assemble and link, so every cc-wrapper flag is reported as unused
> +  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
> +    NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument";
> +  };

Needs to be done in ither packages too, otherwise lets of spam in logs. 

Not sure is there a way to pass this flag downstream.
