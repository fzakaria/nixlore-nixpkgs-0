From: "silky" <silky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages.dagster: init at 1.13.5
Date: Mon, 18 May 2026 14:45:50 +0000
Message-ID: <521607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521607
X-GitHub-Login: silky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds the `dagster` ecosystem to nixpkgs: the data-orchestration framework, plus the companion libraries needed for a working installation. Dagster (https://github.com/dagster-io/dagster) is a peer of Apache Airflow and Prefect and was not previously packaged.

The packages are split as upstream publishes them on PyPI. Each commit is a self-contained `init` and the build order is the dependency order.

| Commit | Package | Version |
|---|---|---|
| 1 | `python3Packages.dagster-pipes` | 1.13.5 |
| 2 | `python3Packages.dagster-shared` | 1.13.5 |
| 3 | `python3Packages.dagster` | 1.13.5 |
| 4 | `python3Packages.dagster-cloud-cli` | 1.13.5 |
| 5 | `python3Packages.dagster-dg-core` | 1.13.5 |
| 6 | `python3Packages.dagster-rest-resources` | 0.29.5 |
| 7 | `python3Packages.dagster-dg-cli` | 1.13.5 |
| 8 | `python3Packages.dagster-graphql` | 1.13.5 |
| 9 | `python3Packages.dagster-postgres` | 0.29.5 |
| 10 | `python3Packages.dagster-webserver` | 1.13.5 |

The two `0.29.5` packages are not version-mismatched: Dagster's monorepo ships its `libraries/*` packages on a separate `0.X.Y` track that moves in lockstep with the core `1.A.B` release (offset by 1.0.0). The source is fetched from the same `1.13.5` monorepo tag for all ten derivations.

### Notes for reviewers

- **Build backend**: all sub-packages declare `hatchling` in `pyproject.toml`, so `build-system = [ hatchling ]` rather than `setuptools` (despite a couple of them also listing `setuptools` as a runtime dependency).
- **`pythonRelaxDeps`**: `dagster` relaxes `coloredlogs<=14.0` and `protobuf<7` (nixpkgs ships 15.x / 7.x); `dagster-dg-core` relaxes `tomlkit<0.13.3` (nixpkgs ships 0.14.x). All three are widely-compatible utility libraries.
- **`pythonRemoveDeps`**: `dagster-postgres` drops `psycopg2-binary` from the wheel metadata; it depends on nixpkgs' source-built `psycopg2`, which provides the same Python import.
- **`requests-toolbelt`** is added to `dagster-graphql`'s dependencies explicitly because upstream depends on `gql[requests]` and `gql.transport.requests` imports `requests_toolbelt` at module load.
- **`nix-update-script`** is intentionally omitted for `dagster-postgres` and `dagster-rest-resources` since the offset versioning needs both `version` and `src.tag` to move together; the derivations carry a comment explaining manual updates.
- **`doCheck = false`** on every package — Dagster's pytest suite needs the full monorepo checkout and many cloud-side fixtures; relying on `pythonImportsCheck` for smoke testing, matching the precedent set by `python3Packages.prefect`.

### Test plan

- All ten derivations built cleanly via `nix-build -A python3Packages.<name>`.
- Smoke-tested the CLIs:
  - `dagster --version` → `dagster, version 1.13.5`
  - `dg --help` → prints the developer-tooling top-level help
  - `dagster-webserver --version` → `dagster-webserver, version 1.13.5`
  - `dagster-cloud --help` and `dagster-graphql --help` invoke without error
- `nixfmt`-clean across all ten new files.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/521607
base-commit: 1ef60956844033b24f740396dad378cc03084ee2
