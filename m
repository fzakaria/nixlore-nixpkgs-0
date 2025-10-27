From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 27 Oct 2025 14:44:39 +0000
Message-ID: <452306.rc2465964661@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.7e8258d3af32@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.7e8258d3af32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2465964661
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/flang/default.nix b/pkgs/development/compilers/llvm/common/flang/default.nix
> @@ -71,15 +77,29 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeFeature "MLIR_DIR" "${mlir.dev}/lib/cmake/mlir")
>      (lib.cmakeFeature "MLIR_TABLEGEN_EXE" "${buildLlvmPackages.tblgen}/bin/mlir-tblgen")
>      (lib.cmakeFeature "MLIR_TABLEGEN_TARGET" "MLIR-TBLGen")
> +    (lib.cmakeBool "MLIR_LINK_MLIR_DYLIB" (!stdenv.hostPlatform.isStatic))
> +    (lib.cmakeFeature "LLVM_LIT_ARGS" "-v")

Most of this commit is about setting up the wrapped flang, but there are still unrelated changes without explanation like this in.  Can these be their own commits with explanations in the commit messages?
