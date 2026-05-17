From: "ManUtopiK" <ManUtopiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bifrost: init at 2.3.2; nixos/bifrost: init
Date: Sun, 17 May 2026 12:15:46 +0000
Message-ID: <521236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521236
X-GitHub-Login: ManUtopiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds [Bifrost](https://github.com/maximhq/bifrost), an OpenAI-compatible HTTP gateway by Maxim AI that unifies access to 15+ LLM providers, exposes Model Context Protocol (MCP) servers behind a single endpoint, and adds semantic caching, automatic failover and weighted key selection. Apache-2.0.

Two commits:

- `bifrost: init at 2.3.2`: package at `pkgs/by-name/bi/bifrost/`. Builds the admin UI (Vite + TanStack Router) with `buildNpmPackage` and the Go binary with `buildGo127Module`. CGO enabled for the bundled SQLite backend. Internal Go workspace dependencies (`core`, `framework`, `plugins/*`) are wired with `replace` directives appended to `transports/go.mod` since the source is shipped as a monorepo of independent modules.
- `nixos/bifrost: init`: adds `services.bifrost` at `nixos/modules/services/misc/bifrost.nix` and a NixOS test at `nixos/tests/bifrost.nix`. Options: `enable`, `package`, `host`, `port`, `stateDir`, `logLevel`, `logStyle`, `settings` (JSON `config.json`), `environment`, `environmentFile`, `openFirewall`, `extraArgs`. Hardened systemd unit with `DynamicUser=true`, `StateDirectory=`, and the usual protect/restrict directives.

### Notes

- Updated to 2.3.2. The v2 breaking changes ([changelog](https://docs.getbifrost.ai/changelogs/v2.0.0), [migration guide](https://docs.getbifrost.ai/migration-guides/v2.0.0)) are confined to the HTTP API, the Go plugin interface and observability attribute names; the `bifrost-http` CLI flags used by the module (`-host`, `-port`, `-app-dir`, `-log-level`, `-log-style`) are unchanged.
- v2 requires Go 1.27, hence `buildGo127Module`; 2.3 declares `go 1.27.3`, which `master` now provides.
- Upstream tags the `transports` Go module independently of the rest of the monorepo, so `tag = "transports/v${version}"`.
- On startup Bifrost fetches its pricing datasheets from `getbifrost.ai` and exits when that fails with nothing cached. The unit therefore orders itself after `network-online.target` and restarts on failure (bounded by `StartLimitBurst`, so a persistently broken gateway ends up `failed` instead of flapping).
- The NixOS test points `settings.framework.pricing.{pricing_url,model_parameters_url}` at a local static server with empty datasheets, so the gateway runs in the network-less VM. It checks the admin UI, the OpenAI-compatible `/v1/models` endpoint, and that the service is still up after the pricing sync.
- Original Nix packaging upstream is by @ReStranger (in `nix/{packages,modules}/` of the source tree). This PR is a port to nixpkgs conventions.

### AI disclosure

The 2.3.2 update (rebase, version and hash bump, compatibility checks against the 2.3.x sources and release notes) was prepared with Claude Code (claude-opus-5-5); both commits carry an `Assisted-by:` trailer.

### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`?
- [x] Tested, as applicable:
  - [x] NixOS test(s): `nix-build -A nixosTests.bifrost`
  - [x] Tested compilation of all packages that depend on this change using `nix-build -A bifrost`
  - [x] Tested basic functionality of all binary files: service starts and serves the embedded admin UI, initialises its SQLite store
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits CONTRIBUTING.md

cc @ReStranger for visibility, original packaging credits to you.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521236
base-commit: 2c2a25b34f09bfc107bd9456c6bf380d38b68e26
