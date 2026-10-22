From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 22 Oct 2026 18:21:55 +0000
Message-ID: <576414.c6348070843@nixpkgs.nixlore.dev>
In-Reply-To: <576414@nixpkgs.nixlore.dev>
References: <576414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576414#issuecomment-6348070843
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, the build succeeds just fine with those two files modified.
Note that removing a license header is technically illegal, however the "software" in question here (the two autogen.sh files) does not meet the requirements for copyright as it does not meet the threshold of originality.
Removing all comments¹ seemed easier to me than duplicating the shebang which I'd very much like to not hardcode (even though it's patched later on anyway).

All that said, the only related thing I found was a bump from Cmake 4.4.3 to 4.4.4 (don't quote me on the version numbers) but I can neither confirm nor deny that it is in fact the root cause.
If whatever changed from fe13242281a67641c0102cdb1087f0ebe586c7df to 09063bd1f2b36fd9fd793c36dfade7bd40a93dfc could arguably be made to not break the build, that'd be great.
On the other hand I think that the broken shebang is actually worth fixing in general, though that should ideally be carried upstream.
So I'd be okay with carrying a patch (note: a patch, not just a sed snippet) in nixpkgs to move that shebang if at the same time someone hands upstream that same patch.

That is, if upstream doesn't have such a fix yet and/or there doesn't exist a similar patch elsewhere (think AUR and friends).

¹: empty lines are not removed so that may be a concern
