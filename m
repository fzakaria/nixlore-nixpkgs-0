From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Mon, 24 Aug 2026 18:01:04 +0000
Message-ID: <549823.rc3846121888@nixpkgs.nixlore.dev>
In-Reply-To: <549823.rc3846109947@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.rc3846109947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3846121888
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -66,6 +100,23 @@ let
> [...]
> +      '';
> +      replacements = {
> +        inherit (stdenv) shell;
> +        opt = lib.getExe' llvmPackages.llvm "opt";
> +      };
> +    })
> +    (lib.getBin llvmPackages.llvm)
>    ];

Ah it's for LLVM 19+ support, okay.
