From: "DisguisedPigeon" <DisguisedPigeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Swap: Ensure directory existence before creating swapfile with dd
Date: Mon, 20 Oct 2025 16:54:59 +0000
Message-ID: <439965.c3422963214@nixpkgs.nixlore.dev>
In-Reply-To: <439965@nixpkgs.nixlore.dev>
References: <439965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439965#issuecomment-3422963214
X-GitHub-Login: DisguisedPigeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, so a merge conflict appeared and it would be straight-forward to fix. From what I've seen about the alternate fix, `systemd-mkswap@.service`, which is called by the `x-systemd.mkswap` option, executes a general `mkfs` file that would make the btrfs optimization impossible.

The fix on my config was just moving the swap to `/swapfile` instead of the wiki-proposed `/var/lib/swapfile`. Still, this looks like a preventable footgun that, if fixed, makes the option work more predictably.

If you think the contribution is unneeded I'd vouch for closing the PR and I'll propose a change on the wiki article instead.
