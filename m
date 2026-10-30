From: "rosscarter154" <rosscarter154@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] folly: fix cross compilation
Date: Fri, 30 Oct 2026 00:31:46 +0000
Message-ID: <580747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580747
X-GitHub-Login: rosscarter154
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The existing cross compilation target failed on a number of cmake try_run commands:
```
       > -- Performing Test FOLLY_HAVE_WEAK_SYMBOLS - Failed
       > -- Performing Test FOLLY_HAVE_LINUX_VDSO
       > CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
       >    FOLLY_HAVE_LINUX_VDSO_EXITCODE (advanced)
       > For details see /build/source/build/TryRunResults.cmake
       > -- Performing Test FOLLY_HAVE_LINUX_VDSO - Failed
       > -- Performing Test FOLLY_HAVE_WCHAR_SUPPORT
       > CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
       >    FOLLY_HAVE_WCHAR_SUPPORT_EXITCODE (advanced)
       > For details see /build/source/build/TryRunResults.cmake
       > -- Performing Test FOLLY_HAVE_WCHAR_SUPPORT - Failed
       > -- Performing Test FOLLY_HAVE_EXTRANDOM_SFMT19937
       > -- Performing Test FOLLY_HAVE_EXTRANDOM_SFMT19937 - Success
       > -- Performing Test HAVE_VSNPRINTF_ERRORS
       > CMake Error: try_run() invoked in cross-compiling mode, please set the following cache variables appropriately:
       >    HAVE_VSNPRINTF_ERRORS_EXITCODE (advanced)
       > For details see /build/source/build/TryRunResults.cmake
       > -- Performing Test HAVE_VSNPRINTF_ERRORS - Failed
       > -- Performing Test COMPILER_HAS_M_PCLMUL
       > -- Performing Test COMPILER_HAS_M_PCLMUL - Failed
       > -- Performing Test COMPILER_HAS_F_COROUTINES
       > -- Performing Test COMPILER_HAS_F_COROUTINES - Success
       > -- GCC has C++ coroutines support, enabling for Folly.
       > -- Configuring incomplete, errors occurred!
```
Looking at the cmake docs for [CMAKE_CROSSCOMPILING_EMULATOR](https://cmake.org/cmake/help/latest/variable/CMAKE_CROSSCOMPILING_EMULATOR.html) specifically calls out this try_run command as a use case. Therefore, this PR sets up the cross compiling emulator properly and as a result the `.#pkgsCross.aarch64-multiplatform.folly` derivation builds successfully.

The non-cross derivation does not change its hash.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580747
base-commit: 3c404f15212c2e1cecf2c4bf6d367bc2f0f939e2
