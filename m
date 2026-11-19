From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: improve forceImportRoot docs
Date: Thu, 19 Nov 2026 04:18:40 +0000
Message-ID: <590151.c6999550991@nixpkgs.nixlore.dev>
In-Reply-To: <590151@nixpkgs.nixlore.dev>
References: <590151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590151#issuecomment-6999550991
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This makes the option docs far too verbose.

The point is to describe what the NixOS option does. It took me half an hour to really figure out what it does and what ZFS's idea is here; I shouldn't have to, and writing a couple sentences will save many other people this time. The wiki is not the place to document NixOS options; it inevitably gets out of date, which is why option descriptions are better.

Saying "it passes `-f`" is clearly not enough, as the `zpool-import` man page only describes what it does, not in which situation one would need it.

If there's a clear upstream explanation that explains the same thing, we can refer to that instead (please post a link).

> Almost no one should really be enabling this option, instead they should be (as already in the doc) using `zfs_force=1` to temporarily enable it on an as-needed basis.

There are people with swathes of servers for whom the declarative point of NixOS is that they do not need to press buttons on as-needed basis. Other file systems don't require you to do this extra dance on shutdown, so it makes sense that NixOS allows to declare it away.

---

Anyway, I have removed the block about in which situations one might want to use this (even though I think people would be abel to make better decisions with it).
