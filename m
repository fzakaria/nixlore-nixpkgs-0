From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] llvmPackages_{12,13,14,15,16,17}: drop
Date: Sat, 06 Sep 2025 09:46:41 +0000
Message-ID: <440273.rc2326724322@nixpkgs.nixlore.dev>
In-Reply-To: <440273.rc2324920849@nixpkgs.nixlore.dev>
References: <440273@nixpkgs.nixlore.dev> <440273.rc2324920849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440273#discussion_r2326724322
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/default.nix b/pkgs/development/compilers/llvm/common/default.nix
> @@ -457,37 +370,25 @@ let
>            extraPackages = [ ];
>            extraBuildCommands = mkExtraBuildCommands0 cc;
>          }
> -        // lib.optionalAttrs (
> -          lib.versionAtLeast metadata.release_version "15" && stdenv.targetPlatform.isWasm
> -        ) { nixSupport.cc-cflags = [ "-fno-exceptions" ]; };
> +        # FIXME: This should be inside the `wrapCCWith` call.

Wouldn't it be just as easy to fix it?
