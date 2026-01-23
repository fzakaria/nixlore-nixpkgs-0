From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfp: fix cuda stdenv
Date: Fri, 23 Jan 2026 08:57:19 +0000
Message-ID: <479919.rc2720303169@nixpkgs.nixlore.dev>
In-Reply-To: <479919.r3696458733@nixpkgs.nixlore.dev>
References: <479919@nixpkgs.nixlore.dev> <479919.r3696458733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479919#discussion_r2720303169
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zf/zfp/package.nix b/pkgs/by-name/zf/zfp/package.nix
> @@ -48,7 +54,9 @@ stdenv.mkDerivation (finalAttrs: {
>        ]
>      );
>  
> -  propagatedBuildInputs = lib.optional (enableOpenMP && stdenv.cc.isClang) llvmPackages.openmp;
> +  propagatedBuildInputs = lib.optional (
> +    enableOpenMP && effectiveStdenv.cc.isClang
> +  ) llvmPackages.openmp;

```suggestion
  propagatedBuildInputs = lib.optionals (
    enableOpenMP && effectiveStdenv.cc.isClang
  ) [
    llvmPackages.openmp
  ];
```
nit
