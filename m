From: "Alessandro-Barbieri" <Alessandro-Barbieri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: qrupdate
Date: Fri, 01 Aug 2025 23:01:59 +0000
Message-ID: <430238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430238
X-GitHub-Login: Alessandro-Barbieri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Steps to reproduce

override blas and lapack with amd-blis and amd-libflame
```
      (self: super: {
          blas =
            super.blas.override {
              blasProvider = self.amd-blis;
            };
          lapack =
            super.lapack.override {
              lapackProvider = self.amd-libflame;
            };
})
```
try to install cvxopt

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

### Link to Hydra build job

_No response_

### Relevant log output
```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/4z87zwwv5hr9qgc6lx4ljhwsk4mbdbiz-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 1753199226 of file "source/lapack-missing/.gitmodules"
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/share/doc/qrupdate-ng -DCMAKE_INSTALL_INFODIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/include -DCMAKE_INSTALL_SBINDIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/daqvllcd5f499pd9jkj12aal6w1jws7g-gfortran-wrapper-14.2.1.20250322/bin/strip -DCMAKE_RANLIB=/nix/store/daqvllcd5f499pd9jkj12aal6w1jws7g-gfortran-wrapper-14.2.1.20250322/bin/ranlib -DCMAKE_AR=/nix/store/daqvllcd5f499pd9jkj12aal6w1jws7g-gfortran-wrapper-14.2.1.20250322/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/hcf03lp3dc3028z73cj44n6sbrsyq23i-qrupdate-1.1.5 -DCMAKE_Fortran_FLAGS=-std=legacy
CMake Deprecation Warning at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake < 3.10 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value.  Or, use the <min>...<max> syntax
  to tell CMake that the project requires at least <min> but has been updated
  to work with policies introduced by <max> or earlier.


-- The Fortran compiler identification is GNU 14.2.1
-- Detecting Fortran compiler ABI info
-- Detecting Fortran compiler ABI info - done
-- Check for working Fortran compiler: /nix/store/daqvllcd5f499pd9jkj12aal6w1jws7g-gfortran-wrapper-14.2.1.20250322/bin/gfortran - skipped
-- Fortran compiler supports -frecursive
-- Fortran compiler supports -fPIC
-- Fortran compiler supports -fimplicit-none
-- Fortran compiler supports -Wimplicit-procedure
-- Fortran compiler supports -Wall
-- Fortran compiler supports -Wunused
-- Fortran compiler supports -Warray-temporaries
-- Fortran compiler supports -fbacktrace
-- Fortran compiler supports -Wshadow
-- Looking for Fortran sgemm
-- Looking for Fortran sgemm - not found
-- Looking for Fortran sgemm
-- Looking for Fortran sgemm - found
-- Found BLAS: /nix/store/m6vjyxbnnlm9msnfbkvv5a0vqizckzar-blas-3/lib/libblas.so
-- BLAS Vendor: All
-- Looking for Fortran cheev
-- Looking for Fortran cheev - found
-- Found LAPACK: /nix/store/45jz41i9gkz200l3mzz7i2hf6bypbvxz-lapack-3/lib/liblapack.so;/nix/store/m6vjyxbnnlm9msnfbkvv5a0vqizckzar-blas-3/lib/libblas.so
-- ------------ Build Information --------------
-- CMAKE_Fortran_FLAGS:  -std=legacy -frecursive -fPIC -fimplicit-none
-- CMAKE_Fortran_FLAGS_DEBUG:  -g -Wimplicit-procedure -Wall -Wunused -Warray-temporaries -fbacktrace -Wshadow
-- CMAKE_Fortran_FLAGS_RELEASE:  -O3
-- BLAS Libraries: /nix/store/m6vjyxbnnlm9msnfbkvv5a0vqizckzar-blas-3/lib/libblas.so
-- LAPACK Libraries: /nix/store/45jz41i9gkz200l3mzz7i2hf6bypbvxz-lapack-3/lib/liblapack.so;/nix/store/m6vjyxbnnlm9msnfbkvv5a0vqizckzar-blas-3/lib/libblas.so
-- Build Type: Release
-- Debug: OFF
-- Shared Libs: ON
-- ---------------------------------------------
-- Configuring done (4.9s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_CXX_COMPILER
    CMAKE_C_COMPILER
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12 SHELL=/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/bash
[  1%] Building Fortran object test/CMakeFiles/utils.dir/utils.f.o
[  2%] Building Fortran object src/CMakeFiles/qrupdate.dir/cchshx.f.o
[  3%] Building Fortran object src/CMakeFiles/qrupdate.dir/cgqvec.f.o
[  4%] Building Fortran object src/CMakeFiles/qrupdate.dir/clu1up.f.o
[  5%] Building Fortran object src/CMakeFiles/qrupdate.dir/cch1dn.f.o
[  5%] Building Fortran object src/CMakeFiles/qrupdate.dir/caxcpy.f.o
[  6%] Building Fortran object src/CMakeFiles/qrupdate.dir/cch1up.f.o
[  7%] Building Fortran object src/CMakeFiles/qrupdate.dir/clup1up.f.o
[  8%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqhqr.f.o
[  9%] Building Fortran object src/CMakeFiles/qrupdate.dir/cchdex.f.o
[ 10%] Building Fortran object src/CMakeFiles/qrupdate.dir/cchinx.f.o
[ 11%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqr1up.f.o
[ 12%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqrdec.f.o
[ 13%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqrinc.f.o
[ 14%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqrder.f.o
[ 15%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqrinr.f.o
[ 16%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqrot.f.o
[ 17%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqrshc.f.o
[ 18%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqrqh.f.o
[ 19%] Building Fortran object src/CMakeFiles/qrupdate.dir/dch1dn.f.o
[ 20%] Building Fortran object src/CMakeFiles/qrupdate.dir/cqrtv1.f.o
[ 21%] Building Fortran object src/CMakeFiles/qrupdate.dir/dch1up.f.o
[ 22%] Building Fortran object src/CMakeFiles/qrupdate.dir/dchinx.f.o
[ 23%] Building Fortran object src/CMakeFiles/qrupdate.dir/dchdex.f.o
[ 24%] Building Fortran object src/CMakeFiles/qrupdate.dir/dchshx.f.o
[ 25%] Building Fortran object src/CMakeFiles/qrupdate.dir/dlup1up.f.o
[ 26%] Building Fortran object src/CMakeFiles/qrupdate.dir/dlu1up.f.o
[ 27%] Building Fortran object src/CMakeFiles/qrupdate.dir/dgqvec.f.o
[ 28%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqhqr.f.o
[ 29%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqrdec.f.o
[ 30%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqr1up.f.o
[ 31%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqrinc.f.o
[ 32%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqrder.f.o
[ 33%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqrinr.f.o
[ 34%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqrot.f.o
[ 34%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqrqh.f.o
[ 35%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqrshc.f.o
[ 36%] Building Fortran object src/CMakeFiles/qrupdate.dir/sch1up.f.o
[ 37%] Building Fortran object src/CMakeFiles/qrupdate.dir/dqrtv1.f.o
[ 38%] Building Fortran object src/CMakeFiles/qrupdate.dir/sch1dn.f.o
[ 39%] Building Fortran object src/CMakeFiles/qrupdate.dir/schdex.f.o
[ 40%] Building Fortran object src/CMakeFiles/qrupdate.dir/schinx.f.o
[ 41%] Building Fortran object src/CMakeFiles/qrupdate.dir/sgqvec.f.o
[ 42%] Building Fortran object src/CMakeFiles/qrupdate.dir/schshx.f.o
[ 43%] Building Fortran object src/CMakeFiles/qrupdate.dir/slu1up.f.o
[ 44%] Building Fortran object src/CMakeFiles/qrupdate.dir/slup1up.f.o
[ 45%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqhqr.f.o
[ 46%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqr1up.f.o
[ 47%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqrdec.f.o
[ 48%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqrder.f.o
[ 49%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqrinc.f.o
[ 50%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqrinr.f.o
[ 51%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqrot.f.o
[ 52%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqrqh.f.o
[ 53%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqrshc.f.o
[ 54%] Building Fortran object src/CMakeFiles/qrupdate.dir/zch1dn.f.o
[ 55%] Building Fortran object src/CMakeFiles/qrupdate.dir/sqrtv1.f.o
[ 56%] Building Fortran object src/CMakeFiles/qrupdate.dir/zaxcpy.f.o
[ 57%] Building Fortran object src/CMakeFiles/qrupdate.dir/zch1up.f.o
[ 58%] Building Fortran object src/CMakeFiles/qrupdate.dir/zchinx.f.o
[ 59%] Building Fortran object src/CMakeFiles/qrupdate.dir/zchdex.f.o
[ 60%] Building Fortran object src/CMakeFiles/qrupdate.dir/zchshx.f.o
[ 61%] Building Fortran object src/CMakeFiles/qrupdate.dir/zgqvec.f.o
[ 62%] Building Fortran object src/CMakeFiles/qrupdate.dir/zlu1up.f.o
[ 63%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqhqr.f.o
[ 64%] Building Fortran object src/CMakeFiles/qrupdate.dir/zlup1up.f.o
[ 65%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqrdec.f.o
[ 66%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqrder.f.o
[ 66%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqrinc.f.o
[ 67%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqr1up.f.o
[ 68%] Linking Fortran static library libutils.a
[ 69%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqrinr.f.o
[ 70%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqrot.f.o
[ 71%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqrqh.f.o
[ 72%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqrshc.f.o
[ 73%] Building Fortran object src/CMakeFiles/qrupdate.dir/zqrtv1.f.o
[ 73%] Built target utils
[ 74%] Linking Fortran shared library libqrupdate.so
[ 74%] Built target qrupdate
[ 75%] Building Fortran object test/CMakeFiles/tch1up.dir/tch1up.f.o
[ 76%] Building Fortran object test/CMakeFiles/tch1dn.dir/tch1dn.f.o
[ 77%] Building Fortran object test/CMakeFiles/tchshx.dir/tchshx.f.o
[ 78%] Building Fortran object test/CMakeFiles/tqrder.dir/tqrder.f.o
[ 79%] Building Fortran object test/CMakeFiles/tqrdec.dir/tqrdec.f.o
[ 80%] Building Fortran object test/CMakeFiles/tlup1up.dir/tlup1up.f.o
[ 81%] Building Fortran object test/CMakeFiles/tqrinc.dir/tqrinc.f.o
[ 82%] Building Fortran object test/CMakeFiles/tlu1up.dir/tlu1up.f.o
[ 83%] Building Fortran object test/CMakeFiles/tchinx.dir/tchinx.f.o
[ 84%] Building Fortran object test/CMakeFiles/tqr1up.dir/tqr1up.f.o
[ 85%] Building Fortran object test/CMakeFiles/tchdex.dir/tchdex.f.o
[ 86%] Building Fortran object test/CMakeFiles/tqrinr.dir/tqrinr.f.o
[ 87%] Linking Fortran executable tch1up
[ 88%] Linking Fortran executable tch1dn
[ 89%] Linking Fortran executable tchshx
[ 90%] Linking Fortran executable tqrder
[ 91%] Linking Fortran executable tqrdec
[ 92%] Linking Fortran executable tlu1up
[ 93%] Linking Fortran executable tlup1up
[ 94%] Linking Fortran executable tqr1up
[ 95%] Linking Fortran executable tqrinc
[ 96%] Linking Fortran executable tchinx
[ 97%] Linking Fortran executable tchdex
[ 98%] Linking Fortran executable tqrinr
[ 98%] Built target tch1up
[ 98%] Built target tch1dn
[ 99%] Building Fortran object test/CMakeFiles/tqrshc.dir/tqrshc.f.o
[ 99%] Built target tchshx
[ 99%] Built target tlu1up
[ 99%] Built target tlup1up
[ 99%] Built target tqrder
[ 99%] Built target tqr1up
[ 99%] Built target tqrdec
[ 99%] Built target tqrinc
[ 99%] Built target tchinx
[100%] Built target tchdex
[100%] Linking Fortran executable tqrshc
[100%] Built target tqrinr
[100%] Built target tqrshc
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
check flags: SHELL=/nix/store/ih68ar79msmj0496pgld4r3vqfr7bbin-bash-5.2p37/bin/bash VERBOSE=y test
Running tests...
/nix/store/29ax4k0a83zhz43lb73cv610d95wdsx1-cmake-3.31.6/bin/ctest --force-new-ctest-process 
Test project /build/source/build
      Start  1: test_tch1dn
      Start  2: test_tch1up
      Start  3: test_tchdex
      Start  4: test_tchinx
      Start  5: test_tchshx
      Start  6: test_tlu1up
      Start  7: test_tlup1up
      Start  8: test_tqr1up
      Start  9: test_tqrdec
      Start 10: test_tqrder
      Start 11: test_tqrinc
      Start 12: test_tqrinr
 1/13 Test  #6: test_tlu1up ......................   Passed    0.46 sec
      Start 13: test_tqrshc
 2/13 Test  #7: test_tlup1up .....................   Passed    0.46 sec
 3/13 Test #12: test_tqrinr ......................   Passed    1.99 sec
 4/13 Test #10: test_tqrder ......................   Passed    2.26 sec
 5/13 Test  #2: test_tch1up ......................***Failed    3.34 sec

 testing Cholesky rank-1 update routines.
 All residual errors are expected to be small.

 sch1up test:
      residual error =              0.163398780823E+02       FAIL
 dch1up test:
      residual error =              0.181205456641E+02       FAIL
 cch1up test:
      residual error =              0.152587890625E-04       PASS
 zch1up test:
      residual error =              0.285361874708E-13       PASS
----------------------------------------------------------------------
 total:     PASSED   2     FAILED   2

Note: The following floating-point exceptions are signalling: IEEE_DENORMAL
STOP 1

 6/13 Test #11: test_tqrinc ......................   Passed    3.16 sec
 7/13 Test  #9: test_tqrdec ......................   Passed    3.51 sec
 8/13 Test  #1: test_tch1dn ......................***Failed    3.67 sec

 testing Cholesky rank-1 downdate routines.
 All residual errors are expected to be small.

 sch1dn test:
      residual error =              0.163398742676E+02       FAIL
 dch1dn test:
      residual error =              0.181205456641E+02       FAIL
 cch1dn test:
      residual error =              0.114596032290E-04       PASS
 zch1dn test:
      residual error =              0.213162820728E-13       PASS
----------------------------------------------------------------------
 total:     PASSED   2     FAILED   2

Note: The following floating-point exceptions are signalling: IEEE_UNDERFLOW_FLAG IEEE_DENORMAL
STOP 1

 9/13 Test  #4: test_tchinx ......................***Failed    3.84 sec

 testing Cholesky symmetric insert routines.
 All residual errors are expected to be small.

 schinx test:
      residual error =              0.163398742676E+02       FAIL
 dchinx test:
      residual error =              0.181135123196E+02       FAIL
 cchinx test:
      residual error =              0.768876816437E-05       PASS
 zchinx test:
      residual error =              0.142385832386E-13       PASS
----------------------------------------------------------------------
 total:     PASSED   2     FAILED   2

Note: The following floating-point exceptions are signalling: IEEE_UNDERFLOW_FLAG IEEE_DENORMAL
STOP 1

10/13 Test  #3: test_tchdex ......................***Failed    4.03 sec

 testing Cholesky symmetric delete routines.
 All residual errors are expected to be small.

 schdex test:
      residual error =              0.163398742676E+02       FAIL
 dchdex test:
      residual error =              0.181135123196E+02       FAIL
 cchdex test:
      residual error =              0.954865663516E-05       PASS
 zchdex test:
      residual error =              0.284217094304E-13       PASS
----------------------------------------------------------------------
 total:     PASSED   2     FAILED   2

Note: The following floating-point exceptions are signalling: IEEE_UNDERFLOW_FLAG IEEE_DENORMAL
STOP 1

11/13 Test #13: test_tqrshc ......................   Passed    3.53 sec
12/13 Test  #8: test_tqr1up ......................   Passed    4.03 sec
13/13 Test  #5: test_tchshx ......................***Failed    4.36 sec

 testing QR column shift routines.
 All residual errors are expected to be small.

 schshx test (left shift):
      residual error =              0.163398742676E+02       FAIL
 dchshx test (left shift):
      residual error =              0.181135123196E+02       FAIL
 cchshx test (left shift):
      residual error =              0.114440917969E-04       PASS
 zchshx test (left shift):
      residual error =              0.177760540151E-13       PASS
 schshx test (right shift):
      residual error =              0.173504104614E+02       FAIL
 dchshx test (right shift):
      residual error =              0.178075760678E+02       FAIL
 cchshx test (right shift):
      residual error =              0.953841936280E-05       PASS
 zchshx test (right shift):
      residual error =              0.179622969087E-13       PASS
----------------------------------------------------------------------
 total:     PASSED   4     FAILED   4

STOP 1


62% tests passed, 5 tests failed out of 13

Total Test time (real) =   4.41 sec

The following tests FAILED:
	  1 - test_tch1dn (Failed)
	  2 - test_tch1up (Failed)
	  3 - test_tchdex (Failed)
	  4 - test_tchinx (Failed)
	  5 - test_tchshx (Failed)
Errors while running CTest
make: *** [Makefile:71: test] Error 8
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-1007-realtime, NixOS, 25.05 (Warbler), 25.05.806796.92c2e04a4755`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/cgfhd6dvaml5h4863wybi63ryp6mwy2f-nixos-25.05/nixos`

### Notify maintainers

@doronbehar
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/430238
