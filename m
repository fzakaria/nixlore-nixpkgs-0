From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:40:55 +0000
Message-ID: <440534.rc2326269499@nixpkgs.nixlore.dev>
In-Reply-To: <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.patch.92c3937bc7ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326269499
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/package.nix b/pkgs/by-name/op/opencl-clang/package.nix
> @@ -2,58 +2,74 @@
> [...]
> +    in
> +    llvmPkgs;
> +
> +  patchesOut = stdenv.mkDerivation {
> +    pname = "opencl-clang-patches";
> +    inherit version src;
> +    # Clang patches assume the root is the llvm root dir
> +    # but clang root in nixpkgs is the clang sub-directory

This would be solved by doing a simpler single‐derivation LLVM build rather than copying the complicated split‐packages stuff.
