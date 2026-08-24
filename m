From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Mon, 24 Aug 2026 18:33:38 +0000
Message-ID: <549823.rc3846356505@nixpkgs.nixlore.dev>
In-Reply-To: <549823.rc3846074080@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.rc3846074080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3846356505
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -254,6 +254,21 @@
>                "sha256-vtjT+TL/7sYPu4rcVV3xCqJQ+uqkyBbf9l0KIi97j/0=";
>          })
>        ]
> +      ++
> +        lib.optionals
> +          (
> +            stdenv.hostPlatform.isRiscV64

I think you can keep `stdenv.hostPlatform.isRiscV64` here (otherwise this PR might require a huge rebuild on Hydra platforms)
