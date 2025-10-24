From: "picostove" <picostove@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 24 Oct 2025 21:10:58 +0000
Message-ID: <452306.rc2461989797@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2456232896@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2456232896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2461989797
X-GitHub-Login: picostove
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

I don't recall a good reason for this. I think this is also the wrong package set anyway?

Maybe I intended for it to allow `flang` to link executables against `libc++` without additional config.
