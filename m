From: "brett" <brett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nmtrust: 0.1.1 -> 0.2.0
Date: Wed, 12 Aug 2026 05:23:44 +0000
Message-ID: <551739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551739
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module and trust-evaluation fixes.

**Fixes**

- A `"foo.timer"` entry bound `foo.service` and left the timer firing in every trust state. Entries now route to the systemd option set that owns their unit type (`.timer` → `timers`, `.socket` → `sockets`, `.path` → `paths`), and unbindable types are rejected at evaluation time.
- `wantedBy` is now forced. A unit that declared its own `wantedBy` elsewhere stayed needed in every trust state, so `StopWhenUnneeded` never fired and the binding was a silent no-op.
- Loopback is ignored when evaluating trust. NetworkManager manages `lo`, so it was active on every boot and never trusted, putting every host in the mixed branch — which `mixedPolicy = "untrusted"` resolves to untrusted. The trusted state was therefore unreachable and trusted-bound units never ran.
- Trust targets are started with `--no-block`. `systemctl start` waits for the whole transaction, so a bound backup or VPN held `nmtrust-apply`/`nmtrust-eval` open for its entire runtime and stalled `nixos-rebuild` with no error — both are `Type=oneshot`, whose `TimeoutStartSec` defaults to infinity.
- The NetworkManager dispatcher reports scheduling failures instead of discarding all stderr.

**New**

- Units can be bound to any trust state through a `states` list, not just the trusted one, so a unit can run precisely when the network is *not* trusted — a VPN, or a stricter resolver. `allowOffline` is kept as sugar and unioned with it, so existing configurations are unchanged.
- `evalFailurePolicy = "offline"` is rejected alongside untrusted-bound units, since it would stop a VPN while still on a hostile network.

Backward-incompatible changes are documented in the 26.11 release notes.

Changelog: https://github.com/brett/nmtrust-nix/releases/tag/v0.2.0

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests] — `nixosTests.nmtrust`
  - [x] [Package tests] at `passthru.tests`

Claude Code (Claude Opus 5) was used for:
- Drafting the PR message
- Reviewing code changes for security and correctness
- Assisting in testing

---
GitHub: https://github.com/NixOS/nixpkgs/pull/551739
base-commit: 7b2744dc5d2c68697b6439c8962029282e7c714e
