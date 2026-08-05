From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] mkSignedPackages: init
Date: Wed, 05 Aug 2026 02:31:52 +0000
Message-ID: <549373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549373
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building on package introduced in https://github.com/NixOS/nixpkgs/pull/545457 (which this is stacked on top of), this PR adds a Nix library to allow the creation of basic self‐signed X.509 code signing certificates and Authenticode‐signed PE files (as used in UEFI Secure Boot), and support for signing the UEFI executables from `fwupd-efi`, `systemd-boot`, and `shim-unsigned` with a user-provided signing key. Signing of kernel images will come in a follow‐up PR. The only thing Hydra will build at present is the example `testSignedPackages` set using an insecure test key.

These signed packages will require further integration work in NixOS to enable configuration of Secure Boot setups, but could be used as‐is with custom deployment setups. Preparing for the requirements and logistics involved in support for official signing of a shim with the Microsoft Secure Boot keys is also left for future work.

---

This is part of the [end‐to‐end NixOS boot security](https://github.com/NixOS/nixpkgs/issues/549372) project, funded through [NGI Fediversity Fund](https://nlnet.nl/fediversity/), a fund established by [NLnet](https://nlnet.nl/) with financial support from the European Commission’s [Next Generation Internet](https://ngi.eu/) programme.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/549373
base-commit: d763eda6ba53e2f6b7944938a252abab161dbe03
