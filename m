From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Sun, 14 Sep 2025 06:09:46 +0000
Message-ID: <438765.c3289254297@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3289254297
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if the caching might be premature/mistake, as now people won't build locally and thus won't be alerted in advance that they're running a kernel affected by this bug.

I think caching made sense:

- Unless you pay close attention, you end up stuck using the last nixpkgs commit for which there was a cached tailscale, *which already had a broken kernel*. Noticing the inability to build tailscale locally is one thing, noticing that the previous cached tailscale can't be rebuilt without downgrading the kernel first is a lot harder.
- People will likely struggle to update the kernel without a cached tailscale or checkPhase disabled in nixpkgs (like #442489 would have done). Cached tailscale gets them out of the catch-22 of having to update their system to get a kernel they can build tailscale from.
- Although I'm reasonably sure the code caught by the test is part of tailscale (not test-only code), I have yet to see anyone mention tailscale having been noticeably broken by all this (unblocking upgrades of the rest of the system seems more important than avoiding this tailscale issue)

(Assuming I can trust kernel commit messages, the problematic commit was [ff7ec8dc1b646296f8d94c39339e8d3833d16c05](https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=ff7ec8dc1b646296f8d94c39339e8d3833d16c05) upstream, which was in was in 6.16.1 and 6.12.42, picked up by nixpkgs in #434003 / #434025 in mid-August: personally I had updated as far as NixOS 25.05 commit 84c26d62ce9e15489c63b83fc44e6eb62705d2c9 (kernel 6.16.3) before hitting this issue. So it looks like about a 2 week window between NixOS (stable) first picking up a kernel with the bug and something triggering a tailscale rebuild on a builder running a kernel with the bug: that seems large enough users would get stuck there, not before the first affected kernel. More so since if they'd previously updated from before the first affected kernel to somewhere in the affected range they'd *succeed* (building tailscale locally using the previous kernel) and then be similarly stuck there.)

I'd argue with fixed kernels and cached tailscale in current nixpkgs this issue can be closed: affected users should and now can update (and should reboot after updating the kernel but that's a good idea anyway after any kernel update).
