From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phpExtensions.{pdo_sqlsrv,sqlsrv}: 5.13.0 -> 5.13.3
Date: Wed, 27 May 2026 08:17:17 +0000
Message-ID: <524727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524727
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates both Microsoft SQL Server PHP drivers, which are co-released upstream, and re-enables `pdo_sqlsrv` on PHP 8.5.

- `pdo_sqlsrv`: 5.13.0 -> 5.13.3
- `sqlsrv`: 5.13.0 -> 5.13.3

Changelogs: [v5.13.1](https://github.com/microsoft/msphpsql/releases/tag/v5.13.1), [v5.13.2](https://github.com/microsoft/msphpsql/releases/tag/v5.13.2), [v5.13.3](https://github.com/microsoft/msphpsql/releases/tag/v5.13.3). Notably, 5.13.2 fixes a SQL injection in `PDO::lastInsertId($name)` ([microsoft/msphpsql#1673](https://github.com/microsoft/msphpsql/pull/1673)).

`pdo_sqlsrv` was marked broken on PHP >= 8.5 (https://github.com/microsoft/msphpsql/issues/1539), but PHP 8.5 support landed upstream in 5.13.0. It now builds and loads on PHP 8.5.11. Both extensions still fail to build against PHP 8.6.0RC3 (`php_stream_wrapper_log_error` signature change, removed `INI_BOOL`/`INI_INT` macros), so the `pdo_sqlsrv` broken marker moves to `>= 8.6`, matching `sqlsrv`.

Tested on x86_64-linux:
- `php84Extensions.{pdo_sqlsrv,sqlsrv}` and `php85Extensions.{pdo_sqlsrv,sqlsrv}` build
- `php85.withExtensions` with both loaded: `phpversion()` reports 5.13.3 for each, and `sqlsrv` is listed in `PDO::getAvailableDrivers()`

AI disclosure: this update was prepared with Claude Code (Claude Opus 5.5), which checked the PR's status against master, bumped the versions, ran the build/load checks above, and drafted this description. I reviewed the changes.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/524727
base-commit: b501b3774725275375077eb5babd38ed4a688a94
