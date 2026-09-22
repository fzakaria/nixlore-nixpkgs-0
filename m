From: "font44" <font44@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/dufs: add module
Date: Tue, 22 Sep 2026 01:28:25 +0000
Message-ID: <565692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565692
X-GitHub-Login: font44
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[dufs](https://github.com/sigoden/dufs) is already packaged in Nixpkgs, but there is no NixOS module, so anyone serving files with it writes their own systemd unit. Public configurations that do this commonly run dufs with `allow-all` and an open firewall.

This adds `services.dufs`. With `services.dufs.enable = true` and nothing else, dufs serves `/var/lib/dufs` read-only on `127.0.0.1:5000`, the firewall stays closed, and uploads and deletes are off.

New module `nixos/modules/services/network-filesystems/dufs.nix`, registered in `nixos/modules/module-list.nix`:

- `servePath`, `bindAddresses` and `port` are typed options. Everything else goes in `settings`, which is free-form dufs YAML. Writing `serve-path`, `bind` or `port` into `settings` is an assertion failure, so each of those has exactly one source.
- Authentication belongs in `environmentFile` as `DUFS_AUTH`, which keeps credentials out of the Nix store. `settings.auth` still works but warns, because the generated YAML is world-readable in the store.
- The service runs as a dedicated `dufs` system user and group. `/var/lib/dufs` is created as a `StateDirectory` with mode `0750`. Any other `servePath` must already exist and be accessible to that user; the module does not chown a directory the user chose.
- systemd hardening: `ProtectSystem = "strict"`, `PrivateDevices`, `PrivateTmp`, `NoNewPrivileges`, `MemoryDenyWriteExecute`, `LockPersonality`, `RestrictNamespaces`, `RestrictRealtime`, `RestrictSUIDSGID`, kernel/clock/cgroup/hostname protection, and `RestrictAddressFamilies`. `AF_NETLINK` is in that list because dufs enumerates local interfaces before it binds. A port below 1024 gets `CAP_NET_BIND_SERVICE` and nothing else; any other port gets an empty capability set.
- `openFirewall` is opt-in. TLS and reverse proxying are left to the existing nginx, Caddy and ACME modules.

`maintainers/maintainer-list.nix` gains a `font44` entry, which the module, test, and dufs package name in `meta.maintainers`. The existing package maintainer remains listed. `nixos/doc/manual/release-notes/rl-2611.section.md` gets a new-module entry.

`nixos/tests/dufs.nix` is registered in `nixos/tests/all-tests.nix` and wired into `passthru.tests` in `pkgs/by-name/du/dufs/package.nix`. It has two nodes:

- `safe` enables the module and nothing else. It checks the health endpoint answers, a file is readable, `PUT` and `DELETE` are refused, port 5000 listens on loopback only, the other node cannot reach it, the state directory is `dufs:dufs` mode `0750`, and the hardening properties are really set on the unit.
- `authenticated` binds `0.0.0.0:80` with `openFirewall`, an `environmentFile` holding one read-only and one read-write account, and uploads and deletes enabled. The test walks `MKCOL`, `PUT`, `PROPFIND` (`207`), `GET`, `MOVE` and `DELETE` as the read-write account and checks each one is refused for the read-only account; anonymous and wrong-password requests get `401`; `cap_net_bind_service` is present for port 80; uploaded files are `dufs:dufs` mode `600`; a file survives `systemctl restart dufs.service`; and the password appears in none of `ExecStart`, the unit, the journal, or the generated YAML.

Related: #458096

no linked issue: this PR adopts one package from a multi-package maintainer tracker and must not close the tracker.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## AI assistance

Disclosed per the [automation/AI policy]: this pull request summary, the module, and the test were produced with AI assistance (Kiro CLI, models `gpt-5.6-sol` and `claude-opus-5`, with a review pass by `claude-fable-5.1`). Every change was read and reviewed manually before submission, and the behaviour described above comes from local runs of `nixosTests.dufs` on x86_64-linux.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/565692
base-commit: d468b602d75c4ec511f6720de36adacf07019838
