From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Mon, 23 Feb 2026 22:09:25 +0000
Message-ID: <493446.c3947600988@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3947600988
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The computer completely freezes for a while, and I give up and do something else.

Then when I come back to it, I find it awake and very responsive.

So maybe the freeze makes sense, in which case though I think it is waking up immediately.

These messages in dmesg don't look good:
```
Feb 24 07:46:35 firebrat kernel: mtk_t7xx 0000:08:00.0: Port MBIM is not opened, drop packets
Feb 24 07:47:08 firebrat kernel: PM: suspend entry (s2idle)
Feb 24 07:47:08 firebrat kernel: Filesystems sync: 0.026 seconds
Feb 24 07:47:28 firebrat kernel: Freezing user space processes
Feb 24 07:47:28 firebrat kernel: Freezing user space processes failed after 20.003 seconds (4 tasks refusing to freeze, wq_busy=0):
Feb 24 07:47:28 firebrat kernel: task:jj              state:D stack:0     pid:17814 tgid:17814 ppid:17767  task_flags:0x400000 flags:0x00080003
Feb 24 07:47:28 firebrat kernel: Call Trace:
Feb 24 07:47:28 firebrat kernel:  <TASK>
Feb 24 07:47:28 firebrat kernel:  __schedule+0x474/0x12f0
Feb 24 07:47:28 firebrat kernel:  ? __d_alloc+0x46/0x2a0
Feb 24 07:47:28 firebrat kernel:  schedule+0x27/0xd0
Feb 24 07:47:28 firebrat kernel:  d_alloc_parallel+0x38c/0x470
Feb 24 07:47:28 firebrat kernel:  ? __pfx_default_wake_function+0x10/0x10
Feb 24 07:47:28 firebrat kernel:  __lookup_slow+0x5f/0x130
Feb 24 07:47:28 firebrat kernel:  walk_component+0xdb/0x150
Feb 24 07:47:28 firebrat kernel:  path_lookupat+0x55/0x180
Feb 24 07:47:28 firebrat kernel:  filename_lookup+0xf4/0x200
Feb 24 07:47:28 firebrat kernel:  ? __do_sys_newuname+0xd0/0x140
Feb 24 07:47:28 firebrat kernel:  vfs_statx+0x80/0x160
Feb 24 07:47:28 firebrat kernel:  do_statx+0x62/0xa0
Feb 24 07:47:28 firebrat kernel:  __x64_sys_statx+0xa5/0x100
Feb 24 07:47:28 firebrat kernel:  do_syscall_64+0xb9/0x800
Feb 24 07:47:28 firebrat kernel:  entry_SYSCALL_64_after_hwframe+0x77/0x7f
Feb 24 07:47:28 firebrat kernel: RIP: 0033:0x7fda37b1500e
Feb 24 07:47:28 firebrat kernel: RSP: 002b:00007ffc0a00c348 EFLAGS: 00000206 ORIG_RAX: 000000000000014c
Feb 24 07:47:28 firebrat kernel: RAX: ffffffffffffffda RBX: 00007ffc0a00c600 RCX: 00007fda37b1500e
Feb 24 07:47:28 firebrat kernel: RDX: 0000000000000000 RSI: 00007ffc0a00c480 RDI: 00000000ffffff9c
Feb 24 07:47:28 firebrat kernel: RBP: 00007ffc0a00c470 R08: 00007ffc0a00c350 R09: 0101010101010100
Feb 24 07:47:28 firebrat kernel: R10: 0000000000000fff R11: 0000000000000206 R12: 000056354b9f3bc0
Feb 24 07:47:28 firebrat kernel: R13: 000056354b9f2620 R14: 0000000000000001 R15: 0000000000000019
Feb 24 07:47:28 firebrat kernel:  </TASK>
```
The same stack trace is repeated a number of times.
