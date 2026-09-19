From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] gel-server: init at 7.1
Date: Sat, 19 Sep 2026 14:28:33 +0000
Message-ID: <564944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564944
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the Gel database server stack (geldata/gel v7.1):

- `gel-postgresql`: Gel-tracked PostgreSQL 17 fork (rev pinned to the
  gel v7.1 submodule) with pgvector and edb_stat_statements, mirroring
  upstream's in-tree build. Gel-only, not a general PostgreSQL.
- `python312Packages.{parsing,gel}`: parsing 2.0.4 and gel 3.1.0b1
  driver required by the server build and runtime.
- `gel-server`: native server built against gel-postgresql via
  EDGEDB_BUILD_PG_CONFIG; in-tree postgres/UI builds never run.
- `nixos/gel-server`: minimal service module (loopback bind, required
  passwordFile applied once at bootstrap, no trust-auth) plus
  `nixosTests.gel-server` (boot, TCP auth, query).

No `gel-server` packaging existed upstream (CLI-only history); the
server requires its Postgres fork (fork-provided SQL functions, baked
pg_config path), so stock postgresql cannot substitute.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

Verified locally (no heavy builds per policy): `nix fmt` clean (alejandra),
`nixpkgs-vet` green on committed HEAD, package/test attributes evaluate,
dry-run build closures resolve.

Disclosure: this contribution was produced with LLM-based AI tooling
(OpenCode with Muse Spark) under operator review; see the Assisted-by
trailers on each commit. The operator is accountable for responding to
review feedback.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564944
base-commit: 5344eb5de5cfa6fb77d55c4c9f4d8bfbf9e52700
