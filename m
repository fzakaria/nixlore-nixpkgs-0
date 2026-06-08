From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] libvirt: Prevent future update script mistakes
Date: Mon, 08 Jun 2026 17:46:47 +0000
Message-ID: <529606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529606
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `libvirt` package has an update script that updates the `libvirt` package, the `python3Packages.libvirt` package and the `perlPackages.SysVirt` package. In general, those three packages should be updated by running the `libvirt` package’s update script. Unfortunately, the `python3Packages.libvirt` package has its own update script that only updates the `python3Packages.libvirt` package. This pull request gets rid of the `python3Packages.libvirt` package’s update script in order to prevent confusion.

Additionally, [@r-ryantm recently opened a pull request which updates the `python3Packages.libvirt` package, but doesn’t do anything to the `libvirt` package or the `perPackages.SysVirt` package](https://github.com/NixOS/nixpkgs/pull/517865). [The fact that @r-ryantm had opened that pull request was preventing @r-ryantm from opening an additional pull request that would update the `libvirt` package and the `perPackages.SysVirt` package.](https://web.archive.org/web/20260608153716/https://nixpkgs-update-logs.nix-community.org/libvirt/2026-06-03.log) This pull request prevents @r-ryantm from attempting to update the `python3Packages.libvirt` package directly. This pull request makes it so that @r-ryantm will instead only update those three packages by running the `libvirt` package’s update script.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `3aed8f71817f7a1818f528b3d63efe129ed21f71`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- fdroidserver
- nixpkgs-manual
- python313Packages.libvirt
- python314Packages.libvirt
- virt-manager
- virtnbdbackup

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529606
base-commit: ecf61ae59633af63abd1e161aa3c26c732f65677
