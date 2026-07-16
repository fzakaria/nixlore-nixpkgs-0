From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lammps: add `extraNativeBuildInputs` and remove cuda
Date: Thu, 16 Jul 2026 21:06:28 +0000
Message-ID: <542190.rc3598922760@nixpkgs.nixlore.dev>
In-Reply-To: <542190.patch.4e4e5a407f18@nixpkgs.nixlore.dev>
References: <542190@nixpkgs.nixlore.dev> <542190.patch.4e4e5a407f18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542190#discussion_r3598922760
X-GitHub-Login: GaetanLepage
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

Should we then add `extraNativeBuildInputs = [ mpi ];`here?
