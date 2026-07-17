From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: add `extraNativeBuildInputs` and remove cuda
Date: Fri, 17 Jul 2026 11:43:08 +0000
Message-ID: <542190.rc3602850526@nixpkgs.nixlore.dev>
In-Reply-To: <542190.rc3598922760@nixpkgs.nixlore.dev>
References: <542190@nixpkgs.nixlore.dev> <542190.rc3598922760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542190#discussion_r3602850526
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lammps-mpi/package.nix b/pkgs/by-name/la/lammps-mpi/package.nix
> @@ -1,13 +1,12 @@
> [...]
>  lib.lowPrio (
>    lammps.override {
> -    extraBuildInputs = [
> -      mpi
> -    ];
> +    extraCmakeFlags = {
> +      BUILD_MPI = "ON";
> +    };

> Should we then add `extraNativeBuildInputs = [ mpi ];`here?

That's already taken care of in the 2nd commit, that adds `mpich` (which `mpi` is aliased to) automatically to `nativeBuildInputs` if `BUILD_MPI` is set. Now that I think about it, I got convinced that it'd be better to make the 2nd commit simply remove explicit MPI support from the main expression, and keep all of these details in `lammps-mpi/package.nix`.
