From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: 4.6.0 -> 4.7.0
Date: Thu, 22 Oct 2026 11:51:57 +0000
Message-ID: <564546.rc4347963031@nixpkgs.nixlore.dev>
In-Reply-To: <564546.patch.97b87077ad13@nixpkgs.nixlore.dev>
References: <564546@nixpkgs.nixlore.dev> <564546.patch.97b87077ad13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564546#discussion_r4347963031
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lightgbm/package.nix b/pkgs/by-name/li/lightgbm/package.nix
> @@ -114,7 +114,13 @@ stdenv.mkDerivation (finalAttrs: {
>      pandoc
>    ];
>  
> -  buildInputs = [ gtest ] ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ];
> +  buildInputs = [
> +    gtest
> +  ]

```suggestion
  ]
  ++ lib.optionals stdenv.cc.isClang [
    llvmPackages.openmp
  ]
```
