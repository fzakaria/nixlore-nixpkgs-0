From: "Noir01" <Noir01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_opencilk: init at 19.1.7 (OpenCilk v3.0)
Date: Thu, 26 Feb 2026 02:50:28 +0000
Message-ID: <494221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494221
X-GitHub-Login: Noir01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [OpenCilk](https://opencilk.org/) as an LLVM variant package set (`llvmPackages_opencilk`).

OpenCilk is a fork of LLVM 19.1.7 that extends C/C++ with task-parallel Cilk primitives (`cilk_spawn`, `cilk_sync`, `cilk_for`) via the `-fopencilk` compiler flag. It includes the Cheetah runtime library and productivity tools (cilksan race detector, cilkscale scalability analyzer).

New packages:
- `llvmPackages_opencilk.cheetah` — OpenCilk runtime library
- `llvmPackages_opencilk.cilktools` — productivity tools (cilksan, cilkscale)
The monorepo source is assembled from three GitHub repos (`opencilk-project`, `cheetah`, `productivity-tools`).
 Changes to shared LLVM packaging are minimal: guarding `monorepoSrc` passthru behind `? passthru` checks, and conditionally copying LICENSE files referenced by OpenCilk's CMakeLists.txt.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test")

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494221
base-commit: 0205d333f2fb92bd0ccea3ec52131545524f007b
