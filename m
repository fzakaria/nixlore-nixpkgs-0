From: "c4i0b" <c4i0b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] topmatic: init at 1.2.0
Date: Sun, 08 Nov 2026 01:55:33 +0000
Message-ID: <584790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584790
X-GitHub-Login: c4i0b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Adds **topmatic**, a Rust CLI that turns [topgrade](https://github.com/topgrade-rs/topgrade) into scheduled, user-level update jobs managed through the systemd user manager (no root required).

- Scheduled execution of topgrade via systemd user services and timers
- Self-managed user units under `~/.config/systemd/user/`, config in `~/.config/topmatic/`
- Reconciliation and diagnosis commands (`topmatic sync`, `topmatic doctor`)

## Packaging

- `rustPlatform.buildRustPackage` from the GitHub release tag `v1.2.0`, using the upstream-committed `Cargo.lock`
- `topgrade` as runtime dependency, wired via `makeWrapper` so the binary and the user units it spawns find it in `PATH`
- `passthru.updateScript = nix-update-script` for automated updates
- Linux-only (`systemd --user` is a hard runtime requirement)

## Testing

- Built the exact PR expression via `callPackage` against pinned `nixos-unstable` (topgrade 17.15.0 from cache): `nix-build`, full offline test suite in `checkPhase`, binary smoke-tested (`--version`, `--help`)
- `nix-shell --pure -p (callPackage ./package.nix {})`: in a clean environment the binary resolves from the store and runs
- `topmatic doctor` under `env -i` (minimal PATH): the wrapper correctly resolves the packaged `topgrade 17.15.0`; the only reported failures are the absent systemd user session in the test container (expected off NixOS)
- Note: at current master HEAD, `topgrade` itself is not yet on `cache.nixos.org` and its local build fails in `aws-lc-sys` (`AWS_LC_SYS_USE_SYSTEM=1` without a system AWS-LC), which is why the pinned-unstable validation was used; the topmatic derivation itself is identical either way

Upstream: https://github.com/c4i0b/topmatic
Release: https://github.com/c4i0b/topmatic/releases/tag/v1.2.0

---

Things done:

- [x] Tested basic functionality of all binary files (usually in `./result/bin/`) — `topmatic --version`, `--help`, `doctor`
- [x] Built the package expression from this PR (`callPackage` against pinned `nixos-unstable` due to the `topgrade`/`aws-lc-sys` breakage at master HEAD, noted above)
- [x] Verified the runtime dependency wiring: the wrapped binary resolves the packaged `topgrade` under a minimal environment (`env -i`)
- [x] `nix-shell -p topmatic` semantics validated in a pure shell against the PR expression (`nix-shell --pure -p (callPackage ./package.nix {})`): binary resolves from the store and runs; literal channel invocation pending merge
- [ ] (Package updates) Edited `version`/`hash` with `nix-shell maintainers/scripts/update.nix` — N/A, new package
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) conventions (`pkgs/by-name`, SRI hashes, `nixfmt-rfc-style` formatting, commit message format, `__structuredAttrs`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584790
base-commit: b7544f4f032d3b53f8658575a5ec1a9974d8079b
