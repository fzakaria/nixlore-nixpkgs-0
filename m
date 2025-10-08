From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Wed, 08 Oct 2025 21:40:07 +0000
Message-ID: <449436.rc2415093669@nixpkgs.nixlore.dev>
In-Reply-To: <449436.rc2414159810@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev> <449436.rc2414159810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#discussion_r2415093669
X-GitHub-Login: qbisi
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

> What level of support do we want to give to mpich and mvapich?

I think mpich is stable and a replacement for openmpi. At least in fedora i see many packages suffixed by "-mpich". But mpich differs with openmpi in their outputs mpich: [out man doc] vs openmpi: [out man dev]. Typically mpich^out include mpicc and mpiexec while openmpi^out only include mpiexec.
