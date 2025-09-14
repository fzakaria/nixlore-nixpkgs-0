From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] tbb: tbb_2020 -> tbb_2022; tbb_2020: drop; onetbb: rename from `tbb_2022`
Date: Sun, 14 Sep 2025 19:06:04 +0000
Message-ID: <442977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442977
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version is maintained, works with LLVM 21, and does not seem to result in any regressions to immediate reverse dependencies on `aarch64-linux` any more other than packages already fixed or dropped.

I successfully built:

* `bowtie2`
* `brickstore`
* `cloudcompare`
* `curv`
* `easyeffects`
* `elmerfem`
* `embree`
* `envision`
* `f3d`
* `ikos`
* `ispc`
* `meshlab`
* `meshlab-unstable`
* `mirtk`
* `opencv4`
* `openimagedenoise`
* `openpgl`
* `openturns`
* `openvdb`
* `pagmo2`
* `potreeconverter`
* `python313Packages.cgal`
* `python313Packages.gudhi`
* `python313Packages.openusd`
* `python313Packages.pymeshlab`
* `sysdig`
* `tracy`
* `viskores`
* `vcmi`
* `vtk`

cc @pbsds @Hodapp87 for `python313Packages.embreex` and `embree2` drops. There is a [WIP pull request](https://github.com/trimesh/embreex/pull/1) to update the former to Embree 4, but it seems stalled.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442977
base-commit: 6ec57b45c7bf70753a551b32ead224867e80c482
