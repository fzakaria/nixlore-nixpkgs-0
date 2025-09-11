From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python.buildEnv: fix venv creation
Date: Thu, 11 Sep 2025 21:51:06 +0000
Message-ID: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Original pr: https://github.com/NixOS/nixpkgs/pull/297628
Related issue:
1. https://github.com/NixOS/nixpkgs/pull/301449
2. https://github.com/NixOS/nixpkgs/pull/302315
3. https://github.com/NixOS/nixpkgs/issues/301498

https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1675587785
> The main reason this original PR got reverted, was the assumption that you can undo every wrapper by deleting those lines which sometimes deleted legit python code like for pretalx.

In this pr, we wrap only the python executable with `--inherit-argv0 --resolve-argv0`. We do dont modify other executable in python-env so there will be no hacky wrapping/unwrapping things of thouse python script. To make the wrapped python script aware of the symlink joined python-environment, we first pass argv[0] to wrapped python script via env variable NIX_PYTHONSCRIPT (for some reason Python doesn't support exec -a) then we derive python-env's sitePackages location from argv[0] and then add it to sys.path.

## Things done
1. change the way we build python-env, only wrap python executable with `--inherit-argv0 --resolve-argv0`, do not modifiy other executable under bin.
2. fix pypy installPhase to be consistent with pypy*_prebuilt / compatiable when creating python-env with --inherit-argv0 .
3. those wrapped python scripts do work with the original python interpreter and necessary python deps in sys.path. However, the script might behave different with optional dependencies in sys.path. (For e.g. pip list will check available python module in sys.path). The python-env's sitePackages can be added to sys.path utilizing argv[0].

cc @MagicRB @ruro

### Packages built
[x] pypy3
[ ] xonsh

### Thing checked
```
# build nix python-env
> nix-build -I nixpkgs=$HOME/nixpkgs -E '{pkgs ? import <nixpkgs> {}}: pkgs.python3.withPackages (ps: [ps.pip ps.pytest])
/nix/store/m1fpamwdhw70izn9pfn7df460y5m56f5-python3-3.13.6-env

# check sys.{prefix,base_prefix}
> result/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/home/qbisi/nixpkgs/result
/home/qbisi/nixpkgs/result

# check python script pip do work with python-env
> result/bin/pip list
Package   Version
--------- -------
iniconfig 2.1.0
packaging 25.0
pip       25.0.1
pluggy    1.6.0
Pygments  2.19.2
pytest    8.4.1

# build python-venv from existing nix python-env
> result/bin/python3 -m venv --system-site-packages result-venv

# check sys.{prefix,base_prefix}
> result-venv/bin/python -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
/home/qbisi/nixpkgs/result
/home/qbisi/nixpkgs/result-venv

# check existing python packages via pip list
> result-venv/bin/pip list
result-venv/bin/pip list                                                            
Package   Version
--------- -------
iniconfig 2.1.0
packaging 25.0
pip       25.2
pluggy    1.6.0
Pygments  2.19.2
pytest    8.4.1

# install python packages from pypi
> source result-venv/bin/activate
> pip install numpy
> pip list 
Package   Version
--------- -------
iniconfig 2.1.0
numpy     2.3.3
packaging 25.0
pip       25.2
pluggy    1.6.0
Pygments  2.19.2
pytest    8.4.1
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/442206
base-commit: cda98a359c8ff5af6d425363e6c69ee9fedde899
