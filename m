From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.compiler.ghc966DebianBinary: bootstrap natively on riscv64-linux
Date: Mon, 24 Aug 2026 18:26:01 +0000
Message-ID: <549823.rc3846301761@nixpkgs.nixlore.dev>
In-Reply-To: <549823.rc3838861252@nixpkgs.nixlore.dev>
References: <549823@nixpkgs.nixlore.dev> <549823.rc3838861252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549823#discussion_r3846301761
X-GitHub-Login: wegank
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

I'm seeing a lot of warnings since the last commits:

```
You are using an unsupported version of LLVM!
Currently only 13 up to 19 (non inclusive) is supported. System LLVM version: 21.1.8
We will try though...
```

I'm doing a treewide rebuild (on loongarch64-linux though) to see if everything is going well.
