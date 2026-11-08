From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ceph: 20.2.4 -> 21.2.0
Date: Sun, 08 Nov 2026 03:17:48 +0000
Message-ID: <581408.c6716618253@nixpkgs.nixlore.dev>
In-Reply-To: <581408@nixpkgs.nixlore.dev>
References: <581408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581408#issuecomment-6716618253
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally LGTM, and nicely done on figuring out how to get the upstream CMake config to put the unit files in the right place (it looked kinda scary).

I'm not entirely sure about having the extra ordering (mon -> osd -> everything else), given that Ceph is supposed to be distributed in a way that makes the ordering unnecessary under normal operations (i.e. if other hosts are providing the needed services, potentially after a handoff from the local host).
However I do know the pains of running a single-node "cluster", so in the grand scheme of things, I don't mind the addition.

Please do however add a note to *0003-dbstore-expat.patch* (around line 5-6) that this patch is not suitable for upstreaming in its current state.
There's some bigger issue there that I didn't manage to fully see through, and this is sort of a hotfix to get it working, but by no means does it fix the underlying cause of the problem (which'd be that `${EXPAT_LIBRARIES}` seemingly does not include expat).

I'll be rolling this out to my stuff eventually for wider testing, though that might take a bit still.
