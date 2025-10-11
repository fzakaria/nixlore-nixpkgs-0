From: "usovalx" <usovalx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Add /run/wrappers/bin to the script PATH. Some commands (e.g. smart) rely on being able to run sudo
Date: Sat, 11 Oct 2025 22:01:08 +0000
Message-ID: <450151.c3393686085@nixpkgs.nixlore.dev>
In-Reply-To: <450151@nixpkgs.nixlore.dev>
References: <450151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450151#issuecomment-3393686085
X-GitHub-Login: usovalx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a security protection, but in it's current shape it's completely broken on NixOS - it ends up with completely unusable PATH.
I've updated PR to instead use `PATH=/run/wrappers/bin:/run/current-system/sw/bin:/run/current-system/sw/sbin` as sanitized path - this is equivalent to FHS "core system /bin:/sbin", removing any user-provided custom PATH overrides.

Strace result from patched version:
```
strace -e execve -f -v -s1000 zpool status -c smart |& egrep 'zpool.d/|smartctl'

[pid 133050] execve("/etc/zfs/zpool.d/smart", ["/etc/zfs/zpool.d/smart"], ["PATH=/run/wrappers/bin:/run/current-system/sw/bin:/run/current-system/sw/sbin", "POOL_NAME=btank", "VDEV_PATH=/dev/disk/by-id/dm-uuid-LVM-8hfdQERNtn0YvY50tLNeeeunvePgrmruBOUxcDhgsj274upWSqIThqQDTLJHURoy", "VDEV_UPATH=/dev/nvme0n1", "VDEV_ENC_SYSFS_PATH="]strace: Process 133051 attached 

[pid 133063] execve("/run/wrappers/bin/sudo", ["sudo", "smartctl", "-a", "/dev/nvme0n1"], ["PWD=/home/usov/repo/nixpkgs", "VDEV_UPATH=/dev/nvme0n1", "SHLVL=0", "POOL_NAME=btank", "PATH=/nix/store/rry6qingvsrqmc7ll7jgaqpybcbdgf5v-coreutils-9.7/bin:/nix/store/c1z5j28ndxljf1ihqzag57bwpfpzms0g-gawk-5.3.2/bin:/nix/store/4rpiqv9yr2pw5094v4wc33ijkqjpm9sa-gnused-4.9/bin:/nix/store/l2wvwyg680h0v2la18hz3yiznxy2naqw-gnugrep-3.11/bin:/nix/store/smvpwhzmx1qc21yxc798drwfpsb7ng34-util-linux-2.41.1-bin/bin:/nix/store/bicg4qfq1s79phg5q5hrdlafz6ay7g77-smartmontools-7.5/bin:/nix/store/glxzqvxfzaac5armbv827y5cb99vn0kr-sysstat-12.7.4/bin:/run/wrappers/bin:/run/current-system/sw/bin:/run/current-system/sw/sbin", "VDEV_PATH=/dev/disk/by-id/dm-uuid-LVM-8hfdQERNtn0YvY50tLNeeeunvePgrmruBOUxcDhgsj274upWSqIThqQDTLJHURoy", "VDEV_ENC_SYSFS_PATH=", "_=/run/wrappers/bin/sudo"]) = 0
```
One peculiar side-effect from this setup - if one's adding `sudoer` rules to allow running `smartctl` with no password, the rule has to target full derivation path, and not `/run/current-system/bin/smartctl`, due to script custom PATH. But that's probably for the better.
