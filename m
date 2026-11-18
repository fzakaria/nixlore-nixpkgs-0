From: "Zebradil" <Zebradil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tailscale: keep declared prefs when autoconnect logs in again
Date: Wed, 18 Nov 2026 07:33:35 +0000
Message-ID: <589794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589794
X-GitHub-Login: Zebradil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to #509367

## Problem

When a node has to log in again, `tailscaled-autoconnect` can fail.
The node then stays logged out until someone runs `tailscale up` by hand.

A node has to log in again when:

- its key expires
- it is an ephemeral node and was removed
- it was deleted in the admin console

Autoconnect then runs `tailscale up --auth-key … <extraUpFlags>`.
`tailscale up` refuses to run if any pref in tailscaled's state differs from what the command would set:
```
Error: changing settings via 'tailscale up' requires mentioning all
non-default flags. To proceed, either re-run your command with --reset or
```
Such prefs usually come from:

- `extraSetFlags` holding a flag that `up` also accepts (e.g. `--accept-dns=false`) when `extraUpFlags` does not repeat it
- prefs set by hand, e.g. `tailscale set --operator=…` (#509367)

I hit this on an ephemeral node with `extraSetFlags = [ "--accept-dns=false" ]`.
The node was powered off long enough for control to remove it, and it never logged in again.

## Fix

Autoconnect now runs two commands:

1. `tailscale up --reset …`: resets any pref the command does not mention, instead of failing.
2. `tailscale set …` with the same flags as `tailscaled-set`: puts the declared prefs back right away.

Step 2 is needed because `tailscaled-set` may already have run before the login, and then nothing would apply its flags again.
This happens when autoconnect:

- is restarted by hand (#570148)
- reports ready early from a cached netmap (#589795)

Where `tailscale up` works today, nothing changes.
`--reset` has nothing to reset, and the extra `set` applies the same flags `tailscaled-set` applies anyway.

## Alternatives considered

- **Pass `extraSetFlags` to `tailscale up`.** `up` rejects set-only flags such as `--auto-update`, `--webclient` and `--relay-server-port`. The module itself adds `--relay-server-port` when `relayServerPort` is set.
- **Repeat the flags in `extraUpFlags`.** This works for flags `up` accepts, but users have to know about it, and it does not help with prefs set by hand.

## Trade-offs

- Prefs set by hand that the module does not declare are dropped when the node logs in again.
- For a moment between `up` and `set`, prefs are at their defaults (e.g. `--accept-dns` is on).
- If `extraSetFlags` holds an invalid flag, autoconnect now fails too (after logging in), not only `tailscaled-set`.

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
  - [x] Tested on a NixOS host (tailscale 1.104.6): with `extraSetFlags = [ "--accept-dns=false" ]` and the node logged out, autoconnect logs in again and `--accept-dns=false` is restored.
  - [x] Tested on a NixOS host: `tailscaled-set` already ran before the login (cached netmap, control unreachable at start, node deleted in the admin console); after autoconnect logs in, `--accept-dns=false` is still set.
- [NixOS Release Notes]
  - [ ] Module update: when the change is significant. (maybe: undeclared prefs are now dropped at re-login)

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589794
base-commit: 2fd5856b858f21fe640cc01245bc5048bc9aa9fe
