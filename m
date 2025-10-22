From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Wed, 22 Oct 2025 02:07:54 +0000
Message-ID: <445668.rc2450198785@nixpkgs.nixlore.dev>
In-Reply-To: <445668.rc2374294779@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.rc2374294779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2450198785
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1240,22 +1246,19 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> -                    # into the bootstrap. This means that there are no man pages in darwin.binutils, but they are still
> -                    # available from llvm-manpages, ld64, and cctools.
> -                    // {
> -                      inherit (super."llvmPackages_${llvmVersion}") llvm-manpages;
> -                    }
> -                    // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
> -                      inherit (prevStage.llvmPackages) clang;
> -                    }

See https://github.com/NixOS/nixpkgs/pull/445668/files#r2450184270, but that appears to eliminate rebuilds on Darwin.
