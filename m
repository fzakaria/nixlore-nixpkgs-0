From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Wed, 22 Oct 2025 04:18:58 +0000
Message-ID: <445668.rc2450385074@nixpkgs.nixlore.dev>
In-Reply-To: <445668.rc2374294779@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.rc2374294779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2450385074
X-GitHub-Login: LunNova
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

With that applied we're back to php* rebuilds. :c
