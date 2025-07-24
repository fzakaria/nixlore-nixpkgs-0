From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Thu, 24 Jul 2025 02:19:36 +0000
Message-ID: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/412640
Fixes https://github.com/NixOS/nixpkgs/issues/418825
Fixes https://github.com/NixOS/nixpkgs/issues/434280

## TODO

- [x] Fix torch segfault in pythonImportsCheckPhase
- ~~Test gfx11-generic handles strix halo if anyone is available to test with one of the new ryzen AI max boxes~~
- ~~Test gfx9-generic handles early vega~~
- [x] Fix aqlprofile load error in rocprofiler (ok to leave to followup if difficult, it's even more broken in 6.3.3)
- [x] Turn aotriton preinstalled triton patch into an upstream PR - https://github.com/ROCm/aotriton/pull/116
  - This was separated into #439056 as there was no need to apply the aotriton bump at the same time as the ROCm version bump
- [x] Turn rccl HW ID and -generic build fix into an upstream issue - https://github.com/ROCm/rccl/issues/1862
- [x] Retest after rebasing on top of recent aotriton, rocm-core and rocminfo changes and applying 6.4.3 bump

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/427944
base-commit: 4e30eb214aa6256708fad6eb533f921bbc46dab0
