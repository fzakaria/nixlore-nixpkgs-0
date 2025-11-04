From: "Leixb" <Leixb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mpich: fix cross compilation
Date: Tue, 04 Nov 2025 11:58:14 +0000
Message-ID: <457877.rc2490235644@nixpkgs.nixlore.dev>
In-Reply-To: <457877.rc2489709357@nixpkgs.nixlore.dev>
References: <457877@nixpkgs.nixlore.dev> <457877.rc2489709357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457877#discussion_r2490235644
X-GitHub-Login: Leixb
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

> I.e. building `pkgsCross.aarch64-multiplatform.mpich` on `x86_64-linux` results in:
`cannot execute binary file: Exec format error` when trying to run `mpicc` on `x86_64-linux`.

I think this is the expected behavior, e.g. `pkgsCross.aarch64-multiplatform.gcc` on `x86_64-linux` will also result in the same error.

The root problem, is that there is no separation of `libmpi`  (`host --> target`) and `mpicc` (`build --> host`), since `mpicc` hard-codes the `libdir`. As a consequence, `mpich` cannot be used as a cross-compiler without some additional workaround.

> You could then compile binaries on the host platform, but cross-compiling an application that uses `mpicc`
would not work.

As it is, setting `mpich` in `buildInputs` will use `libmpi` from the host. The workaround is to use `mpich` in `nativeBuildInputs` so `libdir` is set properly, and then override the compiler to
the proper cross-compiler with: `MPICH_CC="${pkgsCross.aarch64-multiplatform.gcc}/bin/gcc"` or `MPICH_CC="${stdenv.cc}/bin/${stdenv.cc.targetPrefix}cc"`

I have managed to build `mpich` for `riscv64` and run [OSU Micro-Benchmarks](https://mvapich.cse.ohio-state.edu/benchmarks/), using both approaches (cross-compile just `mpich` and build the benchmarks on host and cross-compiling everything by pointing `MPICH_CC` to a cross-compiler.)

There is probably a better approach, so `mpich` properly picks up the adequate compiler from the `stdenv`.
