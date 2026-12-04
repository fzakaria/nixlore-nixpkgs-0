From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lib.systems: add ARM64EC MinGW and i686 LLVM MinGW
Date: Fri, 04 Dec 2026 17:59:16 +0000
Message-ID: <597544.rc4803724351@nixpkgs.nixlore.dev>
In-Reply-To: <597544.patch.7fcc60b1fb47@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev> <597544.patch.7fcc60b1fb47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544#discussion_r4803724351
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/mingw-w64/pthreads.nix b/pkgs/os-specific/windows/mingw-w64/pthreads.nix
> @@ -13,6 +13,11 @@ stdenv.mkDerivation {
>  
>    configureFlags = [ (lib.enableFeature withStatic "static") ];
>  
> +  env = lib.optionalAttrs (stdenv.hostPlatform.useLLVM or false) {
> +    # LLVM’s windres does not automatically pick up the libc path from the wrapped compiler.
> +    RCFLAGS = "--include-dir=${lib.getInclude stdenv.cc.libc}/include";
> +  };

> LLVM’s windres does not automatically pick up the libc path from the wrapped compiler.

That is a weird issue.. Probably best to investigate after this pr.
