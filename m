From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Sun, 23 Aug 2026 16:12:45 +0000
Message-ID: <549823.rc3838972271@nixpkgs.nixlore.dev>
In-Reply-To: <549823.rc3838926809@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.rc3838926809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3838972271
X-GitHub-Login: liberodark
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

Hi,

This fixes the bin/out reference cycle on riscv64: :
```
error: cycle detected in build of '/nix/store/p8q99nc14r4dh2qda97pcz02j5psr8x8-yaml-0.11.11.2.drv' in the references of output 'bin' from output 'out'
error: Cannot build '/nix/store/2ic69jv1z63b3c8qzbls28qabawddmqh-pandoc-3.7.0.2.drv'.
       Reason: 1 dependency failed.
error: Cannot build '/nix/store/7cwzhgxmfpxnjwqc5z9pd25zvzlimfnf-pandoc-cli-3.7.0.2.drv'.
       Reason: 1 dependency failed.
error: build of '...pandoc-cli-3.7.0.2.drv', '...ov-0.54.0.drv', '...ghcid-0.8.9.drv' failed
```
On riscv64, GHC < 9.10 has no NCG and uses the LLVM backend, which embeds $out store paths into the built executables closing the cycle.
When you you move on GHC 9.12 this fix can be removed.
Because 9.12 GHC have NCG for riscv64.

Best Regards
