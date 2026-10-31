From: "alexreinking" <alexreinking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] halide: 21.0.0 -> 22.1.0
Date: Sat, 31 Oct 2026 16:25:23 +0000
Message-ID: <581465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581465
X-GitHub-Login: alexreinking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/halide/Halide/releases/tag/v22.1.0

- Drop the backported patches; both are in 22.x.
- The Python bindings now use nanobind instead of pybind11.
- Drop both `postPatch` workarounds. The clang resource-root include is no longer needed (the build and its tests pass without it), and Halide now only requires LLD (and shared LLVM) when the in-process WebAssembly JIT is enabled.
- `Halide_USE_FETCHCONTENT` no longer exists.

Halide 22 has breaking changes for downstream users (Python 3.12+ is required, and the CMake packages were reorganized); see the [22.0.0 release notes](https://github.com/halide/Halide/releases/tag/v22.0.0).

Testing: on x86_64-linux, `halide` (854 tests) and `python3Packages.halide` (923 tests) build from the v22.1.0 release tarball and pass with `doCheck`.

This change was prepared with Claude Code (Claude Opus 5.5) and reviewed by me; the commit carries an `Assisted-by:` trailer.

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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/581465
base-commit: 68e468b2b7c92b4de19de022c1bba381ba5b6ab0
