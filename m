From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] various: unbreak packages on darwin (8/8)
Date: Wed, 02 Dec 2026 07:37:25 +0000
Message-ID: <596464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596464
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking #580596

Unbreak on `aarch64-darwin`:
- `docuseal`
- `fastnlo-toolkit` (regenerate SWIG bindings and add `-Wl,-undefined,dynamic_lookup` for Darwin Python extension builds)
- `kokkos`
- `libaosd` (add `fixDarwinDylibNames` and fix bare `libaosd*.dylib` install names in `postFixup`)
- `minc_tools`
- `monosat` (keep `broken = stdenv.hostPlatform.isDarwin` on `python3Packages.monosat` where `tests/test_graph.py` crashes with `SIGTRAP`)
- `stormlib` (set `PROPERTIES FRAMEWORK false` so standard `lib/` and `include/` are installed)
- `l8w8jwt` (also unbreak on `aarch64-linux`; unit tests pass on both `aarch64-darwin` and `aarch64-linux`)
- `packr` (unbreak both `packr1` and `packr2`)

Local verification (`aarch64-darwin`):
- Built all 9 packages + downstream `smpq` + `python313Packages.fastnlo-toolkit` / `python314Packages.fastnlo-toolkit` with `--option sandbox relaxed` and passed `nixpkgs-review --option sandbox relaxed`
- Smoke-tested built binaries, libraries, and Python bindings (`rails --version`, `fnlo-tk-config --version`, `python3 -c 'import fastnlo'`, `aosd_cat --help`, `mincinfo -version`, `monosat --help`, `smpq --version`, `packr version` / `packr2 version`, `l8w8jwt` `./run_tests`, and `otool -L`)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596464
base-commit: 31d097a438b1b1fb09c6264ee84f353500979afd
