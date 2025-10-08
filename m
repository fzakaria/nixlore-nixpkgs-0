From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Wed, 08 Oct 2025 21:30:32 +0000
Message-ID: <449436.rc2415078783@nixpkgs.nixlore.dev>
In-Reply-To: <449436.rc2414159810@nixpkgs.nixlore.dev>
References: <449436@nixpkgs.nixlore.dev> <449436.rc2414159810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436#discussion_r2415078783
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

I think adding python3Packages.mpi4py-mpich is good and simple.

But for the general purpose to inergrate build/test for different variants (e.g. using a treewide overlay {
mpi=mpich;} ). We can not add all the variants to all-packages.nix/python-packages.nix.

There's a pkgs/top-level/release-alternatives.nix job that try to build packages with blas64/lapack64.(however i did not see it in hydra.nixos.org). Alternative job list can intergrate build for variants but does not block upstream change when doing nixpkgs-review.
