From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nzbhydra2: 8.9.0 -> 9.1.1
Date: Wed, 14 Oct 2026 15:04:29 +0000
Message-ID: <574030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574030
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps nzbhydra2 to 9.1.1.
Changelog: https://github.com/theotherp/nzbhydra2/releases (9.0.0 to 9.1.1)

The main packaging change is that 9.x ships a new React web UI. It is built by a separate `nzbhydra2.frontend` derivation (`buildNpmPackage`, Node 26) and copied into the Maven build in `preBuild`, following the pattern used by pocket-id and commafeed. The upstream exec plugin, which would run `npm ci` with network access, is skipped. `nix-update` updates the frontend hash via `--subpackage frontend`.

Worth knowing for users:
- On first start the H2 database is migrated once (2.1 to 2.4); the old file is kept as `nzbhydra.mv.db.old.bak.<ts>`.
- CSRF protection is now enforced on `/internalapi`; `/api`, `/torznab/api` and `/rss` are unaffected.
- New external API at `/externalapi/v1`.

The NixOS test now also checks that the UI bundle is served, the Newznab and external APIs answer, the database is created, and state survives a restart.

I also tested the upgrade on a copy of my own 8.9.0 data (6 indexers, 151 MB database), with networking disabled. Migration went through, config and indexers loaded, and the APIs answered:
```
2026-10-14 16:00:53.113  INFO o.nzbhydra.database.DatabaseRecreation: Migrating database from H2 2.1 to 2.4, this is done once and may take several minutes for large databases
2026-10-14 16:01:06.772  INFO o.nzbhydra.database.DatabaseRecreation: Verified row counts of 19 tables in migrated database
2026-10-14 16:01:06.826  INFO o.nzbhydra.database.DatabaseRecreation: Database migration to H2 2.4 finished successfully
2026-10-14 16:01:07.112  INFO o.f.core.internal.command.DbMigrate: Current version of schema "PUBLIC": 3
2026-10-14 16:01:15.456  INFO o.f.core.internal.command.DbMigrate: Successfully applied 6 migrations to schema "PUBLIC", now at version v9 (execution time 00:08.300s)
2026-10-14 16:01:16.778  INFO org.nzbhydra.update.UpdateManager: Running version 9.1.1
2026-10-14 16:01:18.997  INFO org.nzbhydra.NzbHydra: Started NzbHydra in 28.792 seconds (process running for 29.996)
2026-10-14 16:01:35.586  INFO o.n.database.DatabaseCompactOnShutdown: H2 database compacted successfully on shutdown. File after: 78 MB
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/574030
base-commit: 40bfa3449625318cf4c0ab2655e44843acd736d1
