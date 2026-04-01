From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Wed, 01 Apr 2026 10:44:07 +0000
Message-ID: <452306.rc3021275195@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.7e8258d3af32@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.7e8258d3af32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r3021275195
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
> @@ -39,6 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    patches = [
>      ./gnu-install-dirs.patch
> +    ./mlir-tablegen-imported-target.patch

Please add a comment explaining this patch. I propose something like

```suggestion
    # Allow overriding tablegen executables:
    # MLIR_TABLEGEN_EXE, MLIR_PDLL_TABLEGEN_EXE, MLIR_SRC_SHARDER_TABLEGEN_EXE
    ./mlir-tablegen-imported-target.patch
```

EDIT: actually, your explanation in PR body would probably make a better comment.

```suggestion
    # MLIRConfig.cmake unconditionally overwrites MLIR_TABLEGEN_EXE, breaking standalone
    # builds that provide their own pre-built mlir-tblgen (e.g. in Nix sandboxed builds).
    # The patch adds guards to respect caller-set values and auto-creates an imported
    # mlir-tblgen target for downstream consumers. This replaces the previous dummy target
    # workaround in flang's CMakeLists.txt.

    # Upstream issue: https://github.com/llvm/llvm-project/issues/150986
    ./mlir-tablegen-imported-target.patch
```
