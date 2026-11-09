From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Mon, 09 Nov 2026 13:59:44 +0000
Message-ID: <574160.c6741887059@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6741887059
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't just about lix I suppose? I use normal nix and also got tripped by this by doing normal

`nixos-rebuild --target-host ssh-ng://xx@host` (ssh-ng gave nice copy progress that's why I tried)

error: cannot add path '....' because it lacks a signature by a trusted key

The error is very misleading since xx is in remote's trusted user. It'd be nice to include this first even before removing support for nix-copy-closure? Otherwise, we shall just disable the ssh-ng use case until nix-copy-closure fully dropped?
