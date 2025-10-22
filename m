From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs/development/compilers/llvm: use makeScopeWithSplicing
Date: Wed, 22 Oct 2025 01:59:19 +0000
Message-ID: <445668.rc2450184270@nixpkgs.nixlore.dev>
In-Reply-To: <445668.patch.9106b7cd224f@nixpkgs.nixlore.dev>
References: <445668@nixpkgs.nixlore.dev> <445668.patch.9106b7cd224f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445668#discussion_r2450184270
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -1240,22 +1236,19 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
> [...]
> -                super."llvmPackages_${llvmVersion}" // { inherit tools libraries; } // tools // libraries;
> +                (super."llvmPackages_${llvmVersion}".overrideScope (
> +                  _: _:
> +                  llvmToolsPackages prevStage
> +                  // llvmLibrariesPackages prevStage
> +                  // {
> +                    inherit (super."llvmPackages_${llvmVersion}") llvm-manpages;
> +                  }

```suggestion
                  }
                  // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
                    inherit (prevStage.llvmPackages) systemLibcxxClang;
                  }
```
