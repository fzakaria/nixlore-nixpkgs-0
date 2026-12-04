From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS 26.11 Upgrade destroyed my system (GRUB error: symbol grub_memcpy not found)
Date: Fri, 04 Dec 2026 23:18:52 +0000
Message-ID: <597629.c7426942949@nixpkgs.nixlore.dev>
In-Reply-To: <597629@nixpkgs.nixlore.dev>
References: <597629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597629#issuecomment-7426942949
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed the issue by reinstalling GRUB from chroot.

https://wiki.nixos.org/wiki/Change_root#Using_nixos-enter

```
[root@workstation:~]# mount /dev/disk/by-uuid/bac9eaf3-7480-4bc7-9155-6f030d661461 /mnt

[root@workstation:~]# nixos-enter
install: cannot create directory '/mnt/etc/static': File exists
/run/current-system/sw/bin/nixos-enter: failed to set up resolv.conf
[agenix] creating new generation in /run/agenix.d/1
[agenix] decrypting secrets...
decrypting '/nix/store/***-restic-password.age' to '/run/agenix.d/1/restic-password'...
decrypting '/nix/store/***-restic-rest.age' to '/run/agenix.d/1/restic-rest'...
[agenix] symlinking new secrets to /run/agenix (generation 1)...
perl: warning: Setting locale failed.

[root@workstation:/]# time nixos-rebuild boot --option sandbox false --install-bootloader
building the system configuration...
Not checking switch inhibitors (action = boot)
updating GRUB 2 menu...
installing the GRUB 2 boot loader on /dev/sdb...
Installing for i386-pc platform.
Installation finished. No error reported.
Done. The new configuration is /nix/store/k1q663wfh16h8x2aan13p7nzwqz5q23i-nixos-system-gaming-26.11.937.dd3cfcafd316
```
