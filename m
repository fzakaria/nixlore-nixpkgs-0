From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ctranslate2: move to by-name, cleanup, fix CMake 4 compatibility
Date: Tue, 07 Oct 2025 11:47:33 +0000
Message-ID: <449460.rc2410354024@nixpkgs.nixlore.dev>
In-Reply-To: <449460.patch.127236cb7260@nixpkgs.nixlore.dev>
References: <449460@nixpkgs.nixlore.dev> <449460.patch.127236cb7260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449460#discussion_r2410354024
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
> @@ -1,13 +1,14 @@
> [...]
>    cmake,
>    llvmPackages, # openmp
>    withMkl ? false,
>    mkl,
> -  withCUDA ? false,
> -  withCuDNN ? false,
> +  withCUDA ? config.cudaSupport,
> +  withCuDNN ? withCUDA && (cudaPackages ? cudaSupport),

This should likely be `cudaPackages ? cudnn`.
