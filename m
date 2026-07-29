From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13: fix build with linux 7.1 headers
Date: Wed, 29 Jul 2026 19:18:06 +0000
Message-ID: <546868.rc3677390165@nixpkgs.nixlore.dev>
In-Reply-To: <546868.rc3674530372@nixpkgs.nixlore.dev>
References: <546868@nixpkgs.nixlore.dev> <546868.rc3674530372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546868#discussion_r3677390165
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -108,6 +108,13 @@ optionals noSysDirs (
> [...]
>  ## 2. Patches relevant on specific platforms ####################################
>  
> +## Linux
> +
> +# Linux 7.1 removed `linux/scc.h`.
> +# For GCC 14 and higher, there have already been releases with the fix.
> +# Original patch: https://github.com/llvm/llvm-project/commit/3dc4fd6dd41100f051a63642f449b16324389c96
> +++ optional (is13 && targetPlatform.isLinux) ./13/libsanitizer-fix-with-linux-7.1-headers.patch

Yeah, that works as well. I switched to fetching the LLVM patch directly. The vendored one was from GCC's git, but I don't know where I could fetch that one from. (That's also why I initially vendored.)
