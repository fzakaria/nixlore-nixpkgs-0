From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 23 Oct 2025 17:20:48 +0000
Message-ID: <452306.rc2456232896@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2456232896
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -396,9 +400,19 @@ let
> [...]
>      }
>      // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "20") {
> -      flang = callPackage ./flang {
> +      flang-unwrapped = callPackage ./flang {
>          mlir = tools.mlir;
>        };
> +      flang = wrapCCWith rec {
> +        inherit (buildLlvmTools.clang) libcxx;

Is there a reason to provide a C++ library here? Does Flang ever compile C++ code? (Maybe with `-x c++` or such?)
