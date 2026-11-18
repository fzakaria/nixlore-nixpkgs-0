From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tailscale: wait for control server before autoconnect exits
Date: Wed, 18 Nov 2026 07:33:44 +0000
Message-ID: <589795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589795
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves #589474

## Problem

Autoconnect can exit before the control server has accepted the node.
The node then stays logged out until someone runs `tailscale up` by hand.

How it happens:

1. tailscaled starts with a netmap cached on disk and reports `Running` at once, before it has contacted the control server.
2. Autoconnect sees `Running` and exits.
3. The control server asks the node to log in again, e.g. because it was an ephemeral node and was removed while the host was off.
4. tailscaled stays in `Running` with `AuthURL` set. Nobody sends the auth key.

## Fix

Autoconnect now reads `tailscale status --json` and decides like this:

| Status | Action |
|---|---|
| `AuthURL` set | Treat as `NeedsLogin`: send the auth key. |
| `Running`, `Self.Online` false | Running from the cache: tell systemd it is ready, keep watching. |
| `Running`, `Self.Online` true | Done, as before. |

`Self.Online` is true only while a live map poll to the control server exists (`health.GetInPollNetMap()` in `ipn/ipnlocal/local.go`).

## Behaviour change

On a boot without network, or with the control server unreachable:

- **Before:** the unit exited at once on the cached `Running`.
- **After:** the unit still reports ready at once, so units ordered after it do not wait longer (the concern of #566155). It then stays active and polls `tailscale status` every 0.5 s until the control server answers. If the control server never answers, the unit stays active for as long as tailscaled runs.

## Related

If `extraUpFlags` leaves out a non-default pref (e.g. `--accept-dns=false` from `extraSetFlags`), the `tailscale up` that this PR now triggers fails with "requires mentioning all non-default flags" (#509367). #589794 fixes that.

The code change was drafted with Claude Code (claude-opus-5-5) and reviewed and tested by me.


## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. (none exist for tailscale; they would need a control server)
  - [x] Tested on a NixOS host (tailscale 1.104.6): node removed from the tailnet while tailscaled was stopped, netmap cache present; after start, autoconnect sends the auth key and the node is back online.
  - [x] Tested on a NixOS host: start with control unreachable (outbound connections blocked) and the node removed; autoconnect reports ready at once, then sends the auth key and finishes once the network is back.
- [NixOS Release Notes]
  - [ ] Module update: when the change is significant.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589795
base-commit: 2fd5856b858f21fe640cc01245bc5048bc9aa9fe
