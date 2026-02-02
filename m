From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Mon, 02 Feb 2026 19:13:40 +0000
Message-ID: <471091.c3837125119@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-3837125119
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the reason not to just enable PREEMPT_RT in the default kernels?

https://wiki.archlinux.org/title/Realtime_kernel

It *disables* all preemption modes except realtime and makes some pretty significant changes that have some side effects that may be undesirable (most notably, it turns all spinlocks into mutexes, which _can_ but might not necessarily reduce overall performance, and apparently can sometimes more reliably trigger certain bugs). Also the i915 driver is currently incompatible with PREEMPT_RT for, uh, reasons? I'm currently using an Intel iGPU on the 6.6 RT kernel and have not experienced any issues so IDK what that's about.
