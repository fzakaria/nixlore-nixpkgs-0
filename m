From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpich: fix cross compilation
Date: Tue, 04 Nov 2025 12:12:31 +0000
Message-ID: <457877.rc2490271581@nixpkgs.nixlore.dev>
In-Reply-To: <457877.rc2489709357@nixpkgs.nixlore.dev>
References: <457877@nixpkgs.nixlore.dev> <457877.rc2489709357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457877#discussion_r2490271581
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -86,14 +92,23 @@ stdenv.mkDerivation rec {
>  
>    preFixup = ''
>      # Ensure the default compilers are the ones mpich was built with
> -    sed -i 's:CC="gcc":CC=${stdenv.cc}/bin/gcc:' $out/bin/mpicc
> -    sed -i 's:CXX="g++":CXX=${stdenv.cc}/bin/g++:' $out/bin/mpicxx
> -    sed -i 's:FC="gfortran":FC=${gfortran}/bin/gfortran:' $out/bin/mpifort
> +    sed -i 's:^CC=.*:CC=${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc:' $out/bin/mpicc

We can merge this; at least it is somewhat in line with openmpi then. 

I just think that MPI and cross-compiling are a lost cause. These cross-compile hacks add a lot of code that needs to be maintained. Unless this is built with a CI, it will break silently in the future.
