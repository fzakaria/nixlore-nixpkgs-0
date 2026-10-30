From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazarus: add darwin support
Date: Fri, 30 Oct 2026 16:14:38 +0000
Message-ID: <577231.rc4425814587@nixpkgs.nixlore.dev>
In-Reply-To: <577231.rc4393809201@nixpkgs.nixlore.dev>
References: <577231@nixpkgs.nixlore.dev> <577231.rc4393809201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231#discussion_r4425814587
X-GitHub-Login: 7c6f434c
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

Hmm, I think you can define a hook to set up the environment, then every downstream consumer will load it and call it for every build input. Might be too much magic for this case.
