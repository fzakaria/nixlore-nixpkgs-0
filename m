From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 19:47:41 +0000
Message-ID: <523349.c4529785086@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4529785086
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LordGrimmauld 

> Would making suid-less umount calling to fusermount3 -u (and thus making the two similar) be a viable (upstream at util-linux) fix

I'm pretty sure they wouldn't accept as it doesn't make any sense from their point of view. If we can use a SUID-enabled `fusermount3`, why can't we do the same with `umount`.

It's really a NixOS-specific issue.

EDIT: After reading a little bit more about util-linux, it looks like some people entertain the idea of dropping the support for non-fuse user mounts in `/etc/fstab`. This would be a significant breaking change but would allow dropping the SUID bit on `mount` and only keeping it on `fusermount`, reducing the attack surface.

Consequently, it would seem plausible that they could also make `umount` not need the SUID bit and defer to `fusermount -u` instead.

So, even though they would probably not care about our specific issue, they might accept a patch making `umount` call a SUID enabled `fusermount -u`.
