From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapper: fix path of btrfs program
Date: Wed, 18 Nov 2026 01:50:08 +0000
Message-ID: <589454.c6966562938@nixpkgs.nixlore.dev>
In-Reply-To: <589454@nixpkgs.nixlore.dev>
References: <589454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589454#issuecomment-6966562938
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting there's an issue.

Narrowly speaking, this PR is correct because it fixes _this specific flow_. But the issue is wider: I see other tools listed in configure.ac that also fall back to /usr/bin, e.g. for LVM or ssh/scp. **These will need similar treatment.**

On a relevant note, I would also discourage from using the unit files included with the package. Ideally, we would instead expand the existing snapper module to add the missing snapper-backup.service support (other services seem already covered).

We could even add a NixOS test to cover this scenario (backing up locally and remotely). Let me know what you think.

---

While at it, could you please clean up the PR description from the wall of text that is quite hard to understand (all of this text for a single line of change...) Same for the commit message, especially where claims are made that are not true, e.g. `DIFFBIN` and `RMBIN` are mentioned while they don't seem to exist in the upstream code.
