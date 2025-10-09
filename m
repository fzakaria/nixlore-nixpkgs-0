From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Thu, 09 Oct 2025 11:39:24 +0000
Message-ID: <449436.rc2416499995@nixpkgs.nixlore.dev>
In-Reply-To: <449436.rc2414159810@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev> <449436.rc2414159810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#discussion_r2416499995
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

> I think adding python3Packages.mpi4py-mpich is good and simple.

This would be misleading to users. The proper use of MPI variants is through using the overlay, but now we would start providing *-mpich packages. This leads to inconsistent behavior when more and more packages start to follow this pattern. I would prefer not to create such an example.
A separate `mpichPackages` set, for example, would be a much better solution. 

>  I think mpich is stable and a replacement for openmpi.

It certainly is (and so is MVAPICH), but to keep things maintainable, we have quietly opted to only support OpenMPI as the main implementation, simply because it is the most popular implementation.

> But mpich differs with openmpi in their outputs mpich: [out man doc] vs openmpi: [out man dev]. Typically mpich^out include mpicc and mpiexec while openmpi^out only include mpiexec.

This is not really a problem (as far as I can tell) but more a question of runtime closure size. (I do have a local branch, where I tried to split MPICH's outputs, but it is a painstaking piece of work).



I am fine with merging it with your the `passthru` solution for now. We can change it later, once we have found a better solution or have a consensus on what level of support we want to give to mpich. Now that there are more people actively interested in working on MPI, we can, of course, rethink how to handle it.
