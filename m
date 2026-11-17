From: "tcoenraad" <tcoenraad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] netbird: 0.83.2 -> 0.84.1
Date: Tue, 17 Nov 2026 08:27:16 +0000
Message-ID: <589389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589389
X-GitHub-Login: tcoenraad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Bumps netbird from 0.83.2 to 0.84.1 (rebased onto master, which already has 0.83.2 via #591047).

Upstream changelogs:
- https://github.com/netbirdio/netbird/releases/tag/v0.84.0
- https://github.com/netbirdio/netbird/releases/tag/v0.84.1 (two management fixes only)

All components of the monorepo (netbird client, netbird-ui, netbird-management, netbird-signal, netbird-relay, netbird-proxy, netbird-upload, netbird-combined) share this version via the parent `netbird` derivation, so this one commit covers all of them.

Changes:
- `src` hash updated for tag v0.84.1
- `vendorHash` updated: `go.mod`/`go.sum` changed in v0.84.0; identical between v0.84.0 and v0.84.1
- pnpm deps hash unchanged: the `client/ui/frontend` lockfile and `package.json` are identical to 0.83.2 (and unchanged in 0.84.1)
- verified that `postPatch` paths (`client/cmd/root.go`, `client/ui/grpc.go`), `pnpmRoot`, the `.desktop`/icon paths and all `subPackages` still exist in v0.84.1; go.mod still requires go 1.26

### v0.84.0 CLI breaking changes vs. the NixOS module

v0.84.0 reorganizes which flags (and therefore which `NB_*` environment variables) each `netbird` subcommand accepts. I checked the module (`nixos/modules/services/networking/netbird.nix`) against the v0.84.0 source; no module changes are needed:

- `netbird service run` still reads `NB_CONFIG`, `NB_DAEMON_ADDR`, `NB_LOG_FILE`, `NB_LOG_LEVEL` and `NB_SERVICE` (`--config`/daemon flags remain on `run`, `--service` is a persistent flag of `service`, log flags are global).
- `netbird up` (login unit) still reads `NB_SETUP_KEY_FILE`, `NB_INTERFACE_NAME`, `NB_WIREGUARD_PORT` and `NB_DNS_RESOLVER_ADDRESS`.
- `NB_STATE_DIR` is read directly via `os.Getenv`.
- Only cosmetic effect: since `NB_CONFIG` is also in the environment of `netbird up`, it prints "--config only applies with --foreground-mode and is ignored". Harmless.

`netbird-dashboard` is a separate repository and is not touched by this PR.

## Things done

- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md) and other READMEs.
- [x] Follows the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) — see disclosure below.
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files: `netbird version` / `netbird-mgmt --version` print `0.84.0` (built locally at 0.84.0; 0.84.1 only changes management code, hashes recomputed and fetchers verified); signal, relay, proxy, upload and combined start and print their help
  - [ ] Ran `nixpkgs-review` on this PR
  - [ ] Package tests at `passthru.tests`
  - [ ] NixOS tests in nixos/tests (`nixosTests.netbird`, `nixosTests.netbird-relay`) — left to CI
  - [ ] Tests in lib/tests or pkgs/test
- [Nixpkgs Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes)
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes)
  - [ ] Module addition / update.

Notes: built locally on x86_64-linux at 0.84.0: `netbird`, `netbird-management`, `netbird-signal`, `netbird-relay`, `netbird-proxy`, `netbird-upload` and `netbird-combined` (incl. install checks). `netbird-ui` (wails3/frontend; pnpm hash unchanged) and the other platforms are left to CI. cc @saturn745 @loc (maintainers).

Disclosure: this change was prepared with assistance from Claude Code (AI coding agent; an earlier 0.83.2 revision of this PR used Mistral Vibe) and reviewed by @tcoenraad before submission.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589389
base-commit: 86e38a3849282c1cc46ac42b608685be8293153c
