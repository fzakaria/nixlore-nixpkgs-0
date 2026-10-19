From: "levonk" <levonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] packer: 1.15.4 -> 1.16.1
Date: Mon, 19 Oct 2026 19:53:11 +0000
Message-ID: <576090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576090
X-GitHub-Login: levonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump packer to 1.16.1.

Changelog: https://github.com/hashicorp/packer/blob/v1.16.1/CHANGELOG.md
Diff: https://github.com/hashicorp/packer/compare/v1.15.4...v1.16.1

This also fixes a SIGSEGV on aarch64-darwin. packer <= 1.16.0 vendors
`github.com/shoenig/go-m1cpu` v0.1.5, whose `init()` looks up the IOKit
`voltage-states5-sram` registry property and feeds the result to
`CFDataGetLength` without a NULL check. On newer Apple Silicon
(observed on Apple M6) the property is absent, so the binary segfaults
at startup — including inside `checkPhase`, where the test binary dies
with `SIGSEGV: segmentation violation` / `signal arrived during cgo
execution` in `go-m1cpu._Cfunc_initialize`.

v1.16.1 vendors go-m1cpu v0.2.2, which NULL-checks the registry
properties and selects the voltage-state index per CPU model. The
packer test suite now passes inside the nix build sandbox on
aarch64-darwin, and the resulting binary runs correctly on the same
machine that previously crashed.

Assisted-by: Devin (SWE-2 High)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576090
base-commit: 03890b7255632ac0d8917058cc31c9f2fce26c0e
