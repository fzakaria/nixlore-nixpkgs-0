From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] python3: support WASI
Date: Mon, 26 Oct 2026 08:09:41 +0000
Message-ID: <579118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579118
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Support cross-compilation of CPython and Python packages to WASI. CPython 3.13 and later support WASI as a tier 2 platform in PEP 11.

The first commit is from https://github.com/NixOS/nixpkgs/pull/578862 (`zlib`). Merge that PR first.

Changes:
- `zlib`, `xz`, `expat`: fix the builds for WASI. CPython needs these libraries.
- `bash`: mark WASI as unsupported. WASI has no processes, thus evaluation now stops with an error before the build fails.
- `python3`: support WASI for 3.13 and later. `configure` uses the upstream WASI cache values. The extensions that do not build for WASI, or that CPython does not support on WASI, are disabled: `ssl`, `sqlite3`, `readline`, `gdbm`, `bz2`, `zstd`, `tzdata`, `ctypes`, `uuid` and `curses`.
- `buildPythonPackage`: do not wrap programs on WASI. WASI has no shell, thus wrapper scripts cannot run there.
- `python3.tests.wasi`: build `tabulate` for WASI and run it with `wasmtime`.

Limit: `withPackages` makes wrapper scripts, thus it does not work on WASI. To use packages, set `PYTHONPATH` to their `site-packages` directories, as the test does.

All changes apply only to WASI. The native, `pkgsStatic` and `pkgsCross.aarch64-multiplatform` derivations of `python3`, `python3Minimal`, `zlib`, `xz`, `expat`, `bash` and some Python packages do not change.

`python313.tests.wasi`, `python314.tests.wasi` and `python315.tests.wasi` pass.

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

Assisted-by: Claude:claude-opus-5-5

https://claude.ai/code/session_015HBu8nx6hF1s4JaR6hhLHk

---
GitHub: https://github.com/NixOS/nixpkgs/pull/579118
base-commit: c433fa861a636cd071f5c1ccbdc6f9fa98268e8f
