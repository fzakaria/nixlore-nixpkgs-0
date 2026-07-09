From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gdal: fix cross-compilation
Date: Thu, 09 Jul 2026 06:11:18 +0000
Message-ID: <539834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539834
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes gdal cross-compilation

tested with
```
nix build -L .#pkgsCross.riscv64.gdal
```
fixes error
```
gdal-riscv64-unknown-linux-gnu> -- Detecting CXX compile features
gdal-riscv64-unknown-linux-gnu> -- Detecting CXX compile features - done
gdal-riscv64-unknown-linux-gnu> -- Performing Test SSE2NEON_COMPILES
gdal-riscv64-unknown-linux-gnu> -- Performing Test SSE2NEON_COMPILES - Failed
gdal-riscv64-unknown-linux-gnu> -- Performing Test HAVE_STD_FLOAT16_T
gdal-riscv64-unknown-linux-gnu> -- Performing Test HAVE_STD_FLOAT16_T - Failed
gdal-riscv64-unknown-linux-gnu> -- Found SWIG: /nix/store/wz68mkc0rbzswn5y70xmzwayx3zd7dif-swig-4.4.1/bin/swig (found version "4.4.1")
gdal-riscv64-unknown-linux-gnu> CMake Error at /nix/store/rfad6gqp02yfhjkh7m080jzcrq104jq8-cmake-4.1.2/share/cmake-4.1/Modules/FindPython/Support.cmake:46 (message):
gdal-riscv64-unknown-linux-gnu>   Python: When cross-compiling, Interpreter and/or Compiler components cannot
gdal-riscv64-unknown-linux-gnu>   be searched when CMAKE_CROSSCOMPILING_EMULATOR variable is not specified
gdal-riscv64-unknown-linux-gnu>   (see policy CMP0190).
gdal-riscv64-unknown-linux-gnu> Call Stack (most recent call first):
gdal-riscv64-unknown-linux-gnu>   /nix/store/rfad6gqp02yfhjkh7m080jzcrq104jq8-cmake-4.1.2/share/cmake-4.1/Modules/FindPython/Support.cmake:1505 (_python_display_failure)
gdal-riscv64-unknown-linux-gnu>   /nix/store/rfad6gqp02yfhjkh7m080jzcrq104jq8-cmake-4.1.2/share/cmake-4.1/Modules/FindPython.cmake:685 (include)
gdal-riscv64-unknown-linux-gnu>   CMakeLists.txt:229 (find_package)
gdal-riscv64-unknown-linux-gnu> 
gdal-riscv64-unknown-linux-gnu> -- Configuring incomplete, errors occurred!
```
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
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/539834
base-commit: 30ae08fc158f3e1ca59c59aa9ff609f77f145cc0
