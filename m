From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Mon, 29 Sep 2025 07:29:09 +0000
Message-ID: <446322.rc2386969585@nixpkgs.nixlore.dev>
In-Reply-To: <446322.rc2386270887@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev> <446322.rc2386270887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#discussion_r2386969585
X-GitHub-Login: GrimmTheShrimp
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

> I would not guarantee override options' stablility as scotch is mainly used as a library by mumps/petsc, in such case, i prefer to keep the interface/default as simple as possilbe.

the default is independent though. You are *changing* the default, and downstream users may have expected PtScotch to just be enabled. Not because you are changing the override interface, but because you are effectively *adding* `(lib.cmakeBool "BUILD_PTSCOTCH" false)`, you are changing default behavior.
