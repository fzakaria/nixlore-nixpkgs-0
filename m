From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Thu, 07 Aug 2025 19:56:22 +0000
Message-ID: <431612.rc2261280960@nixpkgs.nixlore.dev>
In-Reply-To: <431612.patch.0a9433bc44cb@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.patch.0a9433bc44cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2261280960
X-GitHub-Login: qbisi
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

mpi is essentialy a buildInput by providing linking library `-lmpi`, though cmake find its library via checking mpicc/mpiexec in the path.
I would suggest not using strictdeps and put mpi in buildInputs.
