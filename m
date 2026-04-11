From: "midnightveil" <midnightveil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/homepage-dashboard: disk resources give 'Drive not found for target: /dev/nvme0n1p4' and information does not show
Date: Sat, 11 Apr 2026 04:00:00 +0000
Message-ID: <500003.c4228133436@nixpkgs.nixlore.dev>
In-Reply-To: <500003@nixpkgs.nixlore.dev>
References: <500003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500003#issuecomment-4228133436
X-GitHub-Login: midnightveil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that `nsenter` command works. I seem to recall in the past having to do a `systemd-run` or something to do systemd service hardening options, but I don't recall the exact syntax and my google-fu fails me.

```
[julia@aspidiske:~]$ sudo nsenter -a -t $(systemctl show --property MainPID --value homepage-dashboard.service)

[root@aspidiske:/]# df -h
Filesystem                    Size  Used Avail Use% Mounted on
/dev/nvme0n1p4                394G  138G  251G  36% /
/dev/nvme0n1p4                394G  138G  251G  36% /disks/samsung970EVOPlus_500GB
/dev/nvme0n1p4                394G  138G  251G  36% /nix
/dev/nvme0n1p4                394G  138G  251G  36% /persist
tmpfs                         2.0G  5.0M  2.0G   1% /run
tmpfs                         3.9G  1.2M  3.9G   1% /run/wrappers
/dev/nvme0n1p4                394G  138G  251G  36% /var/log
efivarfs                      128K   51K   73K  42% /sys/firmware/efi/efivars
/dev/nvme0n1p3                487M   52M  435M  11% /boot
tmpfs                         4.0M     0  4.0M   0% /dev
tmpfs                         3.9G   28K  3.9G   1% /dev/shm
tmpfs                         4.0M     0  4.0M   0% /var/cache/private
tmpfs                         4.0M     0  4.0M   0% /var/lib/private
overlay                       394G  138G  251G  36% /var/lib/docker/overlay2/a27aa135a75255ea9dac57cf5e76c51899306046c4819d9e12ea85b57b119e83/merged
192.168.192.10:/volume1/main  4.5T  3.5T  1.1T  78% /media
```
