From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.ihp: pin to hasql 1.10
Date: Tue, 31 Mar 2026 08:14:46 +0000
Message-ID: <505221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505221
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IHP needs hasql >= 1.10 via hasql-mapping. Use `overrideScope` to pin IHP packages to the newer hasql versions which are already available as version-suffixed extra-packages, keeping the Stackage LTS 24 defaults for the rest of the package set.

Same pattern as postgrest, which also uses `overrideScope` for version-pinned hasql dependencies.

### Scoped overrides (ihpHasqlScope)

| Package | Override | Reason |
|---|---|---|
| hasql | `hasql_1_10_3` | IHP needs >= 1.10 |
| hasql-dynamic-statements | `hasql-dynamic-statements_0_5_1` | match hasql 1.10 |
| hasql-mapping | `unmarkBroken` | works with hasql 1.10 |
| hasql-notifications | `hasql-notifications_0_2_5_0` | API compat with hasql 1.10 |
| hasql-pool | `hasql-pool_1_4_2` | match hasql 1.10 |
| hasql-postgresql-types | `doJailbreak` | [ptr-peeker <0.2 too tight](https://github.com/nikita-volkov/hasql-postgresql-types/issues/4) |
| hasql-transaction | `hasql-transaction_1_2_2` | match hasql 1.10 |
| postgresql-binary | `postgresql-binary_0_15_0_1` | match hasql 1.10 |
| postgresql-simple-postgresql-types | `dontCheck` | tests need Docker |
| postgresql-types | `dontCheck` + `doJailbreak` | [ptr-peeker ^>=0.1 too tight](https://github.com/nikita-volkov/postgresql-types/issues/67); integration tests need Docker |
| postgresql-types-algebra | `doJailbreak` | [ptr-peeker ^>=0.1 too tight](https://github.com/nikita-volkov/postgresql-types-algebra/issues/2) |
| text-builder | `text-builder_1_0_0_5` | needed by postgresql-simple-postgresql-types |

Applied via `lib.genAttrs` to: ihp, ihp-datasync, ihp-graphql, ihp-hspec, ihp-ide, ihp-job-dashboard, ihp-pglistener, ihp-ssc, ihp-typed-sql.

`dontCheck` on scoped packages: tests use testcontainers (Docker) or connect to PostgreSQL at runtime.

### Build results (aarch64-linux)

7/9 IHP packages build successfully. `ihp-ide` and `ihp-hspec` fail due to a pre-existing issue: `ihp-migrate` 1.4.0 is incompatible with `ihp` 1.5.0 (missing modules). `ihp-migrate` 1.5.0 has been [published on Hackage](https://hackage.haskell.org/package/ihp-migrate-1.5.0) and will be picked up on the next `update-package-set.sh` run.

## Things done

- Built on platform:
  - [x] aarch64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505221
base-commit: 28ab823a0bf8852ac13f16abdf2fa074a9e58e80
