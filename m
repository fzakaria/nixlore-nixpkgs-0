From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-graphics-compiler: move opencl-clang into the package
Date: Fri, 05 Sep 2025 23:17:28 +0000
Message-ID: <440534.rc2326216884@nixpkgs.nixlore.dev>
In-Reply-To: <440534.r3191022053@nixpkgs.nixlore.dev>
References: <440534@nixpkgs.nixlore.dev> <440534.r3191022053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440534#discussion_r2326216884
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencl-clang/llvm/clang/default.nix b/pkgs/by-name/op/opencl-clang/llvm/clang/default.nix
> @@ -0,0 +1,161 @@
> [...]
> +  cmakeFlags = [
> +    (lib.cmakeFeature "CLANG_INSTALL_PACKAGE_DIR" "${placeholder "dev"}/lib/cmake/clang")
> +    (lib.cmakeBool "CLANGD_BUILD_XPC" false)
> +    (lib.cmakeBool "LLVM_ENABLE_RTTI" true)
> +    (lib.cmakeFeature "LLVM_TABLEGEN_EXE" "${tblgen}/bin/llvm-tblgen")
> +    (lib.cmakeFeature "CLANG_TABLEGEN" "${tblgen}/bin/clang-tblgen")
> +    (lib.cmakeFeature "CLANG_TIDY_CONFUSABLE_CHARS_GEN" "${tblgen}/bin/clang-tidy-confusable-chars-gen")
> +    (lib.cmakeFeature "CLANG_PSEUDO_GEN" "${tblgen}/bin/clang-pseudo-gen")

These are there to speed up cross in the presence of a cached build platform LLVM. There’s no use for the `tblgen.nix` hack for this package; it only adds complexity.
