From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: disable zblas3 test on i686
Date: Wed, 24 Jun 2026 09:09:50 +0000
Message-ID: <534853.rc3465895623@nixpkgs.nixlore.dev>
In-Reply-To: <534853.rc3465720405@nixpkgs.nixlore.dev>
References: <534853@nixpkgs.nixlore.dev> <534853.rc3465720405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534853#discussion_r3465895623
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
> @@ -273,6 +273,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    doCheck = true;
>  
> +  # Disables the test zblas3, which is very slow (>1h runtime) when building for i686

I think it also build the i686 in your case.
I just tested building the x86_64 version and the zblas3 test finished in 27 seconds.

```
check flags: SHELL=/nix/store/zh1ijdhb6gng1509b1zrilb6xlzx60j6-bash-5.3p9/bin/bash VERBOSE=y test
Running tests...
/nix/store/k1b82rs72af124wmq6nb00nhw5i7ikp7-cmake-4.1.2/bin/ctest
Test project /build/source/build
      Start  1: openblas_utest
      Start  2: openblas_utest_ext
      Start  3: sblas1
      Start  4: sblas2
      Start  5: sblas3
      Start  6: dblas1
      Start  7: dblas2
      Start  8: dblas3
      Start  9: cblas1
      Start 10: cblas2
      Start 11: cblas3
      Start 12: cblas3_3m
      Start 13: zblas1
      Start 14: zblas2
      Start 15: zblas3
      Start 16: zblas3_3m
      Start 17: xscblat1
      Start 18: xscblat2
      Start 19: xscblat3
      Start 20: xdcblat1
      Start 21: xdcblat2
      Start 22: xdcblat3
      Start 23: xccblat1
      Start 24: xccblat2
 1/30 Test  #3: sblas1 ...........................   Passed    0.05 sec
 2/30 Test  #6: dblas1 ...........................   Passed    0.05 sec
 3/30 Test  #9: cblas1 ...........................   Passed    0.05 sec
 4/30 Test #13: zblas1 ...........................   Passed    0.04 sec
 5/30 Test #17: xscblat1 .........................   Passed    0.03 sec
 6/30 Test #20: xdcblat1 .........................   Passed    0.02 sec
      Start 25: xccblat3
      Start 26: xccblat3_3m
      Start 27: xzcblat1
      Start 28: xzcblat2
      Start 29: xzcblat3
      Start 30: xzcblat3_3m
 7/30 Test #23: xccblat1 .........................   Passed    0.06 sec
 8/30 Test #27: xzcblat1 .........................   Passed    0.03 sec
 9/30 Test  #5: sblas3 ...........................   Passed    0.10 sec
10/30 Test #12: cblas3_3m ........................   Passed    0.12 sec
11/30 Test #16: zblas3_3m ........................   Passed    0.14 sec
12/30 Test #26: xccblat3_3m ......................   Passed    0.20 sec
13/30 Test  #8: dblas3 ...........................   Passed    0.26 sec
14/30 Test #25: xccblat3 .........................   Passed    0.41 sec
15/30 Test #30: xzcblat3_3m ......................   Passed    0.59 sec
16/30 Test  #2: openblas_utest_ext ...............   Passed    3.94 sec
17/30 Test  #1: openblas_utest ...................   Passed    4.17 sec
18/30 Test #11: cblas3 ...........................   Passed    8.79 sec
19/30 Test #15: zblas3 ...........................   Passed   27.97 sec
20/30 Test #29: xzcblat3 .........................   Passed   38.75 sec
21/30 Test #19: xscblat3 .........................   Passed   40.75 sec
22/30 Test #22: xdcblat3 .........................   Passed   44.88 sec
23/30 Test #10: cblas2 ...........................   Passed  151.38 sec
24/30 Test  #7: dblas2 ...........................   Passed  165.19 sec
25/30 Test #14: zblas2 ...........................   Passed  168.30 sec
26/30 Test  #4: sblas2 ...........................   Passed  169.80 sec
27/30 Test #21: xdcblat2 .........................   Passed  234.83 sec
28/30 Test #18: xscblat2 .........................   Passed  239.72 sec
29/30 Test #24: xccblat2 .........................   Passed  240.22 sec
30/30 Test #28: xzcblat2 .........................   Passed  240.29 sec

100% tests passed, 0 tests failed out of 30

Total Test time (real) = 240.39 sec
checkPhase completed in 4 minutes 9 seconds
```
