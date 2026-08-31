From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] open-design: init at 0.21.1
Date: Mon, 31 Aug 2026 21:11:43 +0000
Message-ID: <558551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558551
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description
Init `open-design` at `0.21.1` — https://github.com/nexu-io/open-design

OpenDesign is an open-source Claude Design alternative: local-first app that detects installed coding-agent CLIs (Claude Code, Codex, Cursor, etc.), runs functional skills + `DESIGN.md` design-system contracts and streams artifacts (prototypes, decks, dashboards, images, HyperFrames video) into a sandboxed preview. The `od` CLI starts the local Express+SQLite daemon that powers the web UI and MCP server (`od mcp`).

This adds `pkgs/by-name/op/open-design/package.nix`:
- `nodejs_24`, `pnpm_10` (10.34.x satisfies `packageManager pnpm@10.33.2`, `engines.pnpm >=10.33.2 <11`), `fetchPnpmDeps` `fetcherVersion=4`, `pnpmWorkspaces` with `./` prefix
- Native rebuild of `better-sqlite3@12.10.0` via `node-gyp` for Node 24 / ABI 137 (upstream has no prebuilds for Node 24) — `pnpm install --ignore-scripts` + `node-gyp rebuild --release --build-from-source` against `nodejs_24` headers
- Builds all workspace deps (`packages/*` via `tsc`), then `apps/daemon` and `apps/web` (`next build` → `apps/web/out`)
- Wrapper `makeWrapper nodejs_24 $out/bin/od --add-flags .../dist/cli.js --set NODE_ENV production --run 'if [ -z "$OD_DATA_DIR" ]; then export OD_DATA_DIR="$HOME/.od"; fi'` — fixes `ENOENT mkdir /nix/store/.../.od` (store is read-only, daemon previously defaulted to `<projectRoot>/.od`)
- Exposes `open-design` symlink, `meta.mainProgram = "od"`

Upstream tag `open-design-v0.21.1` (commit `fbd4d48ebe21b20f4a2faaad0ad5e53aaeb1dc4b`), `src hash sha256-0aG4hyv+HnTQBcs3SxAgPJerDv6KJNQaZm3W8xd4lx8=`, `pnpmDeps hash sha256-yymPSQqi4Atq8CyOy2w5upo+kihyUVwfFkXnj/q7rSo=`.

Changelog: https://github.com/nexu-io/open-design/blob/main/CHANGELOG.md
Homepage: https://github.com/nexu-io/open-design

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
  - `nix build .#open-design` → `result/bin/od --help` OK
  - `OD_DATA_DIR=$(mktemp -d) od --port 17456 --no-open` + `curl /api/health` OK, `curl /api/plugins` → 460 bundled, `curl /api/projects` OK, `od plugin list --daemon-url ... --json` OK, `od automation list --json` OK
  - Verified `$HOME/.od` default (no `/nix/store/.../.od` ENOENT)
  - `ls result/lib/open-design/apps/web/out/index.html` and `result/lib/open-design/apps/daemon/dist/cli.js` present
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
GitHub: https://github.com/NixOS/nixpkgs/pull/558551
base-commit: d1514434cf4eeb6dfdd6de0c5fe89e25d28f7c1f
