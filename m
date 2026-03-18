From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] systemd: 259.5 -> 260.1
Date: Wed, 18 Mar 2026 15:07:17 +0000
Message-ID: <501049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501049
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- `autovt@.service` moved from a static meson-installed symlink to `[Install] Alias=` on `getty@.service` upstream. We do not process `[Install]` sections, and logind still hardcodes spawning `autovt@ttyN.service` on VT switch, so recreate the alias via `systemd.services."getty@".aliases`. Existing `autovt@` references across the tree continue to work via the alias.
- kmscon: suppress `getty@.service` instead of `autovt@.service`. Add static pull-in of `kmsconvt@tty1` via `getty.target` since logind does not spawn autovt on tty1 by design.
- `modprobe@.service`: upstream switched ExecStart from `/sbin/modprobe` to a bare `modprobe` relying on PATH. Update the substitution to match the new form, since DEFAULT_PATH on NixOS is systemd's own bindir which has no modprobe.
- Remove stale substituteInPlace patterns for paths removed upstream (`/bin/echo` in test-fileio.c, `/bin/cat` in cat.c, `/usr/bin/getent` in nspawn-setuid.c)
- Remove dead CFLAGS overrides for `POLKIT_AGENT_BINARY_PATH` (replaced by runtime `find_executable`) and `SYSTEMD_CGROUP_AGENTS_PATH` (cgroup-v1 leftover, gone before v259). Use `--replace-fail` for the remaining `config.h` substitution so future removals fail loudly.
- Remove deprecated meson options (sysvinit-path, sysvrcnd-path, libidn)
- Handle new pull-oci.c tar references
- Drop upstreamed patch 0017-meson.build-do-not-create-systemdstatedir.patch
- Wire up new v260 varlink sockets: `systemd-journalctl.socket` (io.systemd.JournalAccess) and `systemd-networkd-varlink-metrics.socket` (io.systemd.Network metrics)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]. (login, kmscon, systemd-homed, systemd-journal, systemd-networkd, systemd-initrd-modprobe, switchTest, systemd-no-tainted, greetd-no-shadow)
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/501049
base-commit: 8c9999bc72c25775f77de32f43c0d060abda96cd
