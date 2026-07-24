From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sbcl 2.4.6
Date: Fri, 24 Jul 2026 23:08:19 +0000
Message-ID: <544703.c5075382374@nixpkgs.nixlore.dev>
In-Reply-To: <544703@nixpkgs.nixlore.dev>
References: <544703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544703#issuecomment-5075382374
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[root@elated-minsky:~]# strace -fp 131204
strace: Process 131204 attached
```
very stuck, so somewhere in kernel space
```

[root@elated-minsky:~]# cat /proc/131204/stack
[<0>] cv_wait_common+0xf0/0x130 [spl]
[<0>] zfs_rangelock_enter_impl+0x13f/0x660 [zfs]
[<0>] zfs_getpage+0x1af/0x360 [zfs]
[<0>] zpl_read_folio+0x39/0x70 [zfs]
[<0>] filemap_read_folio+0x3a/0xf0
[<0>] filemap_fault+0x29b/0xf50
[<0>] __do_fault+0x34/0x1d0
[<0>] do_fault+0x337/0x580
[<0>] __handle_mm_fault+0x8de/0xf60
[<0>] handle_mm_fault+0xe7/0x2e0
[<0>] do_user_addr_fault+0x15b/0x690
[<0>] exc_page_fault+0x6a/0x150
[<0>] asm_exc_page_fault+0x26/0x30
[<0>] fault_in_readable+0x4e/0xa0
[<0>] fault_in_iov_iter_readable+0x4a/0xe0
[<0>] zfs_uio_prefaultpages+0x2a/0x40 [zfs]
[<0>] zfs_write+0x861/0xd50 [zfs]
[<0>] zpl_iter_write+0x12e/0x1a0 [zfs]
[<0>] vfs_write+0x260/0x480
[<0>] ksys_write+0x73/0xf0
[<0>] do_syscall_64+0xd6/0x7c0
[<0>] entry_SYSCALL_64_after_hwframe+0x77/0x7f

[root@elated-minsky:~]# cat /proc/131204/wchan
cv_wait_common
```
Stuck waiting for a lock in ZFS. 🤔
