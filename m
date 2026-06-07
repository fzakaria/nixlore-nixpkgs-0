From: "jacobmichels" <jacobmichels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tailscale: order tailscaled after network-online.target
Date: Sun, 07 Jun 2026 06:06:49 +0000
Message-ID: <529035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529035
X-GitHub-Login: jacobmichels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is almost entirely AI generated (opus 4.8), but I have thoroughly reviewed the entirety of it with my own eyes and I vouch for it.

---

## Description of changes

Resolves #527403

`tailscaled` previously had only an `after` edge on `NetworkManager-wait-online.service`, gated to NetworkManager setups. **That edge is kept** — it exists to stop an `nm-online` hang from killing `nixos-rebuild` when NetworkManager is restarted during activation (#180175, PR #344678).

The problem this PR fixes is separate: a systemd `After=` edge is inert at boot unless the named unit is pulled into the same transaction, which it wasn't here, so `tailscaled` could start before connectivity was established. With MagicDNS enabled, `tailscaled` then claims DNS — pointing resolution at `100.100.100.100` — while it can't yet reach the control plane or forward upstream queries, breaking public DNS until it happens to reconnect (which doesn't reliably self-heal, see [tailscale/tailscale#4254](https://github.com/tailscale/tailscale/issues/4254)).

This **additionally** orders `tailscaled` against `network-online.target` with both `wants` and `after`:
- `wants` pulls the barrier into `tailscaled`'s transaction so the ordering actually takes effect.
- `network-online.target` is backend-agnostic (NetworkManager, networkd, dhcpcd), which also fixes the previously unguarded non-NetworkManager case.

The existing NetworkManager-wait-online edge is left intact so the #180175 activation fix is preserved; this PR is purely additive. See #527403 for the full root-cause analysis.

Resulting `after` lists (verified by evaluating the module):
- NetworkManager: `[ "NetworkManager-wait-online.service" "network-online.target" ]`
- other backends: `[ "network-online.target" ]`

### Note on the boot-delay tradeoff

This now pulls `network-online.target` into the boot transaction whenever `services.tailscale.enable` is set (previously the `after`-only edge pulled it in for no one). That means `*-wait-online.service` runs at boot and can add delay on slow/flaky links. This is opt-in behind the tailscale module and justified for a VPN daemon that needs the network, but flagging it for reviewer awareness.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
- [ ] (NixOS) Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Module evaluates correctly for both NetworkManager and non-NetworkManager configurations.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/529035
base-commit: f571697884e6b9e7777f29f71f7b81fab8499981
