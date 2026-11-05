From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: 2.2.5 fails to build
Date: Thu, 05 Nov 2026 22:07:34 +0000
Message-ID: <583797.c6670797764@nixpkgs.nixlore.dev>
In-Reply-To: <583797@nixpkgs.nixlore.dev>
References: <583797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/583797#issuecomment-6670797764
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed in #582675 (c399e1b7fb90). The `opencode-node_modules` FOD had a single `outputHash` for every platform, but the output actually differs between Linux and Darwin. So it now gets a hash per platform:

- Linux: `sha256-prx9dX7kUvs/E3zopkaPk5LXh3xJAy5sZeum/W8L7cA=`
- Darwin: `sha256-dIveiaiPFGSItwLyeMuPDxTE9gpvvnlTCB/+nG24qCc=`

Those are exactly the `got:` hashes from your logs.

Your NixOS system is on 13e53762c5af, which is a few hours older than the merge, and the fix hasn't reached `nixos-unstable` or `nixpkgs-unstable` yet. It should sort itself out on the next channel bump. If you need it sooner, `nix build github:NixOS/nixpkgs/master#opencode` should work.
