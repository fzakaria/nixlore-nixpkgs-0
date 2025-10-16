From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flang: update support and add flang-rt
Date: Thu, 16 Oct 2025 17:14:14 +0000
Message-ID: <452306.rc2436788506@nixpkgs.nixlore.dev>
In-Reply-To: <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
References: <452306@nixpkgs.nixlore.dev> <452306.patch.1ba36147a8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452306#discussion_r2436788506
X-GitHub-Login: alyssais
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

hmm, on a machine with how much memory?
