From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Wed, 08 Oct 2025 14:56:55 +0000
Message-ID: <449436.rc2414159810@nixpkgs.nixlore.dev>
In-Reply-To: <449436.patch.47fffffa17d6@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev> <449436.patch.47fffffa17d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#discussion_r2414159810
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpi4py/default.nix b/pkgs/development/python-modules/mpi4py/default.nix
> @@ -40,26 +42,35 @@ buildPythonPackage rec {
> [...]
> +    runHook postCheck
> +  '';
> +
>    passthru = {
>      inherit mpi;
> +
> +    tests = {
> +      mpich = mpi4py.override { mpi = mpich; };

In general I am fine with that, but we might want to think about a more generic solution.
We have 3 different MPI implementations (openmpi, mpich, and mvapich). 
Plenty of packages are broken with mpich or mvapich. We never notice because they are not built by default (my internal Hydra does build some packages in all variants, and it is a mess).

Is it now in the future a blocker for a PR if mpi4py does not build with mpich? What level of support do we want to give to mpich and mvapich?
