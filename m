From: "VincentRavera" <VincentRavera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Wed, 09 Dec 2026 10:52:18 +0000
Message-ID: <597629.c7548618656@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7548618656
X-GitHub-Login: VincentRavera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I fixed the issue by reinstalling GRUB from chroot.
> 
> https://wiki.nixos.org/wiki/Change_root#Using_nixos-enter
> 
> ```
> [root@workstation:~]# mount /dev/disk/by-uuid/bac9eaf3-7480-4bc7-9155-6f030d661461 /mnt
> 
> [root@workstation:~]# nixos-enter
> install: cannot create directory '/mnt/etc/static': File exists
> /run/current-system/sw/bin/nixos-enter: failed to set up resolv.conf
> [agenix] creating new generation in /run/agenix.d/1
> [agenix] decrypting secrets...
> decrypting '/nix/store/***-restic-password.age' to '/run/agenix.d/1/restic-password'...
> decrypting '/nix/store/***-restic-rest.age' to '/run/agenix.d/1/restic-rest'...
> [agenix] symlinking new secrets to /run/agenix (generation 1)...
> perl: warning: Setting locale failed.
> 
> [root@workstation:/]# time nixos-rebuild boot --option sandbox false --install-bootloader
> building the system configuration...
> Not checking switch inhibitors (action = boot)
> updating GRUB 2 menu...
> installing the GRUB 2 boot loader on /dev/sdb...
> Installing for i386-pc platform.
> Installation finished. No error reported.
> Done. The new configuration is /nix/store/k1q663wfh16h8x2aan13p7nzwqz5q23i-nixos-system-gaming-26.11.937.dd3cfcafd316
> ```

This helped me
I had your issue in a Nix based distribution ([GLF-OS](https://glfos.org/)).
Since it is flaked based, I had to tweak:
```bash
nixos-rebuild boot --option sandbox false --install-bootloader --flake .#GLF-OS
```

Since I booted ; updated ; rebooted ; the issue do not re appeared.
Wonder what can cause this, and why it not a issue every body has.
