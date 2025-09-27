From: "SaltyKitkat" <SaltyKitkat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.tbb_2022
Date: Sat, 27 Sep 2025 12:16:45 +0000
Message-ID: <446628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/446628
X-GitHub-Login: SaltyKitkat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

```
nix build nixpkgs#pkgsLLVM.tbb_2022
```

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/f3a6v1ya2871ikrwg0cm0hjhwl30wha2-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/2rwkhxxcjrdipv4znbjqqqhc4bvvvkik-fix-musl-build.patch
patching file src/tbbmalloc_proxy/proxy.h
applying patch /nix/store/a4v9sml06wzbw1752jwjdzvgl73k3ib0-fix-32-bit-powerpc-build.patch
patching file cmake/compilers/GNU.cmake
Hunk #1 succeeded at 75 with fuzz 2 (offset 31 lines).
applying patch /nix/store/ar5zwjl6xvd2s3fhjrzs4c34rsyw4dqz-fix-libtbbmalloc-dlopen.patch
patching file src/tbbmalloc/tbbmalloc.cpp
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
fixing cmake files...
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO>
-- The CXX compiler identification is Clang 19.1.7
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/qz6q99588ckr8f0277gvb8rrdh56dw8a-x86_64-unknown-linux-gnu-clang-wrapper-19.>
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- Looking for getcontext
-- Looking for getcontext - found
-- IPO enabled
-- The C compiler identification is Clang 19.1.7
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/qz6q99588ckr8f0277gvb8rrdh56dw8a-x86_64-unknown-linux-gnu-clang-wrapper-19.1.>
-- Detecting C compile features
-- Detecting C compile features - done
-- HWLOC target HWLOC::hwloc_static doesn't exist. The tbbbind target cannot be created
-- HWLOC target HWLOC::hwloc_2 doesn't exist. The tbbbind_2_0 target cannot be created
-- HWLOC target HWLOC::hwloc_2_5 doesn't exist. The tbbbind_2_5 target cannot be created
-- Performing Test LINKER_HAS_NO_AS_NEEDED
-- Performing Test LINKER_HAS_NO_AS_NEEDED - Success
-- Configuring done (0.9s)
-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025


-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j12
[1/330] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/__/tbb/itt_notify.cpp.o
[2/330] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/tbbmalloc.cpp.o
[3/330] Building CXX object src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/function_replacement.cpp.o
[4/330] Building CXX object src/tbbmalloc_proxy/CMakeFiles/tbbmalloc_proxy.dir/proxy.cpp.o
[5/330] Building CXX object src/tbbmalloc/CMakeFiles/tbbmalloc.dir/backref.cpp.o
......
[330/330] Linking CXX executable clang_19.1_cxx11_64_release/test_malloc_whitebox
buildPhase completed in 4 minutes 33 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing ctestCheckHook
ctest flags: -j12 --output-on-failure
Test project /build/source/build
        Start   1: test_tick_count
  1/137 Test   #1: test_tick_count ..........................   Passed    0.01 sec
......
 65/137 Test  #65: test_global_control ......................Subprocess aborted***Exception:   0.01 sec
libc++abi: terminating due to uncaught exception of type doctest::detail::TestFailureException
[doctest] doctest version is "2.4.11"
[doctest] run with "--help" for options
===============================================================================
test/tbb/test_global_control.cpp:239:
TEST CASE:  prolong lifetime advanced

test/tbb/test_global_control.cpp:140: FATAL ERROR: REQUIRE( false ) is NOT correct!
  values: REQUIRE( false )

test/tbb/test_global_control.cpp:239: FATAL ERROR: test case CRASHED: SIGABRT - Abort (abnormal termination) signal

===============================================================================
[doctest] test cases: 3 | 2 passed | 1 failed | 2 skipped
[doctest] assertions: 6 | 5 passed | 1 failed |
[doctest] Status: FAILURE!

        Start  66: test_task
 66/137 Test  #66: test_task ................................   Passed    0.69 sec
        Start  67: test_concurrent_monitor
 67/137 Test  #67: test_concurrent_monitor ..................   Passed    0.06 sec
        Start  68: test_scheduler_mix
 68/137 Test  #68: test_scheduler_mix .......................   Passed    0.79 sec
        Start  69: test_handle_perror
 69/137 Test  #69: test_handle_perror .......................   Passed    0.00 sec
        Start  70: test_arena_constraints
 70/137 Test  #70: test_arena_constraints ...................   Passed    0.01 sec
        Start  71: test_tbb_fork
 71/137 Test  #71: test_tbb_fork ............................   Passed    1.14 sec
        Start  72: test_tbb_header
 72/137 Test  #72: test_tbb_header ..........................***Failed    0.00 sec
[doctest] doctest version is "2.4.11"
[doctest] run with "--help" for options
===============================================================================
test/tbb/test_tbb_header.cpp:315:
TEST CASE:  Test for deifinition presence

test/tbb/test_tbb_header.cpp:157: ERROR: CHECK( false ) is NOT correct!
  values: CHECK( false )
  logged: Unrecognized exception. Likely RTTI related exports are missing

===============================================================================
test/tbb/test_tbb_header.cpp:322:
TEST CASE:  Test for multiple definition linker error

test/tbb/test_tbb_header.cpp:157: ERROR: CHECK( false ) is NOT correct!
  values: CHECK( false )
  logged: Unrecognized exception. Likely RTTI related exports are missing

===============================================================================
[doctest] test cases:  2 |  0 passed | 2 failed | 0 skipped
[doctest] assertions: 66 | 64 passed | 2 failed |
[doctest] Status: FAILURE!

        Start  73: conformance_tick_count
 73/137 Test  #73: conformance_tick_count ...................   Passed    0.00 sec
......
        Start 137: test_malloc_new_handler
137/137 Test #137: test_malloc_new_handler ..................   Passed    0.00 sec

99% tests passed, 2 tests failed out of 137

Total Test time (real) =  72.23 sec

The following tests FAILED:
         65 - test_global_control (Subprocess aborted)
         72 - test_tbb_header (Failed)
Errors while running CTest
```

### Additional context

_No response_

### System metadata

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.9, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/446628
