From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lief: don't build Python bindings when cross-compiling
Date: Mon, 07 Dec 2026 10:13:58 +0000
Message-ID: <598691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598691
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross compilation is broken for the Python bindings, so they are disabled when cross-compiling.

### aarch64
```
lief-aarch64-unknown-linux-gnu> -- Build Types:         Release
lief-aarch64-unknown-linux-gnu> CMake Error at /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
lief-aarch64-unknown-linux-gnu>   Could NOT find Python (missing: Python_INCLUDE_DIRS Development.Module)
lief-aarch64-unknown-linux-gnu>   (found suitable version "3.14.10", minimum required is "3.9")
lief-aarch64-unknown-linux-gnu> Call Stack (most recent call first):
lief-aarch64-unknown-linux-gnu>   /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
lief-aarch64-unknown-linux-gnu>   /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPython/Support.cmake:4450 (find_package_handle_standard_args)
lief-aarch64-unknown-linux-gnu>   /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPython.cmake:756 (include)
lief-aarch64-unknown-linux-gnu>   build/_deps/nanobind-src/CMakeLists.txt:145 (find_package)
lief-aarch64-unknown-linux-gnu> 
lief-aarch64-unknown-linux-gnu> -- Configuring incomplete, errors occurred! 
```
### riscv64
```
lief-riscv64-unknown-linux-gnu> -- Build Types:         Release
lief-riscv64-unknown-linux-gnu> CMake Error at /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
lief-riscv64-unknown-linux-gnu>   Could NOT find Python (missing: Python_INCLUDE_DIRS Development.Module)
lief-riscv64-unknown-linux-gnu>   (found suitable version "3.14.10", minimum required is "3.9")
lief-riscv64-unknown-linux-gnu> Call Stack (most recent call first):
lief-riscv64-unknown-linux-gnu>   /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
lief-riscv64-unknown-linux-gnu>   /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPython/Support.cmake:4450 (find_package_handle_standard_args)
lief-riscv64-unknown-linux-gnu>   /nix/store/alba1v6yhnp6j9r61vi1cvvqd613l5xk-cmake-4.5.0/share/cmake-4.5/Modules/FindPython.cmake:756 (include)
lief-riscv64-unknown-linux-gnu>   build/_deps/nanobind-src/CMakeLists.txt:145 (find_package)
lief-riscv64-unknown-linux-gnu> 
lief-riscv64-unknown-linux-gnu> -- Configuring incomplete, errors occurred! 
```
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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598691
base-commit: 09a32ca73feeb148758995f6617770490bb7b48a
