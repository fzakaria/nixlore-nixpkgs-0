From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Sun, 23 Aug 2026 15:22:03 +0000
Message-ID: <549823.rc3838861252@nixpkgs.nixlore.dev>
In-Reply-To: <549823.patch.3231d1ea41e9@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.patch.3231d1ea41e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3838861252
X-GitHub-Login: wolfgangwalther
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

This information is already encoded in `./common-have-ncg.nix`. You can see how this is used as `useLLVM` in `9.0.2-binary.nix`.

Also: I don't think pinning LLVM 18 is a good idea; IIRC it is supposed to be removed this cycle. Can this use latest LLVM?
