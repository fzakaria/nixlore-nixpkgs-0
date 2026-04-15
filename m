From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hdf5: enable szip with libaec
Date: Wed, 15 Apr 2026 07:48:59 +0000
Message-ID: <509836.rc3084819100@nixpkgs.nixlore.dev>
In-Reply-To: <509836.rc3082729085@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev> <509836.rc3082729085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836#discussion_r3084819100
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hdf5/default.nix b/pkgs/tools/misc/hdf5/default.nix
> @@ -79,34 +75,47 @@ stdenv.mkDerivation rec {
> [...]
> +    fortran
> +  ];
>  
>    buildInputs =
> -    optional fortranSupport fortran ++ optional szipSupport szip ++ optional javaSupport jdk;
> -
> -  propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
> +    lib.optionals fortranSupport [

> Not a blocker, just a stylistic question: why replace `lib.optional` with `lib.optionals`? It just becomes unnecessarily verbose.

Here's why: https://discourse.nixos.org/t/lib-optional-considered-harmful/7081/4
