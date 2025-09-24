From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Wed, 24 Sep 2025 04:48:46 +0000
Message-ID: <445668.rc2374294779@nixpkgs.nixlore.dev>
In-Reply-To: <445668.patch.9106b7cd224f@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.patch.9106b7cd224f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2374294779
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

if we don't remove these 3 lines it fixes `llvmPackages.clang` rebuilding + various other packages like casadi
but will cause ~1k additional rebuilds elsewhere eg all php packages, which seems to be down to `llvmPackages.stdenv.cc` becoming different

I don't understand how replacing just the clang attr with an attrset merge // outside the overrideScope call can cause llvm scope's stdenv attr to change so I'm probably badly misunderstanding something going on here.

with `clang` inherited from prevStage here `llvmPackages.stdenv.cc`, `php` etc are different. `llvmPackages.` prefix only, `stdenv.cc` is always not a rebuild:

```
nix-diff (nix derivation show github:nixos/nixpkgs/staging-next#legacyPackages.aarch64-darwin.llvmPackages.stdenv.cc | jq -r 'keys[0]') (nix derivation show .#legacyPackages.aarch64-darwin.llvmPackages.stdenv.cc | jq -r 'keys[0]')
```

with `clang` not inherited from prevStage here `llvmPackages.clang`, `casadi` etc are different:

```
nix-diff (nix derivation show github:nixos/nixpkgs/staging-next#legacyPackages.aarch64-darwin.llvmPackages.clang | jq -r 'keys[0]') (nix derivation show .#legacyPackages.aarch64-darwin.llvmPackages.clang | jq -r 'keys[0]')
```
