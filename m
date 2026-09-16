From: "PhysShell" <PhysShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/davis: fix Doctrine unix-socket DSN parameter name
Date: Wed, 16 Sep 2026 06:30:07 +0000
Message-ID: <563787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563787
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes davis's MySQL `DATABASE_URL` branch silently ignoring the local unix socket parameter.

`davis.nix` wrote `?socket=<path>` for its MySQL branch — Doctrine DBAL's PDO MySQL driver only recognizes the query parameter `unix_socket` (`Doctrine\DBAL\Driver\PDO\MySQL\Driver::constructPdoDsn`), so `socket` was silently dropped. This was masked in practice: with `host=localhost` (as davis uses), PDO's MySQL driver falls back to its own default Unix socket path when no `unix_socket` param is given, and that default happens to match `/run/mysqld/mysqld.sock` in a typical nixpkgs configuration — so the connection still worked, just not because of the parameter davis was actually setting. Verified against the vendored `doctrine/dbal` 3.10.6 source before filing.

The existing test never exercised the mysql driver branch with a local socket connection, so the bug shipped unnoticed since the module was first written.

Adds a regression scenario: a third node with `database.driver = "mysql"`. Disabling MySQL's TCP listener alone doesn't distinguish the bug from the fix here, since `host=localhost` never goes over TCP either way — the scenario instead gives PHP-FPM a deliberately invalid `pdo_mysql.default_socket` while MySQL keeps listening on the real path, so the old `socket` form (silently dropped, falls back to the invalid default) fails to connect, and `unix_socket` (passed straight into the PDO DSN) succeeds regardless of the ini default. `skip-networking` is kept as a belt-and-suspenders guard.

A companion fix for the same underlying Doctrine gotcha in `kimai.nix` is filed separately at #563785 (different module, no code overlap, different maintainers).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests] — `nixosTests.davis` is a VM-based test (QEMU); this host has no `/dev/kvm`, so the added `machine3` scenario could not be run end-to-end here. The module was evaluated and the test driver built successfully (catches option-type errors, assertion failures and eval-time issues), but the actual runtime assertion (`curl` over the mysql-socket connection) is unexercised locally. Would appreciate it if a reviewer/CI with KVM available could confirm.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563787
base-commit: 7f1d3a59cd5b32febb8a8a33db677e7a7f204483
