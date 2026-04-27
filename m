From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 27 Apr 2026 09:11:42 +0000
Message-ID: <471091.c4325674858@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-4325674858
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To add to that: my personal view is, that for the embedded something something real-time etc. space, elegant declarative kernel and user-space config management is not very well adopted. I see NixOS as quite an attractive contender here. It is already usable, but lowering the barrier to entry for "getting a RT capable OS up and running" is a nice addition.

Agreed.
What I've seen however for targets like this is people building their own kernel config. Not only because companies can usually afford the build capacity, it's also to have a minimal kernel config rather than a distro kernel with support for as much drivers and features as possible which also potentially increases the attack surface. A trimmed down kernel also means significantly reduced build-time.

This kinda matches what you've said yourself in

> In the ELISA Aerospace WG, we are keenly focused on using PREEMPT_RT (again for obvious reasons). Here we have a NixOS based demo setup, which relies on this. (Though admittedly, we are mostly building custom kernels to begin with, so this might not count)

right?

That's still possible, of course (`linuxKernel.manualConfig` e.g.).

> The primary obstacle at the moment is compilation time, and a bit of fiddling with config options which are mutually exclusive with PREEMPT_RT. This should work as a drop-in replacement with current master on x86, for example:

I feel that. I've started building a thing with a colleague that aims to give a better nixpkgs integration for doing that that will hopefully be published soonish with the goal of making this part easier. Open to revisit our options at that time.

> For the time being, I am unlikely to have the time to update this PR. If someone would like to fork my patches, they should feel welcome to do so.

And this is kinda the other problem: we're phasing out other variants right now because they're not really covered by the kernel team and so far nobody has stepped up consistently (point in case, hardened) which is the other reason we're not accepting new variants at the moment.
