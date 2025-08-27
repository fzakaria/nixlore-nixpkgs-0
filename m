From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kernel updates for 2025-08-20
Date: Wed, 27 Aug 2025 13:21:22 +0000
Message-ID: <435344.c3228189869@nixpkgs.nixlore.dev>
In-Reply-To: <435344@nixpkgs.nixlore.dev>
References: <435344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435344#issuecomment-3228189869
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether we are likely to hit the following crash in the wild with 6.12.43: https://lore.kernel.org/regressions/20250825152725.43133-1-zcgao@amazon.com/

The [rationale](https://github.com/torvalds/linux/commit/04a2c4b4511d186b0fce685da21085a5d4acd370) given for the offending change mentions that systemd (since 240) will routinely set such a high fd limit that this check would be triggered which should lead to a crash on LTS 6.12.43 due to the bad backport.

Edit: Okay, so if I read this right nothing should happen just because systemd sets `nr_open` to such a high value, but this crash would happen if any program tries to `dup2` above nr_open (like the unshare selftest).
