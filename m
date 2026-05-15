From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/tinc: chown the network state directory itself
Date: Fri, 15 May 2026 15:56:03 +0000
Message-ID: <520533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520533
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## What this fixes

The current preStart chowns \`/etc/tinc/<network>/hosts\` and \`/etc/tinc/<network>/invitations\` to \`tinc-<network>\`, but leaves \`/etc/tinc/<network>/\` itself owned by whoever happened to create it (often root, or on long-lived systems a stale numeric UID from before a user rename).

This was fine while tinc 1.0 / pre-1.1 only *read* its configuration from there. But tinc 1.1+ (and the Rust rewrite [tincr](https://github.com/Mic92/tincr)) writes a per-peer address bootstrap cache into a subdirectory:

- tinc 1.1pre18 writes \`/etc/tinc/<network>/<peer>\` files with a \`Last address = ...\` line, used by \`AutoConnect = yes\` as a hint when retrying outgoing connections to peers it has no live meta-connection to.
- tincr writes \`/etc/tinc/<network>/addrcache/<peer>\` files for the same purpose.

In both cases the daemon (running as \`tinc-<network>\`) needs write access to the network directory itself to create the cache file / subdirectory. When the parent dir is owned by another UID, the save fails. Visible failure mode:

- tincr logs at debug level: \`address cache save failed: Permission denied (os error 13)\`
- tinc 1.1pre18 silently swallows the error.

In both cases the bootstrap cache stays empty, so on subsequent retries the daemon falls back to DNS / configured \`Address\` entries instead of the last-known IP. Hosts that rely on the cache to reconnect after their static address has rotated (e.g. behind dynamic DNS) take longer to recover, and on a node like mine that talks to ~30 peers it produced a steady stream of \"Could not set up a meta connection to <peer>\" log noise.

## The fix

Two-line addition to the existing preStart: \`mkdir -p\` and \`chown\` the network directory itself before the existing \`hosts/\` and \`invitations/\` blocks. Same pattern as those, just one level up.

\`\`\`nix
mkdir -p /etc/tinc/\${network}
chown tinc-\${network} /etc/tinc/\${network}
\`\`\`

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] (NixOS only) Tested via NixOS test: \`nixos/tests/tinc\` exercises the happy path and is unaffected.
- [x] (NixOS only) Verified the fix on a host where the network dir was owned by a stale UID — the daemon now successfully writes its bootstrap cache and the \`Permission denied\` debug-log noise is gone.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

PR created by Opus 4.7

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520533
base-commit: a3a744eacd0daa46e28f61e511ddf6b40c087b68
