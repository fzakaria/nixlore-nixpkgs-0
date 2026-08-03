From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sstorytime: init at 0-unstable-2026-08-12
Date: Mon, 03 Aug 2026 14:30:31 +0000
Message-ID: <548837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548837
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add [SSTorytime](https://github.com/markburgess/SSTorytime) (NLnet SmartSemanticDataLookup) from ngipkgs.

Tracking: https://github.com/ngi-nix/projects/issues/1381

- Package `sstorytime` at `0-unstable-2026-08-11` (`markburgess/SSTorytime` @ `98de5c19`)
  - Multi-binary: `N4L`, `http_server`, `searchN4L`, …
  - `examples` output for sample N4L graphs; `SSTconfig` on `out`
  - `listen-flags.patch` adds `-http`/`-https`/`-cert`/`-key` (defaults unchanged)
  - installCheck with `postgresqlTestHook` over the Unix socket (peer as `nixbld`)
  - `passthru.updateScript` via `nix-update-script --version=branch`
- NixOS module `services.sstorytime`
  - RFC 0042-style freeform `settings` (`POSTGRESQL_URI`, `SST_CONFIG_PATH`)
  - `httpPort` / `httpsPort` passed as `http_server` flags
  - SSTconfig under `/etc/sstorytime` via `environment.etc` glob (`/*`)
  - Local PostgreSQL over `/run/postgresql` with peer auth as `sstoryline`
  - `sstorytime-run` admin wrapper (`systemd-run`, same user/state/env)
- NixOS test: etc layout, ingest/search, non-default ports 18080/18443

## Things done

- [x] Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy).

Assisted by Grok Build (xAI Grok 4.6). Commits include `Assisted-by:` trailers.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/548837
base-commit: 6a94122f53fe0d7c57d84003622f3085483885c8
