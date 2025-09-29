From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Mon, 29 Sep 2025 03:06:22 +0000
Message-ID: <446322.rc2386577222@nixpkgs.nixlore.dev>
In-Reply-To: <446322.rc2386270887@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev> <446322.rc2386270887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#discussion_r2386577222
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -1,15 +1,17 @@
> [...]
> +  gfortran,
> +  bison,
> +  flex,
> +  bzip2,
>    xz,
> +  zlib,
> +  mpi,
> +  withPtScotch ? false,

mumps/petsc explicitly declare the scotch variant it want to use (mumps have to override scotch explicitly in case mumps-mpi need the ptscoth variant), So they dont care what the default value for withPtScotch is. 

I would not guarantee override options' stablility as scotch is mainly used as a library by mumps/petsc, in such case, i prefer to keep the interface/default as simple as possilbe.
