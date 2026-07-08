From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] update netbird server modules
Date: Wed, 08 Jul 2026 09:56:27 +0000
Message-ID: <487367.r4652840172@nixpkgs.nixlore.dev>
In-Reply-To: <487367@nixpkgs.nixlore.dev>
References: <487367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487367#pullrequestreview-4652840172
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for putting this together — the native relay and embedded IdP are exactly what a self-hosted NetBird needs (no external IdP, no coturn), and it's great to have server-side tests to go with them. I've been running this module for my small home-network since last weekend, rebased onto `release-26.05` and with netbird bumped to 0.74.2; the module works unchanged against that newer binary (management.json keys and CLI flags are unchanged from 0.69), which is a good forward-compat signal. The rebased branch is here: <https://github.com/RafaelKr/nixpkgs/tree/nixos-26.05-netbird> — each point below is already implemented as a commit there, so feel free to cherry-pick.

A few things worth addressing before merge:

- **Functional bug:** the embedded-IdP owner is seeded with an `Owner.Password` field, but netbird only reads `Owner.Hash` (bcrypt) — with `Password` the initial admin cannot log in. This is not version drift: the embedded IdP was introduced in netbird v0.62.0, and its `OwnerConfig` has had `Hash` (never `Password`) from that first release through the current v0.74.2. Same key in the `server.md` example.
- **Invalid default secret:** `DataStoreEncryptionKey` defaults to `"very-insecure-key"`, which is not valid base64 — netbird base64-decodes it and `log.Fatalf`s on startup, so any deployment that doesn't override it already fails at runtime. Better to require it (default `null` + assertion), turning that runtime crash into a clear build-time error.
- **Redundant default TURN:** the defaults ship a TURN server plus secret, enabled alongside the now-recommended native relay. @b12f already flagged this (https://github.com/NixOS/nixpkgs/pull/487367#discussion_r3362815793). Emptying `TURNConfig.Turns` and nulling `TURNConfig.Secret` gives relay/no-TURN setups a clean config; coturn is unaffected (it overrides `Turns` via `server.nix`). Note the `Stuns` list should **stay** — STUN is needed for direct P2P even with the relay (the relay ships an embedded STUN on `:3478`, which the default `Stuns` entry targets); only `Turns` is relay-redundant.

Nothing blocking beyond the owner-field bug; the rest is security/UX hardening of the defaults.
