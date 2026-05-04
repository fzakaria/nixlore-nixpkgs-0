From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Mon, 04 May 2026 10:15:12 +0000
Message-ID: <452306.rc3180811694@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc3178050975@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc3178050975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r3180811694
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -497,7 +497,7 @@ makeScopeWithSplicing' {
>            libclang = flangLibclang;
>          };
>          flangRt = callPackage ./flang-rt {
> -          flang-unwrapped = flangUnwrapped;
> +          buildFlang = buildLlvmPackages.flang-unwrapped;

Previous flang-unwrapped = flangUnwrapped passed the host-stage flang. flang-rt's CMake invokes flang during the configure/build phase to compile the runtime sources, and the host-stage binary is unrunnable on the build machine in any cross scenario (e.g. pkgsCross.aarch64-multiplatform.llvmPackages_21.flang-rt on an x86_64 builder), so the configure step fails before the first source file is compiled. On native builds it happens to work because host == build.

buildLlvmPackages.flang-unwrapped resolves to the build-platform projection of the LLVM scope — same splicing pattern already used for buildLlvmTools.tblgen / buildLlvmPackages.tblgen. CMake gets a binary that runs on the builder, while the produced libraries still target the host triple via LLVM_DEFAULT_TARGET_TRIPLE and the cross flags carried in by stdenv.
