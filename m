From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/sysctl: Setting vm.mmap_rnd_bits fails on Raspberry Pi 4
Date: Sun, 26 Apr 2026 19:41:28 +0000
Message-ID: <513512.c4322846852@nixpkgs.nixlore.dev>
In-Reply-To: <513512@nixpkgs.nixlore.dev>
References: <513512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513512#issuecomment-4322846852
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same issue on RPi5 with 16k 6.12.75 vendor kernel.

> I should add that this config option fixes the particular issue for me but not the underlying issue with NixOS's config.
> 
> boot.kernel.sysctl."vm.mmap_rnd_bits" = 24;

@brendon-boldt Why `24` exactly? The default values before the https://github.com/NixOS/nixpkgs/commit/4971c9331a72deeda85ba8d8018a5b07ee6f1635 seem to be
```
vm.mmap_rnd_bits = 18
vm.mmap_rnd_compat_bits = 11
```
