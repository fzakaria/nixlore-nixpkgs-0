From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3: add isFreeThreaded to the interpreter's passthru
Date: Fri, 06 Nov 2026 12:05:46 +0000
Message-ID: <583986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583986
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A package that builds differently on free-threaded Python has no attribute to ask. The interpreter knows its own `enableGIL`, but does not expose it. A package must parse `libPrefix` or `executable` for the `t` ABI flag instead.

This adds `isFreeThreaded` to the passthru of every interpreter: `!enableGIL` for CPython, and `false` for every other interpreter (the default in `passthrufun.nix`). Like `isPyPy` and `isPy3`, the package set also passes it to packages as an argument (`python-packages-base.nix`). The manual's list of interpreter attributes documents it.

Checked:

- Evaluated on x86_64-linux only; nothing needs building. `python3`, `python313`, `python314FreeThreading` and `pypy3` keep the same `drvPath`: passthru is not part of the derivation, so nothing rebuilds.
- `isFreeThreaded` is `true` for `python313FreeThreading`, `python314FreeThreading`, `python314FreeThreading.pkgs.python` and `python314FreeThreading.pythonOnBuildForHost`; `false` for `python3`, `python313`, `python3Minimal`, `pypy3` and `pypy27`.

Example: nanobind needs a CMake flag on free-threaded Python that a GIL build must not get. A separate PR will use this attribute for it.

`nixpkgs-review rev` on x86_64-linux: 1 package built, `nixpkgs-manual` (the doc change). No package rebuilds.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Written with Claude Code (Claude Opus 5.5): the patch and this description. The commits carry `Assisted-by:` trailers.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583986
base-commit: edcdc920da4ffab5cb32456566d7aea655f6c3e4
