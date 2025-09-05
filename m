From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:41:36 +0000
Message-ID: <440534.rc2326271238@nixpkgs.nixlore.dev>
In-Reply-To: <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326271238
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix
> @@ -2,58 +2,74 @@
> [...]
>  let
> +  llvmPkgs =
> +    let
> +      llvmPkgs = callPackage ./llvm {
> +        buildLlvmTools = buildPackages.opencl-clang.llvmPkgs.tools;
> +        targetLlvmLibraries = targetPackages.opencl-clang.llvmPkgs.libraries or llvmPkgs.libraries;
> +        targetLlvm = targetPackages.opencl-clang.llvmPkgs.llvm or llvmPkgs.llvm;
> +        version = "15.0.7";

This should probably have an identifier to distinguish it from upstream LLVM and include the `opencl-clang` version. (Is it intended that 15.0.3 ≠ 15.0.7, though?)
