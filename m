From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_pcp:_init_at_7.1.1-unstable-2026-03-01,_nixos/pcp:_?= =?utf-8?q?init_module,_nixos=E2=80=A6?=
Date: Sun, 01 Mar 2026 23:31:12 +0000
Message-ID: <495646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495646
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pcp: init at 7.1.1-unstable-2026-03-01, nixos/pcp: init module, nixosTests.pcp: init

Adds [Performance Co-Pilot (PCP)](https://pcp.io), a system performance monitoring toolkit from the Linux Foundation. PCP provides a framework for collecting, archiving, and analyzing system-level performance metrics.

To create this pull request, flake.nix and extensive ./nix/ has been added via https://github.com/performancecopilot/pcp/pull/2501
YouTube video: https://youtu.be/u3iUcqkcpNY

This is the nixpkgs version, to allow people on NixOS to easily use Performance Co Pilot (pcp)

**Package** (`pkgs/by-name/pc/pcp/package.nix`):
- Builds from upstream main branch (pinned commit); upstream does not tag releases consistently
- Feature flags: `withSystemd`, `withPfm`, `withBpf` (default off to avoid LLVM closure), `withSnmp`
- Three outputs: `out`, `man`, `doc`
- Five patches for Nix/NixOS compatibility (GNUmakefile ownership flags, Perl install paths, Python ctypes library discovery, shell pwd portability, pmapi reconnect fix)
- Replaces a previously removed/archived `pcp` alias (different project)

**NixOS module** (`nixos/modules/services/monitoring/pcp.nix`):
- `services.pcp.enable` with presets: `standalone` (full suite), `minimal` (pmcd only), `custom`
- Four services: pmcd (collector daemon), pmlogger (archive logger), pmie (inference engine), pmproxy (REST API gateway)
- Daily maintenance timers for pmlogger and pmie
- Configurable PMDA registration, firewall rules, IP filtering, and systemd hardening
- BCC PMDA support with appropriate capability grants

**NixOS test** (`nixos/tests/pcp.nix`):
- Starts pmcd and pmproxy, verifies ports 44321/44322, queries kernel metrics via `pminfo`

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/495646
base-commit: 67835abd8214adb8d531a1e7971fd78dd9a13c8c
