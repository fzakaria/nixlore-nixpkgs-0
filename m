From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gollvm: init at unstable-2025-04-07
Date: Mon, 20 Apr 2026 04:06:39 +0000
Message-ID: <511636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511636
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `gollvm`, an LLVM-based Go compiler, as a new package in `pkgs/by-name/go/gollvm`.

This packages gollvm as an LLVM external project, following the general approach used by `cling`: build against nixpkgs' LLVM 20 monorepo while overlaying the pinned `gollvm`, `gofrontend`, `libbacktrace`, and `libffi` sources into the expected upstream layout.

The package carries a small patch series to make the build and tests work in a Nix environment:

- use preinstalled GMP/MPFR/MPC instead of `ExternalProject` downloads
- discover shell and awk via `PATH`
- allow configuring the default dynamic linker
- relax target triple matching for nixpkgs-style triples
- pass `CMAKE_C_FLAGS` to `mkgensysinfo`
- fix gotools helper flag quoting
- force GOPATH mode in gotools tests
- stage vendored `x/tools` for `cmd/go` tests
- accept `lld` wording in one `cmd/go` script test
- export `CPATH` so copied local headers are visible to cgo tests under `gcc-wrapper`

The package enables upstream unit tests and the relevant gotools checks on native builds. On `x86_64-linux`, the following were verified:

- upstream unit tests: `GoBackendCoreTests`, `DriverTests`, `DriverUtilsTests`, `GoDumpSpecTests`
- gotools checks: `check_go_tool`, `check_vet_tool`, `check_cgo_tool`, `check_carchive_tool`
- smoke tests from the installed package:
  - `go version`
  - `go run` on a hello-world program
  - `llvm-goc -S -emit-llvm`
  - a simple complex-number Go program

Homepage: https://go.googlesource.com/gollvm

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511636
base-commit: 81544468de0d1886f28694ecb2e03bc27b37ecb4
