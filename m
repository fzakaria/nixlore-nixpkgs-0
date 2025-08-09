From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nixos-generate-config` on unstable generates the wrong `system.stateVersion` to not invite random breaking changes
Date: Sat, 09 Aug 2025 13:14:36 +0000
Message-ID: <432257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432257
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is perhaps a meta-issue that `system.stateVersion` is busted *in general*, which is well-known folk knowledge (but possibly not written down). However, it's *very* broken that `nixos-generate-config` uses `config.system.nixos.release` as the default `system.stateVersion` on `nixos-unstable`: during the unstable period, people are allowed to do conditionals on the *current unstable* NixOS release to move a directory or so.

Thus, the `stateVersion` should default to the *current stable* (not the previous version, current stable), even on unstable n+1. I dunno if we have the info in-tree and [release process to allow for this](https://nixos.github.io/release-wiki/Branch-Off.html), which is why I am filing a bug.

https://github.com/nixos/nixpkgs/blob/b05541933def8314368712dd1cff27449e8d6e58/nixos/modules/installer/tools/tools.nix#L209-L210

---
GitHub: https://github.com/NixOS/nixpkgs/issues/432257
