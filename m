From: "Gordon01" <Gordon01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lazarus: add darwin support
Date: Thu, 22 Oct 2026 08:19:54 +0000
Message-ID: <577231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577231
X-GitHub-Login: Gordon01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add native Cocoa support for Lazarus on `aarch64-darwin`, enabling it to build GUI macOS applications such as Double Commander.

- Keep GTK/X11 dependencies and GDB Linux-only.
- Replace host-specific SDK paths and remove Xcode/Command Line Tools binary search paths from FPC's generated configuration on macOS.

The existing Linux UI SDK selection is retained, and package versions remain unchanged.

Now that the compiler is working, the following packages were attempted and failed to build. They surfaced in `nixpkgs-review`, so I decided to fix them as well: `tomboy-ng, ultrastardx, and lazarus-{qt5,qt6}`.

> 11 packages built:
> dolbybcsoftwaredecode fpc lazarus libsForQt5.libqtpas lazarus-qt5 xidel kdePackages.libqtpas lazarus-qt6 tomboy-ng ultrastardx diffoscope

## Things done

This change and PR description were developed with AI assistance using Copilot in VS Code.

I've built Double Command successfully.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

This is a remake of https://github.com/NixOS/nixpkgs/pull/577194

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577231
base-commit: 4d9a381543f4c807c5537eff3c3bab5eddebdca1
