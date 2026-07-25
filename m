From: "sakuumomo" <sakuumomo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] tetrd: 1.3.1-1 -> 1.3.2; redesign service and add test
Date: Sat, 25 Jul 2026 18:03:24 +0000
Message-ID: <545701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545701
X-GitHub-Login: sakuumomo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update `tetrd` to 1.3.2 and redesign `services.tetrd` so it no longer takes over host DNS, and so the GUI can talk to a hardened DynamicUser daemon.

Commits:

1. **`tetrd: 1.3.1-1 -> 1.3.2`** — package bump, `lnsock` helper, GUI wrapper.
2. **`nixos/tetrd: redesign sandbox and optional resolvconf DNS`** — module + VM test.
3. **`nixos/tetrd: document 26.11 breaking changes`** — release notes.

### Package

- Archived upstream tarball → 1.3.2.
- Add `lnsock` (path-checked; `CAP_DAC_OVERRIDE` only via `security.wrappers`) to symlink `/run/tetrd-<hex>.sock` → `/run/tetrd/run/tetrd.sock`.
- App wrapper scrapes the first logged socket path when `services.tetrd.enable` is set.

### Module

- No longer forces `networking.resolvconf.enable = false` or hijacks host `/etc/resolv.conf`.
- Private resolv at `/run/tetrd-dns/resolv.conf` (bound into the chroot); publish into resolvconf only if resolvconf is already enabled (path unit + 300 ms debounce).
- `DevicePolicy=closed` with `char-usb_device` + `/dev/net/tun` (USB + TUN `tetrd0`).
- USB via `tetrd-usb` group and udev `TAG+="uaccess"` for local seats.
- NixOS VM test: layout, lnsock checks, DNS path/apply/stop.

Homepage: https://tetrd.app

### Breaking changes

Documented under **NixOS 26.11 → Backward Incompatibilities** in
`nixos/doc/manual/release-notes/rl-2611.section.md`. In short:

- Host DNS is not replaced; phone DNS is optional via resolvconf.
- GUI needs the module (socket linker + USB rules), not the app autostart toggle under DynamicUser.
- USB/device access uses group + uaccess and a cgroup device allow-list.

### Automation / AI disclosure

Per [CONTRIBUTING.md § Automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy):

- **Tooling:** Grok (xAI), Grok 4.5 — drafting/iterating package, module, test, release notes, and this PR text.
- **Human accountability:** I am the author of record. I reviewed the changes, ran `nixosTests.tetrd`, and validated phone connect / TUN / device FDs on a real `x86_64-linux` machine.
- **Commits:** each commit has an `Assisted-by: Grok 4.5 (xAI)` trailer (not `Co-authored-by`).

### Other
As a side-note, for me the last PR (1.0.4 -> 1.3.1-1) doesn't work.
1.3.2 seems to change a lot of things, so things like the security wrapper are definitely needed.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] (`nix-build -A nixosTests.tetrd`).
  - [x] [Package tests] at `passthru.tests` (wired to `nixosTests.tetrd`).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Built package; live GUI + daemon (connect, `tetrd0`, USB + tun under closed device policy).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545701
base-commit: ea3ed88478f937cc7a9873b3b8825034b911635c
