From: "dilan-pauli" <dilan-pauli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zeroclaw: enable channel-matrix feature by default
Date: Sun, 11 Oct 2026 07:20:48 +0000
Message-ID: <572726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572726
X-GitHub-Login: dilan-pauli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Upstream ZeroClaw designates `channel-matrix` under `dist_extra_features` in `Cargo.toml` as an intended feature for distribution artifacts. Currently, `zeroclaw` in nixpkgs is built without this feature, resulting in `🚫 Matrix (configured, not compiled)` when users configure a Matrix channel.

This change adds a `withMatrix ? true` option and appends `--features zeroclawlabs/channel-matrix` to `cargoBuildFlags` by default, while allowing users who prefer a minimal build to disable it with `zeroclaw.override { withMatrix = false; }`.

###### Things done
- [x] Tested whether package evaluates cleanly (`nix-instantiate . -A zeroclaw`)
- [x] Tested that `zeroclaw.override { withMatrix = false; }` restores the previous derivation
- [x] Verified code adheres to Nixpkgs contributing conventions

cc maintainers: @drupol @nixosclaw

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572726
base-commit: 6dd3a172f1eb48d8af56118ac93f938c9683e1b8
