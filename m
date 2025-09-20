From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: `nix store optimise` breaks wine
Date: Sat, 20 Sep 2025 16:51:06 +0000
Message-ID: <444543.c3315101390@nixpkgs.nixlore.dev>
In-Reply-To: <444543@nixpkgs.nixlore.dev>
References: <444543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444543#issuecomment-3315101390
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, that's an interesting find!

Link to the mailing list message on wine-devel: https://list.winehq.org/mailman3/hyperkitty/list/wine-devel@winehq.org/thread/YOWLPQOIO5FMLGO53YI7FCCQHKIB2LPR/

Has anyone else repro'd this to confirm? You need to confirm a path does work before optimizing and then breaks after.

IMO this is a Wine bug, though Nix devs should be made aware of it. If Wine is going to use identical placeholder files as markers to hold info in the path names, then they can't complain if the identical files are deduped by the file system with the path names intact.

From the description it might be the cause of Wine 'flakiness' on NixOS so I can see how the bug may have existed for a while.
