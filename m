From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Thu, 23 Oct 2025 14:32:14 +0000
Message-ID: <445668.rc2455359970@nixpkgs.nixlore.dev>
In-Reply-To: <445668.patch.2d6ca409d6a1@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.patch.2d6ca409d6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2455359970
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -295,30 +306,29 @@ let
> [...]
>        };
>  
>        clangWithLibcAndBasicRtAndLibcxx = wrapCCWith rec {
> -        cc = tools.clang-unwrapped;
> -        # This is used to build compiler-rt. Make sure to use the system libc++ on Darwin.
> -        libcxx = if stdenv.hostPlatform.isDarwin then darwin.libcxx else targetLlvmLibraries.libcxx;
> +        cc = llvmPackages.clang-unwrapped;
> +        libcxx = if stdenv.hostPlatform.isDarwin then darwin.libcxx else targetLlvmPackages.libcxx;

The comment got dropped here.
