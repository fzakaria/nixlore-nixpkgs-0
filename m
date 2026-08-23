From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Sun, 23 Aug 2026 15:51:57 +0000
Message-ID: <549823.rc3838926809@nixpkgs.nixlore.dev>
In-Reply-To: <549823.patch.07a19b20433c@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.patch.07a19b20433c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3838926809
X-GitHub-Login: wolfgangwalther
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

This needs explanation. I can't find any in the code, nor the commit message, nor the PR.

What is the problem here and why is this the right solution?
