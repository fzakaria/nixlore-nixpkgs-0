From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:24:09 +0000
Message-ID: <440534.rc2326222223@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326222223
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/compiler-rt/default.nix b/pkgs/by-name/op/opencl-clang/llvm/compiler-rt/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +    NIX_CFLAGS_LINK = "";
> +  };
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "COMPILER_RT_DEFAULT_TARGET_ONLY" true)
> +    (lib.cmakeFeature "CMAKE_C_COMPILER_TARGET" stdenv.hostPlatform.config)
> +    (lib.cmakeFeature "CMAKE_ASM_COMPILER_TARGET" stdenv.hostPlatform.config)
> +    (lib.cmakeFeature "SANITIZER_COMMON_CFLAGS" "-I${libxcrypt}/include")

No point building sanitizers or pulling in sanitizer dependencies for the use case here.
