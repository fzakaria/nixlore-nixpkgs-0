From: "PieterPel" <PieterPel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kreuzberg: init at 4.0.0rc21
Date: Sat, 17 Jan 2026 14:23:41 +0000
Message-ID: <481041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481041
X-GitHub-Login: PieterPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

This PR adds a new Python package `kreuzberg` (version 4.0.0-rc21) to nixpkgs. Kreuzberg is a high-performance document intelligence library with a Rust core that provides document processing capabilities.

### Key Changes:
- Adds `kreuzberg` Python package at `pkgs/development/python-modules/kreuzberg/default.nix`
- Registers the package in `pkgs/top-level/python-packages.nix`
- Adds maintainer entry `pelpieter` to `maintainers/maintainer-list.nix`

The package builds Rust binaries from source and embeds the kreuzberg CLI in the Python wheel, avoiding prebuilt binary dependencies for PDFium. The build process includes:
- Cargo vendoring for Rust dependencies
- Maturin hook for Python/Rust integration
- Custom post-build step to include the CLI binary in the package
- Support for x86_64-linux and aarch64-darwin platforms

---

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] Package tests at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/481041
base-commit: 0181e567675d54d307b8ab53eff028d28297f2aa
