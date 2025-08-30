From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Use full path to mount(8) when remounting FUSE fs
Date: Sat, 30 Aug 2025 19:11:03 +0000
Message-ID: <438670.r3171184070@nixpkgs.nixlore.dev>
In-Reply-To: <438670@nixpkgs.nixlore.dev>
References: <438670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438670#pullrequestreview-3171184070
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The relevant upstream code (hoping GitHub will, for a change, embed it):

https://github.com/ceph/ceph/blob/6744b653da872beef7c3dcfc6333fc182c5fd9fa/src/client/fuse_ll.cc#L1266-L1284

As I often do with Ceph I find myself questioning the way they do things in scripts around the software.
Why is a bit of C code shelling out (and I smell a string splitting issue for paths with spaces or special characters here) instead of invoking the appropriate bit of library code that mount inevitably ends up calling.…

Anyway, given that *mount(1)* plays a very minor role in all of this it's weird to have to pull it in in that specific spot but it does make sense IMHO and I have no objections.
My thoughts writing this response earlier were along the lines of "but isn't it the units' responsibility to pull in their dependencies", but since it is not the unit invoking *mount*, but our FUSE binary it does absolutely make sense.

My only nit-pick here *would* have been that IMHO a *makeWrapper* thingy that appended *util-linux* to the *PATH* could prove more stable since it doesn't touch the source code and has basically the same effect. However we already do the same substitution for the rest of the code, so that's a thumbs up from me – provided the tests pass, and IIRC we have no CephFS or FUSE tests at the moment (#420491), so if you can confirm that this change works for you, I'm fine with it (my build server is currently busy building three other versions of ceph >.<).

(as an aside, wouldn't a *.mount* unit as a user or system unit work better for your use-case, completely independent of this issue, we should fix this issue, just curious)

Reviewed-by: benaryorg <benaryorg@users.noreply.github.com>
