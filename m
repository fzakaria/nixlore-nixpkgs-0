From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Fri, 08 Aug 2025 15:28:27 +0000
Message-ID: <431612.rc2263282276@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2261280960@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2261280960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2263282276
X-GitHub-Login: GrimmTheShrimp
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

the thing that has me confused: `openmpi` supplies things like `mpiCC`, which is a C compiler. It already does some tricks to provide the correct compiler with the right target platform. But then its linking libraries... I also can't seem to make it work setting `MPI_HOME`.
