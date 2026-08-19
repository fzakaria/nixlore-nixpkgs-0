From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobuf*: Fix tests on big-endian again
Date: Wed, 19 Aug 2026 13:40:36 +0000
Message-ID: <513793.c5342964113@nixpkgs.nixlore.dev>
In-Reply-To: <513793@nixpkgs.nixlore.dev>
References: <513793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513793#issuecomment-5342964113
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not 100% sure, whether it is since this PR, but the `ArenaTest.FuzzRefArenaRace` subtest of `upb-test` has started segfaulting occasionally for `pkgsStatic.protobuf`. I also see different stacks for the failure
```console
$ while nix-build --check --keep-failed -A pkgsStatic.protobuf; do :; done # repeat until fail
$ cd /nix/var/nix/builds/nix-453838-2094392646/build/source/build
$ gdb --args ./upb-test --gtest_filter=ArenaTest.FuzzRefArenaRace
(gdb) break exit
(gdb) commands
># repeat until fail
>run
>end
(gdb) run
Thread 6 "upb-test" received signal SIGSEGV, Segmentation fault.
[Switching to LWP 608036]
0x00000000007972b4 in upb_global_allocfunc (alloc=<optimized out>, 
    ptr=0x7fffef760dc0, oldsize=352, size=0, actual_size=0x0)
    at /build/source/upb/mem/alloc.c:21
⚠️ warning: 21	/build/source/upb/mem/alloc.c: No such file or directory
=> 0x00000000007972b4 <upb_global_allocfunc+20>:	e8 1c 6a 1b 00     	call   0x94dcd5 <free>
(gdb) run
Thread 9 "upb-test" received signal SIGSEGV, Segmentation fault.
[Switching to LWP 608815]
0x0000000000797754 in upb_Arena_Free (a=0x7ffff5477b20) at /build/source/upb/mem/arena.c:137
⚠️ warning: 137	/build/source/upb/mem/arena.c: No such file or directory
   0x0000000000797750 <upb_Arena_Free+0>:	55                 	push   rbp
   0x0000000000797751 <upb_Arena_Free+1>:	48 89 e5           	mov    rbp,rsp
=> 0x0000000000797754 <upb_Arena_Free+4>:	41 57              	push   r15
   0x0000000000797756 <upb_Arena_Free+6>:	41 56              	push   r14
   0x0000000000797758 <upb_Arena_Free+8>:	41 55              	push   r13
```
