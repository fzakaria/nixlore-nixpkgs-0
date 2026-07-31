From: "dhogenson" <dhogenson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] obscura: fix --version reporting 0.1.0 instead of the packaged release
Date: Fri, 31 Jul 2026 17:57:02 +0000
Message-ID: <547852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547852
X-GitHub-Login: dhogenson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`obscura --version` reported `0.1.0` even though the package builds the
`v0.1.10` tag.

Upstream never bumps the workspace `Cargo.toml` version per release (it is
still `0.1.0` at the `v0.1.10` tag). The version the CLI prints comes from
`OBSCURA_BUILD_VERSION`, which `crates/obscura-cli/build.rs` computes from:

1. the `OBSCURA_VERSION` env var,
2. the git tag, but only on GitHub Actions (`GITHUB_REF_TYPE`/`GITHUB_REF`),
3. otherwise `CARGO_PKG_VERSION` the stale `0.1.0`.

Since none of the GitHub env vars exist in the Nix sandbox, the build always
fell back to `CARGO_PKG_VERSION`, so the binary reported `0.1.0`.

This sets `OBSCURA_VERSION = version` in the build environment the override
mechanism upstream's `build.rs` was designed for so `--version` matches the
packaged release and stays in sync when `nix-update-script` bumps the version.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See `Nix sandboxing`)
  - [ ] `sandbox = true`
- Tested, as applicable:
  - [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` (nixpkgs-review PR nixpkgs/pr/...)
  - [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
  - [x] `obscura --version` now prints `obscura 0.1.10`
  - [x] Smoke-tested fetch: `obscura fetch https://example.com --dump text`, `--dump original`, and `--eval "1+1"` on a `data:` URL all work
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547852
base-commit: e8e1bac8bf370953f21f73b02ed11b12c4da9ded
