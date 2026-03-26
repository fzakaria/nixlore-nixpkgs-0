From: "joe-saronic" <joe-saronic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] suitesparse: 5.13.0 -> 7.10.0
Date: Thu, 26 Mar 2026 23:35:57 +0000
Message-ID: <503891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503891
X-GitHub-Login: joe-saronic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating `suitesparse` to v7.10.0. The new version uses `cmake`, so much of the build has changed. Most importantly, the `doc` folder has to be aggregated "manually".

A bunch of stuff is broken on `master` that appears in `nixpkgs-review` (crossed out items are merged since the PR was opened):
- [x] `cloudcompare`: similar problem to `otb`, fixed in https://github.com/NixOS/nixpkgs/pull/555707
- [x] `otb`: fixed in https://github.com/NixOS/nixpkgs/pull/557530.
- [x] `python-control`: `matplotlib` and `numpy` interfaces changed, patched in https://github.com/NixOS/nixpkgs/pull/558603.
- [x] `python-pyprecice`: some version mismatch shenanigans. Fix in https://github.com/NixOS/nixpkgs/pull/558673
- [x] ~~`python-qutip`: looks like something changed in `numpy` or `scipy` maybe? Fixed in https://github.com/NixOS/nixpkgs/pull/558267~~
- [x] `python-pyradiomics`: same version shenanigans as `python-pyprecise`, fixed in https://github.com/NixOS/nixpkgs/pull/558677
- [x] `python-scikits-odes`: same version shenanigans as `python-pyprecise`, fixed in https://github.com/NixOS/nixpkgs/pull/558680
- [x] `python-scikit-survival`: `pytest` shenanigans, updated in https://github.com/NixOS/nixpkgs/pull/558637
- [x] ~~`therion`: `gdal` upgrade fallout, fixed in https://github.com/NixOS/nixpkgs/pull/557609~~
- [x] `vpv`: `gdal` upgrade, updated upstream absorbed in https://github.com/NixOS/nixpkgs/pull/558489
- [ ] `vtk_9_6`: `cmake` target error
- [x] ~~`xfitter`: due to `root` hash mismatch, updated in https://github.com/NixOS/nixpkgs/pull/558633~~

Every package that was broken by this update has been fixed in this PR.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/503891
base-commit: 8638dfa493add47c03bd534ea6f0b4432f849348
