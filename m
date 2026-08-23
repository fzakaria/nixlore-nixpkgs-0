From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Sun, 23 Aug 2026 19:23:05 +0000
Message-ID: <549823.rc3839379030@nixpkgs.nixlore.dev>
In-Reply-To: <549823.rc3838926809@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.rc3838926809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3839379030
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -933,7 +933,11 @@ lib.fix (
> [...]
>            mkdir -p $doc
>          ''}
> -        ${optionalString enableSeparateDataOutput "mkdir -p $data"}
> +        ${optionalString enableSeparateDataOutput "mkdir -p $data"}${
> +          optionalString (enableSeparateBinOutput && stdenv.hostPlatform.isRiscV64) ''
> +            find "$bin" -type f -exec remove-references-to -t "$out" {} +
> +          ''
> +        }

I just saw your comment here, and `haskellPackages.yaml` is indeed broken. So the cause is likely https://gitlab.haskell.org/ghc/ghc/-/issues/26770, which was fixed by [this commit](https://gitlab.haskell.org/ghc/ghc/-/commit/b18b2c42c32488ad6d3480a56a1fcd753cad2023) in GHC 9.12. Can the commit be backported to GHC 9.10?
