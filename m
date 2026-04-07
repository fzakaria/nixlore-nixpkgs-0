From: "lordkekz" <lordkekz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] eli: 4.8.1 -> 4.9.4 and fix graphical tools
Date: Tue, 07 Apr 2026 19:30:22 +0000
Message-ID: <507698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507698
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Eli is a compiler construction framework which can be used to generate compilers from declarative specifications. Its current version in nixpkgs is 4.8.1, released in 2013 according to the [project's source forge page](https://sourceforge.net/projects/eli-project/files/Eli/). The current latest Eli version is 4.9.4 (released may of 2025). This newer version also no longer requires the patch added by #475959 to build. Thus, this PR updates Eli to the latest version.

Both on the old version and the latest version, not all tools that are part of the Eli project actually work in the package. I am also trying to fix those issues to that Eli becomes fully usable in nixpkgs; there are TODOs under "Tested basic functionality" below.

Finally, I would like to step up as a maintainer of the package.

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
  - [x] GORTO starts (`:gorto` target)
  - [x] A tiny compiler can be built (`:exe` target)
  - [ ] Noosa (`:mon` target) fails because packages in ODIN cache are readonly (linked to Nix store)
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
GitHub: https://github.com/NixOS/nixpkgs/pull/507698
base-commit: dea6e3cfa7147a2ac9f0e4c50764006553851661
