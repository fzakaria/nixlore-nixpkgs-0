From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: Override kernel target for VM tests on 64-bit POWER
Date: Sat, 22 Nov 2025 23:49:23 +0000
Message-ID: <447751.c3567157389@nixpkgs.nixlore.dev>
In-Reply-To: <447751@nixpkgs.nixlore.dev>
References: <447751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447751#issuecomment-3567157389
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this, because our testing setup will kinda just not work for this.

For the VM tests, we use the `-kernel` and `-initrd` arguments to QEMU to tell it to directly boot our kernel & initrd.

When telling QEMU to emulate a PowerNV system via `-machine powernv`, it expects to receive some small firmware images (skiboot & petitboot) via `-bios` and `-kernel`. It doesn't seem intended to boot a regular kernel (petitboot *runs* a small Linux environment, but acts as just a boot loader).

AFAICT, to get our VM tests compatible with this, we'd need to put everything into disk images, and have builds of skiboot & petitboot prepared for emulated `powernv` VM tests.

Now, for powerpc64, we could instead use [pSeries emulation](https://www.qemu.org/docs/master/system/ppc/pseries.html). But that just doesn't seem to work on hardware - any ppc64 Linux kernel that I throw at it on my ppc64 machine crashes almost instantly, but they work fine when emulating ppc64 on my x86_64 workstation. I have yet to dig into that…

Either way, the approach that was attempted here will never work. Thus, closing.
