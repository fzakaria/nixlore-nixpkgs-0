From: "Acture" <Acture@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Fri, 17 Oct 2025 00:56:54 +0000
Message-ID: <452306.rc2437939764@nixpkgs.nixlore.dev>
In-Reply-To: <452306.rc2436788506@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.rc2436788506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2437939764
X-GitHub-Login: Acture
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -400,8 +400,21 @@ let
>        };
>      }
>      // lib.optionalAttrs (lib.versionAtLeast metadata.release_version "20") {
> -      flang = callPackage ./flang {
> +      flang-unwrapped = callPackage ./flang {
>          mlir = tools.mlir;
> +        # The C++ template instantiations in flang frequently cause g++ to be
> +        # OOM-killed, so use clang++ instead.

This comment was originally from @picostove, I'm not sure about the exact memory specs. I've encountered similar g++ OOM issues with ofborg bot in a past flang-related PR though.
But I think it's better to remove this override as of now.
