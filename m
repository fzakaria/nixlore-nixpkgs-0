From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Mon, 24 Aug 2026 18:40:11 +0000
Message-ID: <549823.rc3846405434@nixpkgs.nixlore.dev>
In-Reply-To: <549823.rc3838861252@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.rc3838861252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3846405434
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix b/pkgs/development/compilers/ghc/9.6.6-debian-binary.nix
> @@ -66,7 +97,9 @@ let
>      targetPackages.stdenv.cc
>      targetPackages.stdenv.cc.bintools
>      coreutils # for cat
> -  ];
> +  ]
> +  # GHC 9.6 has no NCG for riscv64, it uses LLVM.
> +  ++ lib.optionals stdenv.hostPlatform.isRiscV64 [ llvmPackages_18.llvm ];

Hi,

Yes that normal because is use last LLVM.
But is work well.
Im finish to rebuild all package actually with last change.

Best Regards
