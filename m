From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hdf5: enable szip with libaec
Date: Wed, 15 Apr 2026 21:34:53 +0000
Message-ID: <509836.rc3089507448@nixpkgs.nixlore.dev>
In-Reply-To: <509836.rc3082729085@nixpkgs.nixlore.dev>
References: <509836@nixpkgs.nixlore.dev> <509836.rc3082729085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509836#discussion_r3089507448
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

> That post is from 2020. There has not been a community consensus since then. I rather agree with lheckeman on this. There should be consensus before we start changing everything.

OK I see. This is not worth me insisting so I dropped that commit.
