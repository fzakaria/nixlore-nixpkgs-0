From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxKernel.kernels.linux_rt_{5_10, 5_15, 6_1, 6_6): drop; linuxKernel.kernels.linux_rt_{6_12, latest}: init; linuxKernel.kernels.linux_rt_latest: 6.6 -> 6.12
Date: Sun, 26 Apr 2026 18:04:05 +0000
Message-ID: <471091.c4322655803@nixpkgs.nixlore.dev>
In-Reply-To: <471091@nixpkgs.nixlore.dev>
References: <471091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471091#issuecomment-4322655803
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe having access to kernels with PREEMPT_RT is useful. I'm aware of three (admittedly niche) use cases.

- At work, we are currently equipping an aircraft with an experimental flight control system based on Linux. Obviously there is other non-Linux based safety measures, so failure of the Linux system would only ruin a flight experiment, not cause further harm. Still having it work reliably would be good, and reliably here foremost means timely. Thus we use PREEMPT_RT there. This will be on NixOS.
- I'm currently trying to upstream a LinuxCNC module, for which again, having PREEMPT_RT kernel is quite useful (and kind of necessary for serious CNC machining). See #513364 for more detail.
- In the ELISA Aerospace WG, we are keenly focused on using PREEMPT_RT (again for obvious reasons). Here we have a NixOS based demo setup, which relies on this. (Though admittedly, we are mostly building custom kernels to begin with, so this might not count)
- For digital audio workstations (think i.e. what is done in https://github.com/musnix/musnix ) this might be handy as well.


I do agree with @ma27 that drawing a line is not easy. @tmuehlbacher made a sensible suggestion here, IMHO. I whether the kernel is RT capable or not is quite a big change across the board, and its relevant info from the application perspective. It relates not to some arcane peripheral, specific hardware support, anything like that. It relates to a very fundamental requirement for the application workload. That is, what I would use as criterion to draw a line: does a kernel config change fundamentally change the kernel behavior, independent of specific hardware, in a way that applications may depend on it to function properly. If yes, a separate kernel config is warranted IMHO.

To add to that: my personal view is, that for the embedded something something real-time etc. space, elegant declarative kernel and user-space config management is not very well adopted. I see NixOS as quite an attractive contender here. It is already usable, but lowering the barrier to entry for "getting a RT capable OS up and running" is a nice addition.

The primary obstacle at the moment is compilation time, and a bit of fiddling with config options which are mutually exclusive with PREEMPT_RT. This should work as a drop-in replacement with current master on x86, for example:

```nix
  # use RT_PREEMPT kernel
  boot.kernelPatches = [
    {
      name = "enable-PREEMPT_RT-for-LinuxCNC";
      patch = null;
      structuredExtraConfig = {
        PREEMPT_RT = lib.kernel.yes;

        # These aren't available with PREEMPT_RT and thus would trigger an "unused config option"
        # error
        DRM_I915_GVT = lib.mkForce lib.kernel.unset;
        DRM_I915_GVT_KVMGT = lib.mkForce lib.kernel.unset;
      };
    }
  ];
```
