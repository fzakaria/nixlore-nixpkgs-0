From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-graphics-compiler: avoid git gc data race
Date: Fri, 28 Aug 2026 08:10:00 +0000
Message-ID: <557296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557296
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the package on ZFS was 100% of the time broken for me, due to a `.git` directory corruption in the configure phase:
```log
...
-- [LLVM] : Copying stock LLVM sources /build/llvm-project to /build/build/IGC/llvm-deps-17.0.6/src/llvm
Error copying directory from "/build/llvm-project/.git" to "/build/build/IGC/llvm-deps-17.0.6/src/.git": No such file or directory
-- [LLVM] : Copying LLVM common CMake utils /build/llvm-project/cmake to /build/build/IGC/llvm-deps-17.0.6/src/cmake
...
```
It looks like committing many files into the newly created repository always triggers a background gc, which at least on ZFS (and maybe depending on the builder load) would run long enough, that the copy performed by cmake would abort in the middle, due to files and folders disappearing during the copy.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

### `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review --tests`
Commit: `73453610d85663dae6e42e796316ea2fc5899cf1`

---
### `x86_64-linux`

  :white_check_mark: 4 tests built:

- intel-llvm.tests.sycl-compile-native_cpu
- intel-llvm.tests.sycl-compile-spir64
- intelLlvmStdenv.tests.succeedOnFailure
- intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures

  :white_check_mark: 7 packages built:

- intel-graphics-compiler
- intel-compute-runtime (intel-graphics-compiler.tests.intel-compute-runtime)
- onedpl (intel-llvm.tests.onedpl)
- generic-sycl-components
- intel-llvm
- intelLlvmStdenv
- oneMath

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557296
base-commit: 83d19f3f8a41400e8d6d9d565d55133e4c8ec12e
