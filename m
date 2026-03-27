From: "yanmaani" <yanmaani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ida-free: add binary patch support
Date: Fri, 27 Mar 2026 17:08:11 +0000
Message-ID: <504159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504159
X-GitHub-Login: yanmaani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In IDA, connecting to a private third-party Lumina server like [lumen](https://github.com/naim94a/lumen) currently requires you to either:
1. Disable SSL entirely (not very secure)
2. Run a local intercepting proxy (very clunky)
3. Patch the binary to instead use your own SSL certificate (replacing .crt files is no longer enough, as the certificate is embedded in the binary now)

In general, patching the IDA binary is (surprisingly) a workflow with some official support; prior to the migration to Apple Silicon, all platforms would [*mutate the binary*](https://github.com/eset/idapython-src/blob/master/idapyswitch_linux.cpp) to swap out what Python library was used, until this caused too much grief with code signing.

Since IDA is non-free software, and only distributed as a binary file, we are unable to apply e.g. source-level patches to fix it/apply workarounds. This PR thus adds support for the install-time application of user-specified hex patches.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/504159
base-commit: 362106940b6486199bbe2e4b047b21921495cdee
