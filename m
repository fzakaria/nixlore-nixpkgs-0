From: "ndrwstn" <ndrwstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thrift 0.24.0 fails on aarch64-darwin because tests are still compiled
Date: Thu, 08 Oct 2026 15:54:06 +0000
Message-ID: <571774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571774
X-GitHub-Login: ndrwstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

`thrift-0.24.0` fails to build on `aarch64-darwin` with the current Darwin libc++ toolchain.

The package sets `doCheck = false` on Darwin, but still passes `BUILD_TESTING=TRUE` to CMake. As a result, Thrift's bundled Catch v1 tests are compiled even though checks are disabled.

## Steps To Reproduce

On `aarch64-darwin`, build:
```sh
nix build nixpkgs#thrift
```
or build a configuration containing:
```nix
python313Packages.markitdown
```
The latter exposes the dependency chain:
```text
markitdown -> pyarrow -> arrow-cpp -> thrift
```
## Expected behavior

Thrift should not compile its test targets on Darwin when `doCheck = false`.

## Actual behavior

The build compiles the bundled Catch v1 tests and fails with:
```text
error: static assertion failed due to requirement
'__libcpp_random_is_valid_urng<Catch::RandomNumberGenerator, void>::value'
```
Relevant source:
```text
compiler/cpp/tests/catch/catch.hpp:7159
```
The failure occurs while compiling:
```text
compiler/cpp/tests/CMakeFiles/thrift_compiler_tests.dir/tests_main.cc.o
```
## Additional context

The evaluated package has:
```nix
doCheck = false
```
but its evaluated CMake flags include:
```text
-DBUILD_TESTING:BOOL=TRUE
```
The failure is therefore during the build phase, before the disabled check phase matters.

The failure log also shows the current Darwin libc++ headers:
```text
libcxx-21.1.6+apple-sdk-26.4
```
## Possible fix

Make the CMake test flag explicitly match the Darwin test policy, for example:
```nix
(lib.cmakeBool "BUILD_TESTING" (!static && !stdenv.hostPlatform.isDarwin))
```
Alternatively, ensure that the `BUILD_TESTING` flag is derived from the final effective `doCheck` value and evaluates to `FALSE` on Darwin.

As a temporary downstream workaround, I override the existing `BUILD_TESTING` flag with:
```text
-DBUILD_TESTING:BOOL=FALSE
```
This allows the Thrift library/compiler to build and restores the `markitdown` dependency chain.

## Environment

- Platform: `aarch64-darwin`
- Nixpkgs branch: `nixos-26.05`
- Thrift: `0.24.0`
- Darwin libc++: `21.1.6`
- Apple SDK: `26.4`
- Nixpkgs revision: `e2ccecbf30866802b1db536246e0939eccbd7bfb`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/571774
