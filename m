From: "EnovaMaker" <EnovaMaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/vanguards: init module
Date: Sun, 06 Sep 2026 15:28:32 +0000
Message-ID: <560578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560578
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Adds `services.vanguards`, a NixOS module for the Tor Project's [vanguards](https://github.com/mikeperry-tor/vanguards)
add-on. It attaches to a running Tor instance's control port and manages the extra guard
layers ("Full Vanguards") that [the Tor specification](https://spec.torproject.org/vanguards-spec/full-vanguards.html)
says `SHOULD` be available for long-lived onion services:

> "Full Vanguards is intended for use by long-lived onion services, which intend to remain
> in operation for longer than one month."

The `vanguards` package has been in nixpkgs since January 2025 (`pkgs/by-name/va/vanguards`),
but no NixOS module for it exists in nixpkgs - `services.tor` runs an onion service that stays
up indefinitely with no way to declare this defense.

## The bad news first, because a module that doesn't say it isn't honest

- **Upstream (mikeperry-tor/vanguards) has not pushed since July 2024.** Its author has not
  responded to [#99](https://github.com/mikeperry-tor/vanguards/issues/99) or
  [#100](https://github.com/mikeperry-tor/vanguards/issues/100), both open since November 2023.
- **There is a documented interaction bug**, [`tpo/core/tor#40892`](https://gitlab.torproject.org/tpo/core/tor/-/issues/40892),
  "Tor 0.4.8.9 broken in combination with vanguards" - the documented workaround is stopping
  `vanguards` and restarting Tor (`systemctl stop vanguards && systemctl restart tor@default`),
  not just restarting `vanguards`. I checked the Tor ChangeLog from 0.4.8.9 through the
  0.4.9.11 nixpkgs currently ships (searched for "40892", "guard", "consensus" and
  "microdesc" across every 0.4.8.x/0.4.9.x entry) and found no fix that addresses this bug -
  that is not proof it still reproduces, but there is no changelog evidence that it doesn't.
- **Whonix has already declared the add-on unmaintained** and closed a mirrored bug
  ([`QubesOS/qubes-issues#8726`](https://github.com/QubesOS/qubes-issues/issues/8726)) on
  2026-05-21 with "Vanguards abandoned upstream (...) No longer relevant. Closing."
- **Tor's own `vanguards-lite`, built into Tor since 0.4.7, already covers short-lived
  services and clients.** This module only matters for the case `vanguards-lite` explicitly
  does not cover: onion services that stay up for more than a month.

None of this makes the module wrong to add - the spec still says `SHOULD`, and there is no
alternative way to get Full Vanguards on the Tor C implementation - but a PR that omitted it
would be misleading about what a `services.vanguards.enable = true;` actually buys someone
today.

## What the module does

- `services.vanguards.enable`, `.package`, `.settings` (free-form INI, matching
  `vanguards`' own `SafeConfigParser`-based config file - see `vanguards-example.conf`
  upstream for the ~30 keys across 5 sections; nothing needs to be set to get sane defaults)
- Runs as `User = "tor"; Group = "tor"` (not `DynamicUser`) - see "How this was tested" below
  for why
- Connects via `--control_socket /run/tor/control`, the same socket
  `services.tor.controlSocket.enable` already creates - no new Tor-side wiring needed beyond
  turning `CookieAuthentication` on (the module does this with `mkDefault`)
- `bindsTo = [ "tor.service" ]`: stops when the Tor instance it is protecting stops, rather
  than idling against a dead control port
- An `assertions` entry requiring `services.tor.controlSocket.enable`, with a message
  explaining why

## How this was tested

A NixOS VM test (`nixos/tests/vanguards.nix`) boots a single machine with `services.tor` (an
onion service, `controlSocket.enable`) and `services.vanguards.enable`, then checks that
`vanguards.service` becomes active, authenticates against the control port (grepping the
journal for vanguards' own success message, `"connected to Tor"`, and asserting the absence
of `"Unable to authenticate"`), and reports its `systemd-analyze security` score.

**The first version of the module used `DynamicUser = true; SupplementaryGroups = [ "tor" ];`.**
It passed those checks - and the rest of the journal, read in full rather than just grepped
for the success line, showed `Errno 13: Permission denied` reading
`/var/lib/tor/cached-microdesc-consensus`. `vanguards` reads Tor's cached consensus directly
off disk to compute guard weights, not only through the control port, and Tor's own
`StateDirectoryMode` is `0700` - group membership authenticates but does not grant that read.
Switching to `User = "tor"; Group = "tor"` (matching how upstream itself assumes vanguards is
deployed, and how Whonix/Qubes run it) fixed this without adding any new access path into
Tor's state directory.

**What the test does not prove:** with only one machine and no directory authority, this
network never produces a real consensus, so guard selection itself is unverified here - the
journal still shows Tor retrying to fetch descriptors (`Errno 2`, not `Errno 13` -
file-not-found, not a permission problem, and expected in an isolated test network). This is
noted directly in `test.nix`. Proving guard selection would need a heavier test with real
directory authorities, the way `nixos/tests/tor.nix` does - out of scope for this PR.

## Why I'm asking for review from @ju1m specifically

You're the listed maintainer for `services.tor`, and this module is a thin companion to it
rather than something that stands alone. If you'd rather have it as
`services.tor.vanguards.*` inside `tor.nix` instead of a sibling module, say so and I'll fold
it in.

---

Disclosure: this module, its NixOS test, and this PR description were drafted with LLM
assistance (Claude Sonnet 5, via Claude Code), in a session I directed and reviewed. I'm
accountable for what's in this PR; where review raises something I haven't already worked
through, I'll say so and go find the answer rather than guess.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560578
base-commit: 9f7403f78bc4af832645bde61f9f96a4b930f524
