From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python: fix venv creation
Date: Sat, 13 Sep 2025 03:39:58 +0000
Message-ID: <442540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442540
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pr should fix the problem of not having sitePackages provided by nix python-env when building virtual python environment from it. See https://discourse.nixos.org/t/how-to-build-python-virtualenv-with-packages-provided-by-python3-withpackages/24766.

It is a continuation of https://github.com/NixOS/nixpkgs/pull/297628 by @cwp. The original pr got reverted for the wrapping/unwrapping behavior.
> https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1675587785
> The main reason this original PR got reverted, was the assumption that you can undo every wrapper by deleting those lines which sometimes deleted legit python code like for pretalx.

And it also cause a regression building pypy3.

## Related issue
1. https://github.com/NixOS/nixpkgs/pull/301449
2. https://github.com/NixOS/nixpkgs/pull/302315
3. https://github.com/NixOS/nixpkgs/issues/301498

## Diff compared to https://github.com/NixOS/nixpkgs/pull/297628

1. We still keep sitecustome.py for wrapping possible binary executable linked to python libraries (e.g. netgen in pyton3Packages.netgen-mesher). Avoid hacky wrapping/unwrapping python scripts.
2. We apply "--inherit-argv0 ~~--resolve-argv0~~" only when wrapping python executable. The wrapping option "--inherit-argv0 ~~--resolve-argv0~~" might be danguouse and cause different behavior, e.g. the unfixed {pypy2,pypy3}.withPackages  won't start with inherited argv0 as the main executable under bin symlink to subdirectory and it will fail to find its library, see https://github.com/NixOS/nixpkgs/issues/301498 and https://github.com/NixOS/nixpkgs/pull/442224. # (as far as i have tested, we dont need --resolve-argv0)
3. ~~with the third commit now both python-env python-venv resolve sys.base_prefix to the real path, so we can create a python-venv indepependant of how we call the python-env's python. And make sure the python-venv's python exectuable symlinks directly to nix store~~ There was an [attempt](https://github.com/NixOS/nixpkgs/pull/448141) trying to resolve argv0's dirname to its' realpath.
    Before
    ```
    > nix-build -I nixpkgs=$HOME/nixpkgs -E '{pkgs ? import <nixpkgs> {}}: pkgs.python3.withPackages (ps: [])' -o result
    > result/bin/python3 -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
    /home/qbisi/nixpkgs/result
    /home/qbisi/nixpkgs/result
    
    > result/bin/python3 -m venv --system-site-packages result-venv 
    > result-venv/bin/python3 -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
    /home/qbisi/nixpkgs/result
    /home/qbisi/nixpkgs/result-venv
    > ls -al result-venv/bin/python3
    /home/qbisi/nixpkgs/result/bin/python3
    ```
    After
    ```
    > nix-build -I nixpkgs=$HOME/nixpkgs -E '{pkgs ? import <nixpkgs> {}}: pkgs.python3.withPackages (ps: [])' -o result
    > result/bin/python3 -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
    /nix/store/82hqqjwsg9xgm0mxmbj495hk6sfwd0iv-python3-3.13.7-env
    /nix/store/82hqqjwsg9xgm0mxmbj495hk6sfwd0iv-python3-3.13.7-env
    
    > result/bin/python3 -m venv --system-site-packages result-venv 
    > result-venv/bin/python3 -c 'import sys; print(sys.base_prefix); print(sys.prefix)'
    /nix/store/82hqqjwsg9xgm0mxmbj495hk6sfwd0iv-python3-3.13.7-env
    /home/qbisi/nixpkgs/result-venv
    > ls -al result-venv/bin/python3
    /nix/store/82hqqjwsg9xgm0mxmbj495hk6sfwd0iv-python3-3.13.7-env/bin/python3
    ```
## Packages build and tested (on x86_64-linux and aarch64-darwin)
 - [x] pypy2/3 (withPackages)
 - [x] python3 (withPackages)
 - [x] xonsh (with extraPackages pip)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/442540
base-commit: 1498cb87025fc71476542e11b932feae46c39f7a
