From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:40:17 +0000
Message-ID: <440534.rc2326267266@nixpkgs.nixlore.dev>
In-Reply-To: <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326267266
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix
> @@ -2,58 +2,74 @@
> [...]
>      });
>  
> -  llvmPkgs = llvmPackages_15;
> -  inherit (llvmPkgs) llvm;
> +  llvm = addPatches "llvm" llvmPkgs.tools.libllvm;
>    spirv-llvm-translator' = spirv-llvm-translator.override { inherit llvm; };
> -  libclang = if buildWithPatches then passthru.libclang else llvmPkgs.libclang;
> +  libclang = addPatches "clang" llvmPkgs.libclang;

I don’t think it makes sense to use `overrideAttrs` to inject patches when you’re taking ownership of the whole packaging (especially since [we should be avoiding it in Nixpkgs anyway](https://github.com/NixOS/nixpkgs/pull/421201)). They can just be applied directly in the relevant derivations (probably only a single derivation, given what I said in another comment).
