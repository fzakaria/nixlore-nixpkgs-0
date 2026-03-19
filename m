From: "Go08er" <Go08er@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 6.19.9 -> 6.19.11
Date: Thu, 19 Mar 2026 03:25:26 +0000
Message-ID: <497953.c4087487864@nixpkgs.nixlore.dev>
In-Reply-To: <497953@nixpkgs.nixlore.dev>
References: <497953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497953#issuecomment-4087487864
X-GitHub-Login: Go08er
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up that [v6.19.8-zen1](https://github.com/zen-kernel/zen-kernel/releases/tag/v6.19.8-zen1) is out now.


As far as I can tell, this should bypass the regressions currently blocking this PR. Keep in mind: Linux Zen doesn't use after-release emergency patches, so it inherits any issues directly from the upstream point release.


I didn't spot any major showstoppers in the [vanilla 6.19.8 changelog](https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.19.8), so assuming vanilla is functioning normally, the Zen version should be safe enough to bump and test.


For full transparency, there are a few hardware-specific regressions currently reported in vanilla 6.19.8 (which Zen inherits) that testers should be aware of:


--Apple MacBooks: A recent iommu/vt-d commit is reportedly breaking built-in keyboards and touchpads on several models.

--Specific AMD APUs: A handful of users with Ryzen AI 9 HX 370 chips have reported EFI stub freezes on boot, though it seems inconsistent across different motherboard vendors.

--Gentoo recently rolled their stable amd64 branch back to 6.18.18 due to these upstream quirks.

However, given that the kernel's target is casual desktop and gaming use, this release should be fine as-is for 90% of use cases.
