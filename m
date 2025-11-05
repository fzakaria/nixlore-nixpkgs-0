From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clblas: fix build with cmake4, fix build on darwin
Date: Wed, 05 Nov 2025 08:50:35 +0000
Message-ID: <458760.c3489987796@nixpkgs.nixlore.dev>
In-Reply-To: <458760@nixpkgs.nixlore.dev>
References: <458760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458760#issuecomment-3489987796
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458760`
Commit: [`1701d4b756545542d70452cacd014e6d3340466c`](https://github.com/NixOS/nixpkgs/commit/1701d4b756545542d70452cacd014e6d3340466c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1701d4b756545542d70452cacd014e6d3340466c..pull/458760/head))
Merge: [`4c215c46237bcc03a14a7af26ac8c647486ff413`](https://github.com/NixOS/nixpkgs/commit/4c215c46237bcc03a14a7af26ac8c647486ff413)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19096070022

---
### `x86_64-linux`

  :x: 1 package failed to build:

- clmagma

  :white_check_mark: 1 package built:

- clblas

---

Error logs: `x86_64-linux`

clmagma
<pre>Warning: Unused dummy argument &#x27;ilo&#x27; at (1) [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gfortran/Error-and-Warning-Options.html#index-Wunused-dummy-argument-Wunused-dummy-argument8;;]
ssyt21.f:303:9:

  303 |       IF( ANORM.GT.WNORM ) THEN
      |         ^
Warning: &#x27;wnorm&#x27; may be used uninitialized [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wmaybe-uninitialized-Wmaybe-uninitialized8;;]
ssyt21.f:149:55:

  149 |       REAL               ANORM, ULP, UNFL, VSAVE, WNORM
      |                                                       ^
note: &#x27;wnorm&#x27; was declared here
gfortran -fPIC -O3 -DADD_ -Wall -I/nix/store/m056xphljsfwwww6j33a2j5a0igccz91-clblas-2.12/include -I../../include -I../../control -c sort01.f -o sort01.o
gfortran -fPIC -O3 -DADD_ -Wall -I/nix/store/m056xphljsfwwww6j33a2j5a0igccz91-clblas-2.12/include -I../../include -I../../control -c sqrt02.f -o sqrt02.o
gfortran -fPIC -O3 -DADD_ -Wall -I/nix/store/m056xphljsfwwww6j33a2j5a0igccz91-clblas-2.12/include -I../../include -I../../control -c slarfy.f -o slarfy.o
gfortran -fPIC -O3 -DADD_ -Wall -I/nix/store/m056xphljsfwwww6j33a2j5a0igccz91-clblas-2.12/include -I../../include -I../../control -c sstt21.f -o sstt21.o
ar cr liblapacktest.a zbdt01.o zget22.o zhet21.o zhst01.o zunt01.o zqrt02.o zlarfy.o zstt21.o cbdt01.o cget22.o chet21.o chst01.o cunt01.o cqrt02.o clarfy.o cstt21.o dbdt01.o dget22.o dsyt21.o dhst01.o dort01.o dqrt02.o dlarfy.o dstt21.o sbdt01.o sget22.o ssyt21.o shst01.o sort01.o sqrt02.o slarfy.o sstt21.o
ranlib liblapacktest.a
make[2]: Leaving directory &#x27;/build/clmagma-1.3.0/testing/lin&#x27;
make[1]: Leaving directory &#x27;/build/clmagma-1.3.0/testing&#x27;
make: *** [Makefile:32: test] Error 2</pre>

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- clblas

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- clblas

---

Error logs: `x86_64-darwin`

clblas
<pre>In file included from /nix/build/nix-8731-171007369/source/src/library/blas/AutoGemm/UserGemmKernelSources/UserGemmKernelSourceIncludes.cpp:45:
/nix/build/nix-8731-171007369/source/src/library/blas/AutoGemm/UserGemmKernelSources/sgemm_Col_NT_B1_MX032_NX032_KX16_SINGLE_src.cpp:30:10: warning: &#x27;M2x2&#x27; macro redefined [-Wmacro-redefined]
   30 | #define  M2x2 \
      |          ^
/nix/build/nix-8731-171007369/source/src/library/blas/AutoGemm/UserGemmKernelSources/sgemm_Col_TN_B1_MX032_NX032_KX16_src.cpp:22:10: note: previous definition is here
   22 | #define  M2x2 \
      |          ^
In file included from /nix/build/nix-8731-171007369/source/src/build/include/AutoGemmIncludes/AutoGemmKernelSources.cpp:10:
In file included from /nix/build/nix-8731-171007369/source/src/library/blas/AutoGemm/UserGemmKernelSources/UserGemmKernelSourceIncludes.cpp:47:
/nix/build/nix-8731-171007369/source/src/library/blas/AutoGemm/UserGemmKernelSources/sgemm_Col_NN_B1_MX032_NX032_KX16_BRANCH_src.cpp:27:10: warning: &#x27;M2x2&#x27; macro redefined [-Wmacro-redefined]
   27 | #define  M2x2 \
      |          ^
/nix/build/nix-8731-171007369/source/src/library/blas/AutoGemm/UserGemmKernelSources/sgemm_Col_NT_B1_MX032_NX032_KX16_SINGLE_src.cpp:30:10: note: previous definition is here
   30 | #define  M2x2 \
      |          ^
[ 71%] Building CXX object library/CMakeFiles/clBLAS.dir/blas/AutoGemm/UserGemmKernelSources/UserGemmClKernels.cc.o
4 warnings generated.
[ 71%] Linking CXX shared library libclBLAS.dylib
[ 71%] Built target clBLAS
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- clblas

---

Error logs: `aarch64-darwin`

clblas
<pre>      |          ^
/nix/build/nix-7041-467227876/source/src/library/blas/AutoGemm/UserGemmKernelSources/sgemm_Col_TN_B1_MX032_NX032_KX16_src.cpp:22:10: note: previous definition is here
   22 | #define  M2x2 \
      |          ^
In file included from /nix/build/nix-7041-467227876/source/src/build/include/AutoGemmIncludes/AutoGemmKernelSources.cpp:10:
In file included from /nix/build/nix-7041-467227876/source/src/library/blas/AutoGemm/UserGemmKernelSources/UserGemmKernelSourceIncludes.cpp:47:
/nix/build/nix-7041-467227876/source/src/library/blas/AutoGemm/UserGemmKernelSources/sgemm_Col_NN_B1_MX032_NX032_KX16_BRANCH_src.cpp:27:10: warning: &#x27;M2x2&#x27; macro redefined [-Wmacro-redefined]
   27 | #define  M2x2 \
      |          ^
/nix/build/nix-7041-467227876/source/src/library/blas/AutoGemm/UserGemmKernelSources/sgemm_Col_NT_B1_MX032_NX032_KX16_SINGLE_src.cpp:30:10: note: previous definition is here
   30 | #define  M2x2 \
      |          ^
[ 69%] Building CXX object library/tools/tune/CMakeFiles/tune.dir/__/__/blas/gens/asum.cpp.o
[ 70%] Linking CXX executable ../../../staging/clBLAS-tune
[ 70%] Built target tune
[ 71%] Building CXX object library/CMakeFiles/clBLAS.dir/blas/AutoGemm/UserGemmKernelSources/UserGemmClKernels.cc.o
4 warnings generated.
[ 71%] Linking CXX shared library libclBLAS.dylib
[ 71%] Built target clBLAS
make: *** [Makefile:156: all] Error 2</pre>
