From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postgresql.withPackages: only wrap postgres when extensions need it
Date: Thu, 29 Oct 2026 09:28:48 +0000
Message-ID: <580435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580435
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`postgresql.withPackages` (and so `withJIT`/`withoutJIT`, which the NixOS module uses by default) always added `makeBinaryWrapper` and ran `wrapProgram` on `bin/postgres`, although only `plperl`, `plpython3`, `pltcl` and `plr` set `wrapperArgs`. Every other environment compiled a flag-less C wrapper for nothing.

Now both are conditional on there being wrapper args. Otherwise the environment is a pure symlink `buildEnv`, which also means it can be assembled on any build platform. `postgres` still finds the environment's extensions because `relative-to-symlinks` makes it resolve its share/lib dirs relative to the symlink location, not the realpath. The wrapper was added for `PYTHONPATH` (b6773ad79eb3) and nothing else relies on it.

Evaluated locally: `withPackages (ps: [ ps.pgvector ])` and `withoutJIT` have no wrapper in `nativeBuildInputs`; `withPackages (ps: [ ps.plpython3 ])` still does.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [NixOS tests] in [nixos/tests].

On x86_64-linux (merge with master), the `postgresql_18` NixOS tests `postgresql`, `postgresql-backup-all`, `postgresql-clauses` and `postgresql-wal-receiver` pass, as do `postgresql18Packages.pgvector`, `plpython3.tests.extension` and `postgis.tests.extension`: https://github.com/caniko/nixpkgs-review-gha/actions/runs/41020240400

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580435
base-commit: 42644200ecce03a1e92c1d27e79b19de269fbfed
