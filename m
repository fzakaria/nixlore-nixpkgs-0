From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresqlPackages.pg_similarity: pg_similarity_1_0-unstable-2021-01-12 -> pg_similarity_1_0-unstable-2026-11-22
Date: Sat, 21 Nov 2026 20:53:22 +0000
Message-ID: <591466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591466
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Updates pg_similarity to the current upstream master (`3a3ac5f5`). This also fixes the build with PostgreSQL 19.

Originally this PR only added the then open upstream PR eulerto/pg_similarity#45 (`bits8` -> `uint8`) as a patch. Upstream merged it as `a6e2ac92` and continued working on the extension afterwards, so following the suggestion in the review I switched to an update instead.

Upstream master contains both patches nixpkgs applied so far (PostgreSQL 16: `f7781ea5`, PostgreSQL 19: `a6e2ac92`), so they are dropped.

There is still no new release tag upstream, only `pg_similarity_1_0`, so the version stays `pg_similarity_1_0-unstable-<date>`.

Diff: https://github.com/eulerto/pg_similarity/compare/b9cb0a2d501b91e33cd1ef550b05483ca3563f71...3a3ac5f5aaadce22d0dc303475f73ba90dfcd7a6

Notable upstream changes:

- Behaviour change: the token-based functions (`block`, `cosine`, `dice`, `euclidean`, `jaccard`, `matchingcoefficient`, `mongeelkan`, `overlapcoefficient`, `qgram`) now return 1 when neither side has tokens and 0 when only one side has, instead of NaN. Their operators now return true when neither side has tokens.
- `soundex` now raises `invalid_parameter_value` (SQLSTATE 22023) instead of an internal error for strings without letters.
- `pg_similarity--unpackaged--1.0.sql` was removed (only relevant for upgrades from pre-9.1 contrib installs).
- PostgreSQL 13 or later is required now; nixpkgs only ships 14 and later.
- `palloc()` instead of `malloc()`, cancellable long-running functions, `PG_MODULE_MAGIC_EXT()` on PostgreSQL 18+, symbol hiding, schema-qualified catalog calls, fixed `make installcheck`.

I also added a `passthru.tests.extension` (`postgresqlTestExtension`) that creates the extension and checks `lev()`, `hamming_text()`, the `~==` operator and the new non-NaN result of `jaccard('', '')`.

Related to ZHF: #584347

## Test results
```
x86_64-linux    postgresql{15,16,17,18,19}Packages.pg_similarity          built
x86_64-linux    postgresql{15,16,17,18,19}Packages.pg_similarity.tests    passed
aarch64-darwin  postgresql{15,16,17,18,19}Packages.pg_similarity          built
```
`passthru.tests` are Linux only, because `postgresqlTestHook` is not available on Darwin.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---

AI disclosure: AI assistance was used in investigating and creating this update. The upstream changes, the Nix changes and the test results were reviewed by me.

This description was written by me in German and machine-translated.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591466
base-commit: 556d135bea9f47b23614eda823c175b72b2d7465
