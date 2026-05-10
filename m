From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] pypaMetadataHook: init
Date: Sun, 10 May 2026 00:21:58 +0000
Message-ID: <518530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518530
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

This introduce `pypaMetadataHook`.

Standard python packages can use `pypaBuildHook` and `pypaInstallHook`, to use pypa tooling to build and install the package.

For packages which rely on another build system (like cmake), which is less well integrated in the python ecosystem, but better integrated in nixpkgs, upstreams tend to try to bend pypa tools to proxy the real build system.

This make sense to distribute a cmake package on PyPI, because basically there are no other choices but to put everything in `lib/python3.XX/site-packages`, including what the real build system would usually expect in eg. `share/` or `include/`.

Therefore, in nixpkgs, I think it is preferable to directly use the real build system. For example, nanobind cmake exports would then be installed in the standard place, and all other cmake projects that need nanobind will just find it.

But pypa tools add some useful `${name}-${version}.dist-info/METADATA` file which can help other packages eg. to check their dependencies.

Hopefully, pypa also provide a standalone way to generate this file with the `pyproject-metadata` package. This PR thus add the simple glue for that in `pypaMetadataHook`, and allow its activation trough the `pypaMetadataOnly` option in `mk-python-derivation.nix`, without the need to artificially build and install a wheel.

While here, `python3Packages.nanobind` is rebuild with this and without scikit-build (IMO we should never have to use sckit-build inside nixpkgs), and a few packages are cleaned accordingly.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518530
base-commit: 3aa292bb1668179eac9f15a99b25ea224716faab
