From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Sun, 23 Aug 2026 19:28:29 +0000
Message-ID: <549823.rc3839390760@nixpkgs.nixlore.dev>
In-Reply-To: <549823.patch.07a19b20433c@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.patch.07a19b20433c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3839390760
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -936,7 +937,11 @@ lib.fix (
>            done
>            mkdir -p $doc
>          ''}
> -        ${optionalString enableSeparateDataOutput "mkdir -p $data"}
> +        ${optionalString enableSeparateDataOutput "mkdir -p $data"}${
> +          optionalString (enableSeparateBinOutput && stdenv.hostPlatform.isRiscV64) ''

Could you replace `stdenv.hostPlatform.isRiscV64` with `useLLVM`, which you can export from here?

https://github.com/NixOS/nixpkgs/blob/7f87cd659eaa5878fe6b81d4d43dfd679f168e46/pkgs/development/compilers/ghc/common-have-ncg.nix#L9-L14
