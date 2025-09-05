From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:43:09 +0000
Message-ID: <440534.rc2326273542@nixpkgs.nixlore.dev>
In-Reply-To: <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326273542
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix
> @@ -2,58 +2,74 @@
> [...]
>      spirv-llvm-translator = spirv-llvm-translator';
> -    llvm = addPatches "llvm" llvmPkgs.llvm;
> -    libclang = addPatches "clang" llvmPkgs.libclang;
>  
>      clang-unwrapped = libclang.out;
>      clang = llvmPkgs.clang.override {
>        cc = clang-unwrapped;
>      };

This seems like a NOP override now? (But it probably makes sense to just drop it in favour of not using a custom wrapped Clang here.)
