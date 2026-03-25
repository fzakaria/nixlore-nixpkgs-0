From: "kittyandrew" <kittyandrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] grafana-to-ntfy: 0-unstable-2025-01-25 -> 2026.4.29, fix module bugs, add NixOS test
Date: Wed, 25 Mar 2026 11:43:12 +0000
Message-ID: <503343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503343
X-GitHub-Login: kittyandrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Supersedes #399155 and #423598 (both only fix the `ntfyBAuthPass` type bug — this PR addresses that and much more).

I'm the upstream author of grafana-to-ntfy. This PR bumps the package to the latest tagged release (`v2026.4.29`), fixes known module issues, and adds a basic NixOS VM test.

### Package changes

- Bump to `v2026.4.29` (latest upstream release) using `finalAttrs` pattern
- Add `doCheck = false` (no unit tests; all testing is NixOS VM-based)
- Add `passthru.tests`, `passthru.updateScript`, `changelog` URL
- Update description to mention Prometheus Alertmanager support

### Module bug fixes

- `ntfyBAuthPass`: type was `path` with `default = null` — crashes at eval time
- `bauthPass`: required with no default — made the module unusable without auth
- `bauthUser`: defaulted to `"admin"`, silently forcing auth even when not configured
- `BAUTH_USER` env var was always set, even when auth was not configured
- `systemd-creds` command substitution was unquoted — passwords with spaces would break

### Module improvements

- New options: `markdown`, `port`, `address` (was hardcoded to upstream defaults)
- Default listen address changed to `127.0.0.1` (was `0.0.0.0` upstream — safer default for a NixOS module)
- Eval-time assertions for mismatched auth pairs (`bauthUser`/`bauthPass`, `ntfyBAuthUser`/`ntfyBAuthPass`)
- `network-online.target` ordering, `Restart=always`, `RestartSec=5`
- Hardening aligned with `alertmanager-ntfy` module: `AmbientCapabilities`, `NoNewPrivileges`, `ProtectSystem=strict`, `PrivateTmp`, `RemoveIPC`, `RestrictSUIDSGID`, `DevicePolicy=closed`, `~@resources` syscall filter

### NixOS test

Adds `nixos/tests/grafana-to-ntfy.nix` with three subtests:
1. Health endpoint returns 200
2. Alertmanager → grafana-to-ntfy → ntfy (via `POST /api/v2/alerts`)
3. Grafana → grafana-to-ntfy → ntfy (via Grafana's receiver test API)

Both alert paths validate title, tags, and status fields on the resulting ntfy notifications.

### Updates since initial review

- Applied `nixfmt` (`Lint / treefmt` is now green, per @adamcstephens)
- Bumped `2026.3.15` → `2026.4.29`: upstream security advisory updates only, no code changes (`rustls-webpki` 0.103.10 → 0.103.13 fixing GHSA-82j2-j2ch-gfr8, `rand` 0.8.5/0.9.2 → 0.8.6/0.9.4 fixing RUSTSEC-2026-0097)

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable:
  - [x] [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) — `nix-build -A nixosTests.grafana-to-ntfy` passes (26s)
  - [x] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) — linked via `passthru.tests`
  - [x] NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the package
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/503343
base-commit: 4ac66aa843fa8c05b5e0857e781e83177da9f929
