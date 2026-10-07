From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] checkinstall: 1.6.2 -> 1.8.3
Date: Wed, 07 Oct 2026 20:36:47 +0000
Message-ID: <571491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571491
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of `checkinstall` that's current in nixpkgs, 1.6.2, is from 2009. Its installwatch library no longer sees most file operations on current glibc, so `releaseTools.debBuild` produced packages that were nearly empty.

The solution is to move to Stephen Gelman's maintained fork, which Debian now packages as upstream. Most of our local patches are upstream or obsolete there. The fork fixes https://github.com/advisories/GHSA-3qwr-jvvx-5665 (Launchpad bug 1861281) in 27d034e ("Keep a symlink's mode off the file it points at"), so I dropped knownVulnerabilities.

I also corrected the license to GPL-2.0-only, which is what checkinstall.in grants.

Also:
- Backported https://github.com/NixOS/nixpkgs/commit/f253861a15a8b19077fbb2ef95fce94c0779bc8d from upstream main, so access() no longer copies the file it asks about into the package.
- Added filter-access-family.patch: installwatch logs `faccessat()` and  `euidaccess()` as of 1.8.0, but checkinstall only filtered `access()` lines out of the file list, so every program a shell looked up during `make install` ended up in the package.
- Rebased empty-dirs.patch.
- Ran the upstream test suite in installCheckPhase.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/571491
base-commit: 51de510f4633018e875ce0b57f09a94afd450cd8
