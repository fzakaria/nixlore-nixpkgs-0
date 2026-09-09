From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xgboost: modernize, remove use of `cudatoolkit`
Date: Wed, 09 Sep 2026 14:56:00 +0000
Message-ID: <561363.rc3969862199@nixpkgs.nixlore.dev>
In-Reply-To: <561363.patch.4d8ed510d517@nixpkgs.nixlore.dev>
References: <561363@nixpkgs.nixlore.dev> <561363.patch.4d8ed510d517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561363#discussion_r3969862199
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
> @@ -62,15 +63,19 @@ effectiveStdenv.mkDerivation rec {
> [...]
>  
>    buildInputs = [
>      gtest
>    ]
> -  ++ lib.optional cudaSupport cudaPackages.cudatoolkit
> -  ++ lib.optional cudaSupport cudaPackages.cuda_cudart
> -  ++ lib.optional ncclSupport cudaPackages.nccl;
> +  ++ lib.optionals cudaSupport [

```suggestion
  ++ lib.optionals stdenv.cc.isClang [
    llvmPackages.openmp
  ]
  ++ lib.optionals cudaSupport [
```
Otherwise fails on darwin with:
```
In file included from /nix/var/nix/builds/nix-35585-792992701/source/dmlc-core/src/data/././text_parser.h:11:
/nix/var/nix/builds/nix-35585-792992701/source/dmlc-core/include/dmlc/omp.h:11:10: error: 'omp.h' file not found with <angled> include; use "quotes" instead
   11 | #include <omp.h>
      |          ^~~~~~~
      |          "omp.h"
In file included from /nix/var/nix/builds/nix-35585-792992701/source/dmlc-core/src/data.cc:12:
In file included from /nix/var/nix/builds/nix-35585-792992701/source/dmlc-core/src/data/disk_row_iter.h:19:
In file included from /nix/var/nix/builds/nix-35585-792992701/source/dmlc-core/src/data/./libsvm_parser.h:19:
/nix/var/nix/builds/nix-35585-792992701/source/dmlc-core/src/data/././text_parser.h:33:30: error: use of undeclared identifier 'omp_get_num_procs'
   33 |     int maxthread = std::max(omp_get_num_procs() / 2 - 4, 1);
      |                              ^~~~~~~~~~~~~~~~~
[  2%] Building CXX object dmlc-core/CMakeFiles/dmlc.dir/src/io/recordio_split.cc.o
```
