From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpich: fix cross compilation
Date: Tue, 04 Nov 2025 10:12:29 +0000
Message-ID: <457877.rc2489709357@nixpkgs.nixlore.dev>
In-Reply-To: <457877.patch.d9ec653ac57c@nixpkgs.nixlore.dev>
References: <457877@nixpkgs.nixlore.dev> <457877.patch.d9ec653ac57c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457877#discussion_r2489709357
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

Cross compilation is a bit of a tricky business for MPI-related stuff (I honestly have never really tried it).
The compiler wrappers should be executable on the build platform. However, with your change, it
points to a compiler that is only executable on the host platform.
I.e. building `pkgsCross.aarch64-multiplatform.mpich` on `x86_64-linux` results in:
`cannot execute binary file: Exec format error` when trying to run `mpicc` on `x86_64-linux`.
However, shouldn't the compiler wrapper point to a _cross-compiler_ that runs on `x86_64-linux` and produces
code for `aarch64-linux`?
You could then compile binaries on the host platform, but cross-compiling an application that uses `mpicc`
would not work.
