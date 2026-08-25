From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Tue, 25 Aug 2026 20:55:19 +0000
Message-ID: <549823.rc3857311372@nixpkgs.nixlore.dev>
In-Reply-To: <549823.rc3856905593@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.rc3856905593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3857311372
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -66,6 +100,23 @@ let
> [...]
> +      preBuild = ''
> +        name=opt
> +      '';
> +      replacements = {
> +        inherit (stdenv) shell;
> +        opt = lib.getExe' llvmPackages.llvm "opt";
> +      };
> +    })

Ah, this is absolutely needed. See https://hydra.nix4loong.cn/build/31465/nixlog/1:
```
<no location info>: error:
    Warning: Couldn't figure out LLVM version!
             Make sure you have installed LLVM between [13 and 19)

<no location info>: error: could not execute: opt
```
