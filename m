From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:32:31 +0000
Message-ID: <440534.rc2326240332@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326240332
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix b/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix
> @@ -0,0 +1,369 @@
> [...]
> +      ++ [
> +        (lib.cmakeBool "LLVM_INSTALL_UTILS" true) # Needed by rustc
> +        (lib.cmakeBool "LLVM_BUILD_TESTS" finalAttrs.finalPackage.doCheck)
> +        (lib.cmakeBool "LLVM_ENABLE_FFI" true)
> +        (lib.cmakeFeature "LLVM_HOST_TRIPLE" stdenv.hostPlatform.config)
> +        (lib.cmakeFeature "LLVM_DEFAULT_TARGET_TRIPLE" stdenv.hostPlatform.config)
> +        (lib.cmakeBool "LLVM_ENABLE_DUMP" true)
> +        (lib.cmakeBool "LLVM_ENABLE_TERMINFO" true)

Definitely not necessary here…
