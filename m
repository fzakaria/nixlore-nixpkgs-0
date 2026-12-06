From: "munnik" <munnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-26.11] postgresqlPackages.timescaledb-apache: 2.32.1 -> 2.32.2
Date: Sun, 06 Dec 2026 16:11:02 +0000
Message-ID: <598361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598361
X-GitHub-Login: munnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport of #596243 to release-26.11 (both commits, cherry-picked with `-x`, no conflicts): TimescaleDB 2.32.1 -> 2.32.2, a patch release.

Changelog: https://github.com/timescale/timescaledb/blob/2.32.2/CHANGELOG.md

2.32.2 is bug fixes only - a planner/executor snapshot race, scheduler fixes for job workers that exit early, `alter_job` "more than one bgw job stat found", a sporadic "function returned NULL" on chunk creation with row triggers, a crash in vectorized aggregation with polymorphic functions, `ALTER DATABASE ... RENAME/SET TABLESPACE` failing while the scheduler holds the database, and a missing `NOT NULL` constraint on continuous aggregate materialization hypertables on PG18. One fix is worth knowing about when upgrading an existing database: timescale/timescaledb#11213 stops running background jobs owned by a superuser when the database owner is not one, so policies created by `postgres` in a database owned by another role no longer run until they are re-owned. Upstream recommends upgrading at the next opportunity.

The second commit of the original PR only moves the version string in the `lib.warnIf` on `meta.broken` along, so release-26.11 does not start warning "Is postgresql19Packages.timescaledb still broken?" on every evaluation.

## Things done

- Built on platform:
  - [x] x86_64-linux (`postgresql18Packages.timescaledb`, `postgresql17Packages.timescaledb`)
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests` (`postgresql18Packages.timescaledb.tests.extension`).
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`. (This source has run a production PostgreSQL 18 cluster since 2026-12-02, built from nixos-unstable-small; the release-26.11 build is the same source on the release branch's toolchain.)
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

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598361
base-commit: 506c9fb7f8cdffbbdba440ddd847cf7aa782d06e
