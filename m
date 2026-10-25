From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuvs: init at 26.08.01
Date: Sun, 25 Oct 2026 16:52:40 +0000
Message-ID: <578873.rc4371590862@nixpkgs.nixlore.dev>
In-Reply-To: <578873.patch.78884c6d37a3@nixpkgs.nixlore.dev>
References: <578873@nixpkgs.nixlore.dev> <578873.patch.78884c6d37a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578873#discussion_r4371590862
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/packages/cuvs/package.nix b/pkgs/development/cuda-modules/packages/cuvs/package.nix
> @@ -0,0 +1,167 @@
> [...]
> +    (lib.cmakeFeature "CPM_GTest_SOURCE" gtest.src.outPath)
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error=format-truncation -Wno-error=deprecated-openmp";
> +  # nvcc 13 nodiscard warning (#2810) under -Werror=all-warnings
> +  env.CUDAFLAGS = lib.optionalString finalAttrs.finalPackage.doCheck "--diag-suppress=2810";
> +  # int8/uint8 cosine at dim 2 falls below the recall threshold on various hardware (including my devbox T4)
> +  env.GTEST_FILTER = "-AnnIVFFlatTest/AnnIVFFlatTestF_int8.AnnIVFFlat/2:AnnIVFFlatTest/AnnIVFFlatTestF_uint8.AnnIVFFlat/2";

```suggestion
  env = {
    NIX_CFLAGS_COMPILE = toString [
      "-Wno-error=deprecated-openmp"
      "-Wno-error=format-truncation"
    ];
    # nvcc 13 nodiscard warning (#2810) under -Werror=all-warnings
    CUDAFLAGS = lib.optionalString finalAttrs.finalPackage.doCheck "--diag-suppress=2810";

    # int8/uint8 cosine at dim 2 falls below the recall threshold on various hardware (including my devbox T4)
    GTEST_FILTER = "-AnnIVFFlatTest/AnnIVFFlatTestF_int8.AnnIVFFlat/2:AnnIVFFlatTest/AnnIVFFlatTestF_uint8.AnnIVFFlat/2";
  };
```
