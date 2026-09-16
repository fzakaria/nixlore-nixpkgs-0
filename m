From: "PhysShell" <PhysShell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/kimai: fix Doctrine unix-socket DSN parameter name
Date: Wed, 16 Sep 2026 06:25:22 +0000
Message-ID: <563785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563785
X-GitHub-Login: PhysShell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes `services.kimai.sites.<name>.database.socket` being silently ignored, causing PDO to use its default Unix socket instead of the configured one.

`kimai.nix` wrote `&unixSocket=<path>` (camelCase) into `DATABASE_URL`. Doctrine DBAL's `DsnParser` ingests query-string parameters verbatim (`parse_str`, no key normalization), and its PDO MySQL driver only recognizes `unix_socket`. Verified against the vendored `doctrine/dbal` 3.10.6 source (`Doctrine\DBAL\Driver\PDO\MySQL\Driver::constructPdoDsn`) before filing.

The existing test never set `database.socket` (defaults to `null`), so the bug was never exercised — it shipped unnoticed since the module was first written.

Adds a regression scenario: a second container with `database.socket` set explicitly and MySQL's TCP listener disabled (`skip-networking`), so the request only succeeds if the app is actually connecting through the socket. The scenario deliberately keeps `database.host` at its `"localhost"` default (where PDO/mysqlnd actually honors `unix_socket` — any other host value makes the MySQL client ignore it and use TCP unconditionally) and instead overrides the php-fpm pool's `pdo_mysql.default_socket` ini value to a bogus, nonexistent path, so the outcome depends purely on whether the fix's `unix_socket` parameter is passed through.

Verified locally in both directions: the test passes with the fix applied, and fails (`curl` on the regression container gets HTTP 500, since the web-serving php-fpm pool can no longer reach MySQL) when reverted to the original `unixSocket` camelCase bug.

A companion fix for the same underlying Doctrine gotcha in `davis.nix` is filed separately at #563787 (different module, no code overlap, different maintainers).

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] — `nixosTests.kimai` run via `nix-store --realise` in a systemd-nspawn container, verified passing with the fix and failing without it (see above).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563785
base-commit: 1a47732a5488872d72bcd3fe1b6b1b9df150949f
