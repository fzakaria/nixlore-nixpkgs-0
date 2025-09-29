From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Mon, 29 Sep 2025 10:16:08 +0000
Message-ID: <446322.rc2387428657@nixpkgs.nixlore.dev>
In-Reply-To: <446322.rc2386270887@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev> <446322.rc2386270887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#discussion_r2387428657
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

Ok, i got what you are worried about. But it's common we don't guarantee package's/options' stablility especially the case scotch serve as a library not directly used by end users. Setting it to false follow the principle of `less is more` and avoid evaluation error on pkgsStatic.

I also agree with setting the default to `true` to keep the package consistent over time, despite the fact it will evaluate to something wrong on pkgsStatic since libpsm2 is marked broken on pkgsStatic and we can't build mpi. 

IMO setting `withPtScotch = !stdenv.hostPlatform.isMusl` is a compromise to setting `withPtScotch = true` in order to make the evaluation always work, however it does not benefit for downstream packages to pass the evaluation or reduce closure size, also, it hide the root cause why we set it to false on pkgsStatic, we need to keep an eye when static build of mpi is available and change it to true.
