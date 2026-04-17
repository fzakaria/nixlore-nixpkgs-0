From: "taylorhoward92" <taylorhoward92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sdformat: rename to sdformatlinux
Date: Fri, 17 Apr 2026 11:43:43 +0000
Message-ID: <510862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510862
X-GitHub-Login: taylorhoward92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rename the `profi200/sdFormatLinux` CLI tool (added 5 days ago in #509234 as `sdformat`) to `sdformatlinux`, freeing the `sdformat` attribute for the `gazebosim/sdformat` library — the SDF parser at the core of Gazebo / ROS.

## Why

The name `sdformat` has long-established prior art in the robotics/simulation ecosystem (`gazebosim/sdformat` has existed since ~2012 as *the* SDF parser, used by ROS and Gazebo). The upstream profi200 repo is named `sdFormatLinux`, so `sdformatlinux` is also a more faithful reflection of its actual name.

I have a draft PR (#505237, open ~2.5 weeks) which inits the full Gazebo ecosystem (`gz-sim`, `gz-common`, `gz-math`, etc.) and depends on packaging `gazebosim/sdformat` as `sdformat`. Currently that draft conflicts with the package added by #509234. Resolving this cleanly is what motivated the rename.

## Notes

- **Binary name:** I kept `TARGET=${finalAttrs.pname}` / `mainProgram = finalAttrs.pname`, so the installed binary is renamed from `sdformat` to `sdformatlinux` alongside the attribute. **Alternative:** hold `TARGET="sdformat"` / `mainProgram = "sdformat"` to preserve the upstream binary name (Thiago originally set `TARGET=sdformat` explicitly, since the repo default is `sdFormatLinux`). Happy to switch if reviewers prefer.
- **No alias added.** Normally we'd add a `sdformat = sdformatlinux;` alias in `pkgs/top-level/aliases.nix`, but that would collide with the `gazebosim/sdformat` package this rename is meant to unblock. Given the package is only 5 days old and hasn't reached a stable release, I think skipping the alias is defensible — but open to other views.
- No other packages in nixpkgs depend on `sdformat`, confirmed by `git grep`.

cc @thiagokokada (original packager) — apologies for the churn on a fresh package!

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510862
base-commit: 10b307a37e34addcdb288835b2ba4e70a84d77e4
