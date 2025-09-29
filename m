From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] llvmPackages: clean up rebuild avoidance
Date: Mon, 29 Sep 2025 05:23:46 +0000
Message-ID: <447071.rc2386736116@nixpkgs.nixlore.dev>
In-Reply-To: <447071.patch.a398b4e09f0b@nixpkgs.nixlore.dev>
References: <447071@nixpkgs.nixlore.dev> <447071.patch.a398b4e09f0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447071#discussion_r2386736116
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
> @@ -95,37 +95,32 @@ stdenv.mkDerivation (
> [...]
>        (lib.cmakeFeature "CLANG_TABLEGEN" "${buildLlvmTools.tblgen}/bin/clang-tblgen")
> +      # Added in LLVM15:
> +      # `clang-tidy-confusable-chars-gen`: https://github.com/llvm/llvm-project/commit/c3574ef739fbfcc59d405985a3a4fa6f4619ecdb
> +      (lib.cmakeFeature "CLANG_TIDY_CONFUSABLE_CHARS_GEN" "${buildLlvmTools.tblgen}/bin/clang-tidy-confusable-chars-gen")
>      ]
> +    ++ lib.optional (lib.versionAtLeast release_version "20") (
> +      lib.cmakeFeature "LLVM_DIR" "${libllvm.dev}/lib/cmake/llvm"
> +    )

I sorted `LLVM_DIR` up to here so that when llvm 19 is dropped it will already be in the right place instead of left in an unconditional `++ [ … ]` at the bottom.
