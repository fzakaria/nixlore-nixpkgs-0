From: "ewoodbury" <ewoodbury@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Fri, 06 Nov 2026 08:38:12 +0000
Message-ID: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926
X-GitHub-Login: ewoodbury
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #583925.

`extraPackages` only adds `<sycl/sycl.hpp>` through the stdenv setup hook. `nix shell nixpkgs#intel-llvm` leaves `NIX_CFLAGS_COMPILE` empty, so `clang++ -fsycl` cannot see the header. oneDNN's `dnnl_sycl.hpp` reports that as `#error "Unsupported compiler"`. `-isystem` on the dev output then fails in `sycl/detail/cl.h` on `<CL/cl.h>`.

Both `-isystem` flags now go on the wrapper `cc-cflags`, next to `-resource-dir`. `intel-llvm.tests.sycl-compile-spir64-without-setup-cflags` clears `NIX_CFLAGS_COMPILE` and `NIX_CFLAGS_COMPILE_BEFORE` and builds the same program as the existing spir64 test.

Built that test on x86_64-linux. The new wrapper also compiles `#include <sycl/sycl.hpp>` with those two variables empty, outside stdenv. LLVM itself is not rebuilt.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583926
base-commit: c2a25b1b1a69ed1a23f20a49e3bf77b57720bb2a
