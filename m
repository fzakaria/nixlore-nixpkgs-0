From: "edoars" <edoars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] sage: fix build with cython 3.3
Date: Mon, 19 Oct 2026 11:36:34 +0000
Message-ID: <575965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575965
X-GitHub-Login: edoars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sage 10.9 fails to build with Cython 3.3.0, which is now the default `cython`. This backports the upstream fix (https://github.com/sagemath/sage/pull/42742, landed in 10.10.rc0).

Also drops two workarounds that are no longer needed:
- the IPython 9.15 `--debug` doctest workaround: IPython 9.16 fixed the banner shown when `SOURCE_DATE_EPOCH` is set (https://github.com/ipython/ipython/pull/15314), and the old workaround now makes the doctest fail.
- the Cython relpaths workaround as https://github.com/cython/cython/pull/6755 is part of Cython 3.3.0.

Depends on #575291 (pplpy fails to build on Python 3.14).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575965
base-commit: 8d352d19a55d11d42078b79a3d6dc329d912181a
