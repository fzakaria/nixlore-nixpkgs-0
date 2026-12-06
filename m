From: "sergioia-dev" <sergioia-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.11] python3Packages.pykcs11: 1.5.18 -> 1.5.21
Date: Sun, 06 Dec 2026 04:16:47 +0000
Message-ID: <598195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598195
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #594513 to `release-26.11`.

`python3Packages.pykcs11` 1.5.18 fails to build on this branch with the
Python 3.14 toolchain:

```
src/pykcs11_wrap.cpp:18264:17: error: 'PyInt_FromLong' was not declared in this scope; did you mean 'PyLong_FromLong'?
```

`PyInt_FromLong` was removed in Python 3.13, but pykcs11's SWIG typemap still
emitted it. Upstream fixed this in 1.5.19 ("Add support of swig 4.5.0"), so the
version bump is the fix. The breakage affects every consumer on this release
branch, e.g. `gnome-secrets`:

```
nix-build -A gnome-secrets
error: Cannot build '/nix/store/3avz0lbh6cab090yfcymdazr0d2xdicf-python3.14-pykcs11-1.5.18.drv'
```

The cherry-pick applies cleanly: the file differs between `master` and
`release-26.11` only in `version` and `hash`.

Changelog: https://github.com/LudovicRousseau/PyKCS11/blob/master/Changes.txt
(1.5.19–1.5.21: SWIG 4.5 support, Windows `C_Initialize()` crash fix,
`getMechanismList()` fixes, wheels for Python 3.15)

Verified on this branch after the cherry-pick:

```
nix-build -A python3Packages.pykcs11              # ...-python3.14-pykcs11-1.5.21
nix-build -A python3Packages.pykcs11.tests.pytest # pytest suite passes
nix-build -A gnome-secrets                        # ...-gnome-secrets-14.0, checkPhase passes
```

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
Assisted-by: pi (deepseek-flash) — the backport commit and this description were
prepared with an LLM and reviewed by me; all three builds above were run locally
on this branch.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598195
base-commit: 7863b62f5b37bbcc79d2cd768e6e6083bfcd6756
