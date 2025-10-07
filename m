From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.mpi4py: follow upstream checkPhase
Date: Tue, 07 Oct 2025 09:36:02 +0000
Message-ID: <449436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449436
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# The issue
mpi4py build with mpich has been broken

# The cause
some tests hang when doing check with mpich e.g. test/test_envrion.py
one can reproduce the hang via
```
pytest test/test_envrion.py
```
the test will complain missing the mpiexec procedure name and hangs

# The solution
prefixing pytest with mpiexec
```
mpiexec -n 1 pytest test/test_envrion.py
```
moreover, we follow upstream's checkPhase in https://github.com/mpi4py/mpi4py/blob/4.1.0/.github/workflows/ci-test.yml#L92-L95.
```
runHook preCheck

echo 'Testing mpi4py (np=1)'
mpiexec -n 1 python test/main.py -v
echo 'Testing mpi4py (np=2)'
mpiexec -n 2 python test/main.py -v -f -e spawn

runHook postCheck
```
This is also exactly how archlinux do they check https://gitlab.archlinux.org/archlinux/packaging/packages/python-mpi4py/-/blob/main/PKGBUILD?ref_type=heads#L46.

# pros and cons
## pros:
1. now mpi4py build with mpich
2. allow doing check with nproc >1
3. make it easier maintaining the checkPhase in python3Packages.mpi4py

## cons
1. unless we really need to disable some tests specifically on nixos, we need follow the pytestCheckHook framework, but
before that we should allow prefixing exec command in pytestCheckHook.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/449436
base-commit: 8c697654961d46aa0b8aa161ee09395f6b5561a5
