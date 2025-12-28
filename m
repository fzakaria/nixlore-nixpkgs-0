From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] circt: 1.131.0 -> 1.138.0
Date: Sun, 28 Dec 2025 08:27:54 +0000
Message-ID: <463915.rc2649557247@nixpkgs.nixlore.dev>
In-Reply-To: <463915.rc2649507463@nixpkgs.nixlore.dev>
References: <463915@nixpkgs.nixlore.dev> <463915.rc2649507463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463915#discussion_r2649557247
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/circt/package.nix b/pkgs/by-name/ci/circt/package.nix
> @@ -36,16 +44,29 @@ stdenv.mkDerivation rec {
> [...]
> +    (lib.cmakeFeature "MLIR_DIR" "${circt-llvm.dev}/lib/cmake/mlir")
> +    (lib.cmakeFeature "LLVM_DIR" "${circt-llvm.dev}/lib/cmake/llvm")
>      # LLVM_EXTERNAL_LIT is executed by python3, the wrapped bash script will not work
> -    "-DLLVM_EXTERNAL_LIT=${lit}/bin/.lit-wrapped"
> -    "-DCIRCT_LLHD_SIM_ENABLED=OFF"
> +    (lib.cmakeFeature "LLVM_EXTERNAL_LIT" "${lit}/bin/.lit-wrapped")
> +    (lib.cmakeBool "CIRCT_SLANG_FRONTEND_ENABLED" true)
> +    (lib.cmakeBool "CIRCT_SLANG_FRONTEND_ENABLED" enableSlangFrontend)

Fixed!
