From: "alexmcgil" <alexmcgil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amnezia-vpn: 5.0.3.0 -> 5.1.0.6
Date: Wed, 11 Nov 2026 21:42:17 +0000
Message-ID: <586919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586919
X-GitHub-Login: alexmcgil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Update AmneziaVPN to the 5.1.0.6 upstream release.

Upstream now requires Qt HttpServer and `libagw` 1.0.8. Build `libagw` from its tagged source and link it into the client in place of Conan's package.

This supersedes the pending 5.0.4.2 update in #565852.

## Checks

- `nix-build -A amnezia-vpn --no-out-link` — passed on x86_64-linux.
- `go test ./...` for `libagw` 1.0.8 — passed.
- `git diff --check` — passed.

A live VPN connection was not tested.


## Draft: live protocol-switching regression

A NixOS user reproduced a GUI hang when switching between Xray and AmneziaWG on 5.1.0.6; the same workflow works on 5.0.3.0. The client log repeatedly reports `undecodable list` while fetching AGW proxy endpoints. The PEM files in this package have a trailing newline, and a direct decryption check against the live endpoint list fails with that newline but succeeds without it. This matches the separate, maintainer-approved fix in #585071.

Keeping this PR in draft until the key fix is included and the Xray ↔ AmneziaWG workflow is retested live.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586919
base-commit: e6607c5f658d322a6d0628b577aab6822ad2c097
