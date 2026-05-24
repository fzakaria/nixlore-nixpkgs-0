From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: use (u)mount binaries from /run/wrappers/bin/
Date: Sun, 24 May 2026 19:03:53 +0000
Message-ID: <523349.c4529689558@nixpkgs.nixlore.dev>
In-Reply-To: <523349@nixpkgs.nixlore.dev>
References: <523349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523349#issuecomment-4529689558
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's an example:

```sh
$ strace -s1000 -f -qq -e signal=none -e trace=execve,umount2,statx /nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/umount /home/paulg/Google\ Drive
execve("/nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/umount", ["/nix/store/zca0hp2i6c5yxbaxpl6x76mxc2b0aiqm-util-linux-2.42-bin/bin/umount", "/home/paulg/Google Drive"], 0x7ffe395c1460 /* 109 vars */) = 0
statx(AT_FDCWD, "/run/wrappers/bin/umount.fuse.rclone", AT_STATX_DONT_SYNC|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE|STATX_INO, 0x7ffc8bc35930) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/run/wrappers/bin/umount.fuse", AT_STATX_DONT_SYNC|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE|STATX_INO, 0x7ffc8bc35930) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/run/current-system/sw/bin/umount.fuse.rclone", AT_STATX_DONT_SYNC|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE|STATX_INO, 0x7ffc8bc35930) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/run/current-system/sw/bin/umount.fuse", AT_STATX_DONT_SYNC|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE|STATX_INO, 0x7ffc8bc35930) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/sbin/umount.fuse.rclone", AT_STATX_DONT_SYNC|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE|STATX_INO, 0x7ffc8bc35930) = -1 ENOENT (No such file or directory)
statx(AT_FDCWD, "/sbin/umount.fuse", AT_STATX_DONT_SYNC|AT_NO_AUTOMOUNT, STATX_TYPE|STATX_MODE|STATX_INO, 0x7ffc8bc35930) = -1 ENOENT (No such file or directory)
umount2("", 0x80000000 /* MNT_??? */)   = -1 EINVAL (Invalid argument)
umount2("", UMOUNT_NOFOLLOW)            = -1 ENOENT (No such file or directory)
umount2("Google Drive", UMOUNT_NOFOLLOW) = -1 EPERM (Operation not permitted)
umount: /home/paulg/Google Drive: must be superuser to unmount.
```
