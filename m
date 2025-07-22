From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: remove packages which depend on freeimage
Date: Tue, 22 Jul 2025 20:27:13 +0000
Message-ID: <427558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427558
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

freeimage support was dropped in 608422bd4ba43, so these no longer build. Removing the most obvious dependents of the library.

`for pkg in arrayfire emulationstation emulationstation-de forge gamecube-tools perceptualdiff pgf_graphics posterazor rucksack trenchbroom; do nix-build -I nixpkgs=. -A $pkg; done`

Packages in by-name were the easiest to drop first, I will remove more in the next pass.

None of these packages have been building since early 2024:

- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.arrayfire.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.emulationstation.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.emulationstation-de.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.forge.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.gamecube-tools.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.perceptualdiff.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.pgf_graphics.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.posterazor.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.rucksack.x86_64-linux
- https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.trenchbroom.x86_64-linux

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
GitHub: https://github.com/NixOS/nixpkgs/pull/427558
base-commit: b569c6cb485e91b17ba09258743126bd32ff2637
