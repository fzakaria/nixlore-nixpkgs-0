From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] switch-to-configuration-ng: restart changed user units on switch
Date: Tue, 07 Apr 2026 12:28:54 +0000
Message-ID: <507588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507588
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously the per-user child only reexecuted the user systemd instance and restarted `nixos-activation.service`, leaving NixOS-managed user units in `/etc/systemd/user` running stale binaries until the next login.
Options like `systemd.user.services.<name>.restartTriggers` were ineffective.

This PR generalises the existing system-unit comparison loop over a `UnitScope` parameter so the same diff logic covers both `/etc/systemd/system` and `/etc/systemd/user`.
The user-scope child now stops obsolete units, reexecutes and reloads the user systemd, reloads/restarts/starts changed units, and finally runs `nixos-activation.service` (home-manager etc.).

Units are filtered by `FragmentPath` so those shadowed by `~/.config/systemd/user` are left to home-manager to handle.
A second pass after `nixos-activation.service` picks up units that migrate from home-manager to NixOS in the same switch (the opposite direction already works without extra handling).

Split into several commits to make it easier to review:
1. extract the unit comparison loop into `collect_unit_changes()` (no changes besides extracting)
1. introduce a `UnitScope` and parameterise the helpers by it (no behaviour change, only a system scope)
1. introduce a user scope, and implement logic to restart changed user units on switch
1. extend switch test to cover the new functionality
1. handle user units migrating from home-manager to NixOS
1. extend switch test to cover the new functionality

Fixes #246611

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/507588
base-commit: 37e210688a1404a60e8611e13a7dc8f3cc070a96
