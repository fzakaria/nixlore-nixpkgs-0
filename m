From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mumble, murmur, mumble_overlay: migrate to pkgs/by-name
Date: Tue, 16 Jun 2026 20:26:26 +0000
Message-ID: <530537.c4723247678@nixpkgs.nixlore.dev>
In-Reply-To: <530537@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537#issuecomment-4723247678
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Quake 3 Arena requires the original pak0.pk3 file, from any legal source of the game.

Agree it's unrelated, but it should really have a `meta.broken` that's conditional on its dependencies being present. I'm assuming this is showing up as an assertion-on-instantiation? Sadly, it seems there's no maintainer to ping:
```
$ nix-instantiate --eval --strict --attr quake3arena.meta.maintainers
[ ]
```
