From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Fri, 08 Aug 2025 13:37:21 +0000
Message-ID: <431612.rc2263003747@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2261280960@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2261280960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2263003747
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -24,28 +25,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    nativeBuildInputs = [
>      cmake
>      gfortran
> +    bison
> +    flex
> +  ]
> +  ++ lib.optionals withPtScotch [
> +    mpi

i don't really know a lot about strictDeps
however according to [cmake docs](https://cmake.org/cmake/help/v4.1/module/FindMPI.html), if i understand them correctly (i have never worked with cmake), we should be able to fix this by setting `MPI_HOME`
