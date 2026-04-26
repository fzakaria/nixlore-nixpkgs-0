From: "brendon-boldt" <brendon-boldt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/sysctl: Setting vm.mmap_rnd_bits fails on Raspberry Pi 4
Date: Sun, 26 Apr 2026 21:29:52 +0000
Message-ID: <513512.c4323044475@nixpkgs.nixlore.dev>
In-Reply-To: <513512@nixpkgs.nixlore.dev>
References: <513512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513512#issuecomment-4323044475
X-GitHub-Login: brendon-boldt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, you could set it to anything between 18 and 24 (I just set it to the max), at least with the kernel config I have:
```shell
$ zcat /proc/config.gz | grep MMAP_RND_BITS
CONFIG_ARCH_MMAP_RND_BITS_MIN=18
CONFIG_ARCH_MMAP_RND_BITS_MAX=24
CONFIG_HAVE_ARCH_MMAP_RND_BITS=y
CONFIG_ARCH_MMAP_RND_BITS=18
```
As you can see, the max value is 24, but I am not sure how to pull this value at eval time which would prevent this issue in the first place.  Maybe there isn't a good way to do it since it wasn't done that way in the first place.
