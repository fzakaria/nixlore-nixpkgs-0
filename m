From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] rocmPackages.rocblas: remove reference to tensile in librocblas, split outputs
Date: Wed, 05 Nov 2025 03:44:11 +0000
Message-ID: <458711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458711
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #458707, resolves follow up requested in #454088 by @JohnRTitor.

rocblas's closure-size was bloated by around 400MB by a ref to tensile in an error message string. tensile is used at build time to build and link kernels, but is not needed at runtime.

Before/after:
```console
$ nix path-info --closure-size -h github:nixos/nixpkgs/master#rocmPackages.gfx1030.rocblas.out
/nix/store/zggwlwji0jca2cvhgl4ick7l3fwlwsfb-rocblas-gfx1030-6.4.3          1.3G
$ nix path-info --closure-size -h .#rocmPackages.gfx1030.rocblas.out
/nix/store/is2l1f3xfwfzffg2npzwsji76w641wns-rocblas-gfx1030-6.4.3        904.5M
```
Per-commit eval diffs:
```console
00207e62b289 (+0    -0    ~17  ) rocmPackages.rocblas: remove reference to tensile in librocblas
f9864971a4c6 (+0    -0    ~0   ) rocmPackages: don't set build{Tests,Benchmarks}=false in scope
5015e4b4468e (+0    -0    ~17  ) rocmPackages.rocblas: split benchmark and test outputs
9a22a291a158 (+0    -0    ~17  ) rocmPackages.rocblas: fix FHS diff path in rocblas test
```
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/458711
base-commit: c9f46eb006bca4f153d8134691a295f536022c12
