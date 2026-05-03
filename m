From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Sun, 03 May 2026 11:42:20 +0000
Message-ID: <452306.rc3178055201@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.7e8258d3af32@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.7e8258d3af32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r3178055201
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/mlir/default.nix b/pkgs/development/compilers/llvm/common/mlir/default.nix
> @@ -39,6 +39,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      ./gnu-install-dirs.patch
> +    # MLIRConfig.cmake unconditionally overwrites MLIR_TABLEGEN_EXE, breaking standalone
> +    # builds that provide their own pre-built mlir-tblgen (e.g. in Nix sandboxed builds).
> +    # The patch adds guards to respect caller-set values and auto-creates an imported
> +    # mlir-tblgen target for downstream consumers. This replaces the previous dummy target
> +    # workaround in flang's CMakeLists.txt.
> +
> +    # Upstream issue: https://github.com/llvm/llvm-project/issues/150986

Please squash this into the commit that added it the patch.
