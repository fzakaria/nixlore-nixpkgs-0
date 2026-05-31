From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 260.1 -> 260.2
Date: Sun, 31 May 2026 08:49:08 +0000
Message-ID: <524791.c4586216701@nixpkgs.nixlore.dev>
In-Reply-To: <524791@nixpkgs.nixlore.dev>
References: <524791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524791#issuecomment-4586216701
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We need to remove the patch that was recently added #523026
> 
> It's included in 260.2

Pushed a commit to remove that patch. Also rebased on latest staging to get the commit that fixes the ZFS tests. There is still a similar issue with the clevis ZFS tests that hasn't been fixed yet, I'll see if I can put up a PR for that later.

I cherry-picked the commits on to master and ran `systemd.tests` overnight, the only failures were tests already broken on hydra, and the clevis ZFS tests (broken because we don't force import anymore, trivial fix).
