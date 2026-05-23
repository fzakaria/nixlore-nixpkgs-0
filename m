From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sat, 23 May 2026 16:08:58 +0000
Message-ID: <523349.c4525896096@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4525896096
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So don't think it's `util-linux`'s fault.

According to `man 2 umount2`
> Appropriate privilege (Linux: the CAP_SYS_ADMIN capability) is required to unmount filesystems.

`umount` really does need the `suid` bit to work.

Same with `mount` (the syscall), it also needs root:

```sh
$ strace -s1000 -f -q -e signal=none -e trace=execve /nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/mount -t fuse.rclonefs gdrive: /home/paulg/Google\ Drive/ -o vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32
execve("/nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/mount", ["/nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/mount", "-t", "fuse.rclonefs", "gdrive:", "/home/paulg/Google Drive/", "-o", "vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32"], 0x7ffce45db658 /* 127 vars */) = 0
[pid 41215] execve("/run/current-system/sw/bin/mount.fuse", ["/run/current-system/sw/bin/mount.fuse", "gdrive:", "/home/paulg/Google Drive", "-o", "rw,vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32", "-t", "fuse.rclonefs"], 0x56b931a99830 /* 127 vars */) = 0
[pid 41215] execve("/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash", ["/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash", "-c", "'rclonefs' 'gdrive:' '/home/paulg/Google Drive' '-o' 'rw,vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32,dev,suid'"], 0x7ffc04299f68 /* 127 vars */) = 0
[pid 41215] execve("/etc/profiles/per-user/paulg/bin/rclonefs", ["rclonefs", "gdrive:", "/home/paulg/Google Drive", "-o", "rw,vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32,dev,suid"], 0x625010524870 /* 128 vars */) = 0
[pid 41215] execve("/nix/store/4gsvjxk8mfbk0p0lszxy0z56f1qikkm6-rclone-1.74.1/bin/.rclone-wrapped", ["/etc/profiles/per-user/paulg/bin/rclonefs", "gdrive:", "/home/paulg/Google Drive", "-o", "rw,vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32,dev,suid"], 0x5761ae74b700 /* 127 vars */) = 0
[pid 41232] +++ exited with 0 +++
[pid 41233] execve("/nix/store/4gsvjxk8mfbk0p0lszxy0z56f1qikkm6-rclone-1.74.1/bin/.rclone-wrapped", ["/nix/store/4gsvjxk8mfbk0p0lszxy0z56f1qikkm6-rclone-1.74.1/bin/.rclone-wrapped", "mount", "gdrive:", "/home/paulg/Google Drive", "--vfs-cache-mode=full", "--allow-non-empty", "--dir-cache-time=5000h", "--poll-interval=10s", "--vfs-cache-max-age=90d", "--vfs-cache-max-size=5G", "--transfers=32", "--checkers=32", "--daemon"], 0x196fb7af2008 /* 130 vars */) = 0
[pid 41275] +++ exited with 0 +++
[pid 41276] execve("/run/wrappers/bin/fusermount3", ["fusermount3", "-o", "subtype=rclone,fsname=gdrive:", "--", "/home/paulg/Google Drive"], 0x369c6966fb08 /* 131 vars */) = 0
```

As you can see, it ends up calling `/run/wrappers/bin/fusermount3` which is suid enabled.

EDIT: as a proof that mounting fuse FS needs root, you can try calling `mount` with a modified `PATH` that gives a higher priority to the non-SUID `fusermount3`:

```sh
$ PATH=/nix/store/aajszr3grpi53rdl1n9gljalal44yfn8-fuse-3.17.4-bin/bin/:$PATH strace -s1000 -f -qq -e signal=none -e trace=execve,mount /nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/mount -t fuse.rclonefs gdrive: /home/paulg/Google\ Drive/ -o vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32
execve("/nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/mount", ["/nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/mount", "-t", "fuse.rclonefs", "gdrive:", "/home/paulg/Google Drive/", "-o", "vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32"], 0x7ffe67e3d608 /* 127 vars */) = 0
[pid 74413] execve("/run/current-system/sw/bin/mount.fuse", ["/run/current-system/sw/bin/mount.fuse", "gdrive:", "/home/paulg/Google Drive", "-o", "rw,vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32", "-t", "fuse.rclonefs"], 0x61a014d0ca80 /* 127 vars */) = 0
[pid 74413] execve("/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash", ["/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash", "-c", "'rclonefs' 'gdrive:' '/home/paulg/Google Drive' '-o' 'rw,vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32,dev,suid'"], 0x7ffe5b387888 /* 127 vars */) = 0
[pid 74413] execve("/etc/profiles/per-user/paulg/bin/rclonefs", ["rclonefs", "gdrive:", "/home/paulg/Google Drive", "-o", "rw,vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32,dev,suid"], 0x5c4f48693cf0 /* 128 vars */) = 0
[pid 74413] execve("/nix/store/4gsvjxk8mfbk0p0lszxy0z56f1qikkm6-rclone-1.74.1/bin/.rclone-wrapped", ["/etc/profiles/per-user/paulg/bin/rclonefs", "gdrive:", "/home/paulg/Google Drive", "-o", "rw,vfs-cache-mode=full,allow-non-empty,dir-cache-time=5000h,poll-interval=10s,vfs-cache-max-age=90d,vfs-cache-max-size=5G,transfers=32,checkers=32,dev,suid"], 0x57f952dc4b80 /* 127 vars */) = 0
[pid 74434] execve("/nix/store/4gsvjxk8mfbk0p0lszxy0z56f1qikkm6-rclone-1.74.1/bin/.rclone-wrapped", ["/nix/store/4gsvjxk8mfbk0p0lszxy0z56f1qikkm6-rclone-1.74.1/bin/.rclone-wrapped", "mount", "gdrive:", "/home/paulg/Google Drive", "--vfs-cache-mode=full", "--allow-non-empty", "--dir-cache-time=5000h", "--poll-interval=10s", "--vfs-cache-max-age=90d", "--vfs-cache-max-size=5G", "--transfers=32", "--checkers=32", "--daemon"], 0x2519dcde2008 /* 130 vars */) = 0
[pid 74479] execve("/nix/store/aajszr3grpi53rdl1n9gljalal44yfn8-fuse-3.17.4-bin/bin/fusermount3", ["fusermount3", "-o", "subtype=rclone,fsname=gdrive:", "--", "/home/paulg/Google Drive"], 0x1b7454e28908 /* 131 vars */) = 0
[pid 74479] mount("gdrive:", ".", "fuse.rclone", MS_NOSUID|MS_NODEV, "fd=4,rootmode=40000,user_id=1000,group_id=100") = -1 EPERM (Operation not permitted)
2026/05/24 11:43:18 ERROR : Daemon timed out. Failed to terminate daemon pid 74434: os: process already finished
2026/05/24 11:43:18 CRITICAL: Fatal error: daemon exited with error code 1
```
