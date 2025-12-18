From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/29] vmTools: add in 9 RHEL-adjacent distros, upgrade Debian/Ubuntu
Date: Thu, 18 Dec 2025 06:22:45 +0000
Message-ID: <471901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471901
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR focuses on modernizing the `vmTools` infrastructure, improving reproducibility, and dramatically expanding the range of Linux distributions available for cross-compilation and virtualization testing.

## Core Infrastructure Changes

*   **Refactoring to use `callPackage`:** The core `vmTools` derivation was refactored to use `callPackage`. Now users can actually override specific packages used within the utility.
*   **Fixing Rotted Tests:** Old, non-functional tests referencing outdated distributions (Fedora 27, Ubuntu 18.04) were removed, and the remaining tests were updated to use the new `callPackage` structure. They're wired up in `tests.vmTools`.
*   **QEMU Utility Cleanup:** Internal QEMU utilities (`qemu-common`) were streamlined to accept `stdenv` directly, improving modularity, and these utilities are no longer exported by `vmTools`. (I could drop this commit -- it's sort of going sideways a bit.)
*   **FHS Compliance for Images:** Logic for creating disk images was updated to correctly handle modern merged directory structures (e.g., in Fedora 43), where `/bin`, `/sbin`, `/lib`, etc., are symlinked under `/usr`.
*   **Improved RPM Closure Handling:** The tool used to calculate required RPM packages (`rpm-closure.pl`) was updated to support modern compression formats like `.zst` (used by current Fedora releases) and now uses `URI::Escape` to correctly handle special characters in package URLs, ensuring functionality with distributions like Amazon Linux.

## Debian and Ubuntu Updates

The definitions for Debian and Ubuntu images were significantly updated to ensure stability and comprehensive package selection:

*   **Updated Debian Snapshots:** Debian 11 (Bullseye), Debian 12 (Bookworm), and Debian 13 (Trixie) snapshots were updated to the latest available timestamps (December 2025).
*   **Added Debian Backports:** The package lists for Debian 12 (Bookworm) and Debian 13 (Trixie) now include the `backports` repository, providing access to newer packages.
*   **Reproducible Ubuntu Sources:** Ubuntu 22.04 (Jammy) and 24.04 (Noble) images were switched from relying on potentially flaky `mirror://ubuntu` redirects to using fixed snapshot URLs from `https://snapshot.ubuntu.com`.
*   **Comprehensive Ubuntu Pockets:** Ubuntu images now include `updates` and `security` package pockets alongside the main packages, ensuring that images are built with essential maintenance and security fixes.

## Expanded RHEL-Family Distribution Support

Support for generating VM images for RHEL-family distributions was greatly expanded, focusing on modern, supported releases. This enables broader cross-platform compilation and testing.

A new internal `baseRHELFamilyPackages` list was introduced to centralize common build dependencies, reducing duplication across distro definitions.

New distributions added include:

| Distribution | Version(s) | Architecture | Notes |
| :--- | :--- | :--- | :--- |
| **Fedora** | 42, 43 | x86\_64 | Includes the latest releases. |
| **Rocky Linux** | 9, 10 | x86\_64 | Popular RHEL clone. |
| **Alma Linux** | 9, 10 | x86\_64 | Alternative RHEL clone. |
| **Oracle Linux** | 9 | x86\_64 | Official Oracle release. |
| **Amazon Linux** | 2023 | x86\_64 | Current version of Amazon's cloud distribution. |

Finally, **all** newly added distribution images are included in the `tests.vmTools` attrset.

I originally included CentOS Stream, but they only have an ephemeral store, so they rot extremely quickly.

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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/471901
base-commit: 3f48f16166d4725b49a07c51d981e7d52520c918
