From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix build by reviving Firefox 140
Date: Thu, 08 Oct 2026 19:52:45 +0000
Message-ID: <569006.c6067867566@nixpkgs.nixlore.dev>
In-Reply-To: <569006@nixpkgs.nixlore.dev>
References: <569006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569006#issuecomment-6067867566
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think everything relevant has been said, and there is no easy solution here. As the primary maintainer I want neither to update to an in-development version at this time, nor to package a zotero binary release (I rewrote the packaging to build it from source). This leaves us with Firefox 140 for now, either built from source or as a binary download. The source-built variant (this PR) is easy from a code perspective and generally preferable, however once it has to be marked as insecure, Hydra won't build it for us, and I don't want to require users of zotero to build Firefox from source. Hence my plan would be to use the binary variant of Firefox 140 for the foreseeable future. I will do a PR adopting this approach in the coming days.

Edit: or is this a suitable situation to request an exception so Hydra is building Firefox 140 even though it is deemed insecure in a couple of days? @mweinelt

I'm still kinda sad that @mweinelt didn't merge this PR a week ago already, leading to a week-long breakage of the zotero package, amassing over 50 thumbs-up at the linked issue so far. This PR is still working and can be merged right now to unblock zotero in the meantime.
