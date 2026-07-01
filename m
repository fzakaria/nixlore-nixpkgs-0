From: "mcbarton" <mcbarton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Wed, 01 Jul 2026 08:57:13 +0000
Message-ID: <537184.rc3504542365@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3502054777@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3502054777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3504542365
X-GitHub-Login: mcbarton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4409,12 +4409,13 @@ with pkgs;
>      jre = jre8;
>    };
>  
> -  inherit (callPackage ../applications/editors/jupyter-kernels/xeus-cling { })
> +  inherit (callPackage ../applications/editors/jupyter-kernels/xeus-cpp { })
>      cpp11-kernel
>      cpp14-kernel

To get the openmp kernels to work, you should hopefully just need an llvm openmp build at runtime, although it may not work and needs testing (it was quite tricky to get working and hasn't been tested to work outside the conda package manager ecosystem). Here are the kernels https://github.com/compiler-research/xeus-cpp/tree/main/share/jupyter/kernels . Anything with `-omp` is an openmp kernel. C++17/C++20 and OpenMP, and C11/C17 with OpenMP will also work, but were left out as some reviewers thought we were starting to have too many kernels.
