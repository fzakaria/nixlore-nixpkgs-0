From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.unsloth: fix on darwin aarch64
Date: Sun, 26 Apr 2026 18:46:30 +0000
Message-ID: <513735.rc3143960325@nixpkgs.nixlore.dev>
In-Reply-To: <513735.patch.8448ce8fcfb9@nixpkgs.nixlore.dev>
References: <513735@nixpkgs.nixlore.dev> <513735.patch.8448ce8fcfb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513735#discussion_r3143960325
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
> @@ -106,9 +108,9 @@ stdenv.mkDerivation (finalAttrs: {
>      libxcrypt
>      libedit
>      libffi
> -    libpfm
>      mpfr
> -  ];
> +  ]
> +  ++ lib.optional enablePFM libpfm;

```suggestion
  ++ lib.optionals enablePFM [
    libpfm
  ];
```
Please, prefer using `optionals`.
