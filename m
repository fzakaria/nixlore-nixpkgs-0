From: "samirbgno" <samirbgno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lito: init at 0.8.8
Date: Mon, 09 Nov 2026 16:10:43 +0000
Message-ID: <585553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585553
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [lito](https://litocpp.org/), a module-first c++ build tool and package manager that drives clang, lld and the llvm tools. it's the build system upstream qcm has used since 1.3.x. this is a standalone package, it's related to #464719 but doesn't fully address it, it's a prerequisite for ever updating `qcm` past 1.1.2.
I used upstream's `flake.nix` as a starting point. lito is bootstrapped with cmake and ninja since modules only work with the ninja generator, and its four deps (`rstd`, `luato`, `licrypto`, `zstd`) plus lua 5.5.1 are passed through `FETCHCONTENT_SOURCE_DIR_*` so nothing gets downloaded during the build. the four deps are read from a copy of upstream's `deps.json` kept next to `package.nix`, so it needs to be refreshed by hand on each bump. it needs llvm 22+, hence `llvmPackages_22`.

Some flags look weird but they're needed:
- `CMAKE_{C,CXX}_COMPILER_{AR,RANLIB}`: cmake can't find them through the cc-wrapper and lto needs them
- `CMAKE_CXX_STANDARD_INCLUDE_DIRECTORIES`: `clang-scan-deps` ignores the wrapper's flags and can't find the libc++/glibc headers
- `-D_FORTIFY_SOURCE=0`: otherwise rstd fails with `using declaration referring to 'openat' with internal linkage cannot be exported`

The binary is wrapped so `clang`, `lld` and `llvm` are in `PATH`, lito looks them up from there at runtime.
Linux only for now since that's all i could test. not tried: darwin, aarch64 and projects with registry deps (pkgs.litocpp.org) since those need network access.

## Things done
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/585553
base-commit: 6bef4ba34e3e518e1925e11b5f05683e49300279
