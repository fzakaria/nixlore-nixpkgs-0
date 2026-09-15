From: "JordanDev-Foss" <JordanDev-Foss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] printer-driver-xprinter: init at 3.13.55
Date: Tue, 15 Sep 2026 06:30:47 +0000
Message-ID: <563458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563458
X-GitHub-Login: JordanDev-Foss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **maintainers: add jordandev-foss**
- **printer-driver-xprinter: init at 3.13.55**

Adds the official Xprinter CUPS printer driver package at version 3.13.55.

The package fetches the Linux driver archive distributed by Xprinter and
installs the included CUPS PPD files together with the appropriate
architecture-specific raster filters.

Supported platforms:
- x86_64-linux
- aarch64-linux
- armv7l-linux
- mips64el-linux

Testing performed:
- x86_64-linux built successfully
- `nixpkgs-review` completed successfully on x86_64-linux
- Hardware printing tested successfully on a 4BARCODE 4B-2054N using the
  compatible Xprinter XP-D463B driver definition
- aarch64-linux cross-built successfully and the resulting ELF architecture
  was verified
- armv7l-linux cross-built successfully and the resulting ELF architecture
  was verified
- mips64el-linux cross-built successfully and the resulting ELF architecture
  was verified

Some binaries included by upstream are intentionally not exposed as supported
platforms:
- 32-bit x86: Xprinter does not ship an x86 filter in this release
- loongarch64: the supplied binary is incompatible with the ABI currently used
  by nixpkgs
- sw_64: no applicable nixpkgs target is available

The upstream package contains prebuilt proprietary binaries, so this package is
marked unfree and declares `binaryNativeCode` source provenance.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563458
base-commit: a5b7f9d5269040c5bc7f71d36ca66d8bcb8ce5ae
