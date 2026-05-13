From: "rachyandco" <rachyandco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nym-wg-go: init at 1.29.3
Date: Wed, 13 May 2026 21:05:14 +0000
Message-ID: <519916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519916
X-GitHub-Login: rachyandco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initial packaging of `nym-wg-go`, the Go-based WireGuard userspace
library (`libwg`) used by NymVPN clients. Built as a C static archive
that exposes ~13 C-exported functions consumed by the Rust `nym-wg-go`
FFI crate in the upstream `nym-vpn-core` workspace.

This package is a prerequisite for the forthcoming `nym-vpn` (daemon +
CLI) and `nym-vpn-app` (Tauri GUI) packages.

Source: https://github.com/nymtech/nym-vpn-client/tree/nym-vpn-core-v1.29.3/wireguard/libwg

Output layout (chosen to be Nix-idiomatic rather than mirroring upstream's
`build/lib/$TARGET/` layout):
- `$out/lib/libwg.a`
- `$out/include/libwg.h`

The future `nym-vpn` derivation will arrange these into the path expected
by upstream's `build.rs` via a `preBuild` hook setting `BUILD_TOP`.

This PR now also contains the `maintainers: add rachyandco` commit
(cherry-picked from the now-closed #519908 per @GraysonTinker's review).

Disclosure: I work for Nym Technologies; this packaging is offered as a
community contribution.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/519916
base-commit: 62b115397ad52504108116da8e005821e4632185
