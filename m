From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:32:21 +0000
Message-ID: <440534.rc2326239478@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326239478
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix b/pkgs/by-name/op/opencl-clang/llvm/llvm/default.nix
> @@ -0,0 +1,369 @@
> [...]
> +        (lib.cmakeBool "LLVM_INCLUDE_TESTS" finalAttrs.finalPackage.doCheck)
> +
> +        # LLVM depends on binutils only through libbfd/include/plugin-api.h, which
> +        # is meant to be a stable interface. Depend on that file directly rather
> +        # than through a build of BFD to break the dependency of clang on the target
> +        # triple. The result of this is that a single clang build can be used for
> +        # multiple targets.
> +        (lib.cmakeFeature "LLVM_BINUTILS_INCDIR" "${libbfd.plugin-api-header}/include")

The `binutils` LTO plugin will not be used for this use case.
