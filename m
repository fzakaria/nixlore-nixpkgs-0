From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] llvmPackages: clean up rebuild avoidance
Date: Tue, 30 Sep 2025 15:25:59 +0000
Message-ID: <447071.rc2392013783@nixpkgs.nixlore.dev>
In-Reply-To: <447071.rc2387015304@nixpkgs.nixlore.dev>
References: <447071@nixpkgs.nixlore.dev> <447071.rc2387015304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447071#discussion_r2392013783
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
> @@ -95,37 +95,32 @@ stdenv.mkDerivation (
>        (lib.cmakeFeature "CLANG_INSTALL_PACKAGE_DIR" "${placeholder "dev"}/lib/cmake/clang")
>        (lib.cmakeBool "CLANGD_BUILD_XPC" false)
>        (lib.cmakeBool "LLVM_ENABLE_RTTI" true)
> +      (lib.cmakeBool "LLVM_INCLUDE_TESTS" false)
>        (lib.cmakeFeature "LLVM_TABLEGEN_EXE" "${buildLlvmTools.tblgen}/bin/llvm-tblgen")
>        (lib.cmakeFeature "CLANG_TABLEGEN" "${buildLlvmTools.tblgen}/bin/clang-tblgen")
> +      # Added in LLVM15:
> +      # `clang-tidy-confusable-chars-gen`: https://github.com/llvm/llvm-project/commit/c3574ef739fbfcc59d405985a3a4fa6f4619ecdb

Removed
