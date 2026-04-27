From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 27 Apr 2026 21:39:15 +0000
Message-ID: <471091.c4330616895@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-4330616895
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I've seen however for targets like this is people building their own kernel config. Not only because companies can usually afford the build capacity, it's also to have a minimal kernel config rather than a distro kernel with support for as much drivers and features as possible which also potentially increases the attack surface. A trimmed down kernel also means significantly reduced build-time.

That is a good argument not to provide any pre-exposed attributes for minimal kernel configs. Which also I'm not advocating for (you are right, if you need it, likely you know how to customize to that degree already).

However, both for the experimental flight control system as well as for LinuxCNC a full distro kernel is exactly right, just with the PREEMPT_RT config enabled. Same goes on for audio workstation stuff. And exactly this full distro kernel is, what takes the most time to compile. That's why I'm advocating to have the full distro kernel both without, but also with PREEMPT_RT pre-built and served via https://cache.nixos.org .

> That's still possible, of course (linuxKernel.manualConfig e.g.).

I see no reason why that is exclusive to manualConfig, and in fact I believe the higher level abstraction in `kernel/generic.nix` (in particular with `structuredExtraConfig`) is actually better than `manualConfig`. 

> I feel that. I've started building a thing with a colleague that aims to give a better nixpkgs integration for doing that that will hopefully be published soonish with the goal of making this part easier. Open to revisit our options at that time.

Great!
