From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] croc: fix passthrough tests [10.4.6 -> 10.4.13]
Date: Thu, 09 Jul 2026 11:53:48 +0000
Message-ID: <539964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539964
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## croc: 10.4.6 -> 10.4.13

Version bump that also resolves the `passthru.tests` failure flagged by @r-ryantm on #539921.

### Background
Since 10.4.6, `croc send` starts an ephemeral local relay and LAN discovery alongside any explicit `--relay`. A race on the sender's relay route made it advertise/connect to the wrong relay, so a receiver using a dedicated relay failed with "could not secure channel".

Initially I worked around this by passing `--no-local` in both croc tests. Upstream has since fixed the root cause in 10.4.13, so the workaround is no longer needed and the tests are back to their original form.

Upstream refs:
- schollz/croc#1148 — bug report ("could not secure channel"), `--no-local` workaround
- schollz/croc#1150 — first partial fix for the local relay port race (10.4.8)
- schollz/croc#1162 — sender local/external relay route race fix (10.4.13)

### Changes
- `croc`: 10.4.6 -> 10.4.13 (`vendorHash` unchanged; `go.sum` identical)
- No test changes required beyond the maintainer-list sync in `nixos/tests/croc.nix`

### Upstream refs:
- schollz/croc#1148 ~ bug report, `--no-local` workaround
- schollz/croc#1150 ~ partial fix for the local relay port race (10.4.8)
- [recent fix] https://github.com/schollz/croc/pull/1162/changes

### Tested
- `nix-build -A croc` (darwin/linux, usual manual flow for croc)
- `nix-build -A croc.tests.local-relay` (Linux)
- `nix-build -A nixosTests.croc` (Linux)
- Manual repro of both test flows without `--no-local` on 10.4.13 — pass

---

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/539964
base-commit: 8b8484d2fceb1a9acf02fbd13da9e99d15b7e410
