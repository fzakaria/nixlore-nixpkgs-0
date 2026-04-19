From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hdf5{,_1_10,-{mpi,cpp,fortran{,-mpi},threadsafe}}: migrate to by-name, cleanup optional, optionals in hdf5
Date: Sun, 19 Apr 2026 12:55:42 +0000
Message-ID: <510302.rc3106855247@nixpkgs.nixlore.dev>
In-Reply-To: <510302.patch.b90a2eb83d2d@nixpkgs.nixlore.dev>
References: <510302@nixpkgs.nixlore.dev> <510302.patch.b90a2eb83d2d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510302#discussion_r3106855247
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hd/hdf5/package.nix b/pkgs/by-name/hd/hdf5/package.nix
> @@ -7,7 +7,8 @@
>    removeReferencesTo,
>    cppSupport ? true,
>    fortranSupport ? false,
> -  fortran,
> +  fortran ? gfortran,

Maybe we can just use `gfortran` in the `mkDerivation` arguments as well?
