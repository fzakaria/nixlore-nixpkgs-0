From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: fix testScript eval for functions without elipsis
Date: Fri, 20 Mar 2026 18:17:30 +0000
Message-ID: <501599.r3983284340@nixpkgs.nixlore.dev>
In-Reply-To: <501599@nixpkgs.nixlore.dev>
References: <501599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501599#pullrequestreview-3983284340
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we do this, I'd much prefer an eval warning for deprecation and a fix in-tree for all affected tests, it's not that many after all:

```
nixos/tests/spire.nix
61:   testScript =
62:     { nodes }:

nixos/tests/nixops/default.nix
59:       testScript =
60:         { nodes }:

nixos/tests/drbd.nix
57:   testScript =
58:     { nodes }:

nixos/tests/rspamd-trainer.nix
139:   testScript =
140:     { nodes }:

nixos/tests/parsedmarc/default.nix
93:     testScript =
94:       { nodes }:
204:       testScript =
205:         { nodes }:

nixos/tests/munge.nix
14:   testScript =
15:     { nodes }:

nixos/tests/discourse.nix
167:   testScript =
168:     { nodes }:

nixos/tests/web-apps/snipe-it.nix
46:   testScript =
47:     { nodes }:

nixos/tests/web-apps/peering-manager.nix
20:   testScript =
21:     { nodes }:
```
