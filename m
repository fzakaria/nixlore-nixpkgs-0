From: "Michael-D-Hart" <Michael-D-Hart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux-firmware: Power management, thermal throttling, performance degradation
Date: Tue, 25 Aug 2026 14:37:24 +0000
Message-ID: <556260.c5412035307@nixpkgs.nixlore.dev>
In-Reply-To: <556260@nixpkgs.nixlore.dev>
References: <556260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/556260#issuecomment-5412035307
X-GitHub-Login: Michael-D-Hart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 I tried that change (the file alone gc_10_3_6_rlc.bin) and it does not seem to fix the issue by applying it on top of [20260810](https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/tag/?h=20260810).

However, applying the [amdgpu](https://gitlab.com/kernel-firmware/linux-firmware/-/tree/main/amdgpu?ref_type=heads) from "main" (with and/or without that change) seems to have done something. I can't say yet if it is the fix as I will need a few more tests to compare (rather difficult to do a 1:1 comparison), but I can tell it definitely is an improvement.

The device does not throttle anymore in the same way and temperatures now actually goes down when doing light tasks instead of staying high. It does not cripple it at 544Mhz constantly and after releasing the high load it seems to start boosting again without having to reach close to 70C to release that restriction.

It seems that the thermal target is lower than before on power saving, or it might be just the nature of the load I placed on it.
