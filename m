From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libks: Enable tests, adopt by NGI team
Date: Sat, 18 Oct 2025 20:19:29 +0000
Message-ID: <451960.c3418791179@nixpkgs.nixlore.dev>
In-Reply-To: <451960@nixpkgs.nixlore.dev>
References: <451960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451960#issuecomment-3418791179
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't build on aarch64-linux
>
> ```
> [...]
> 
> The following tests FAILED:
>           5 - testthreadmutex (SEGFAULT)
>          13 - testhttp (Failed)
> Errors while running CTest
> ```
Oh, I just noticed that you ran into a SIGSEGV on a *different* test that me. Hmm… I can't reproduce that SIGSEGV in `testthreadmutex` on my end. Can you? A GDB backtrace with `info threads` of that with a debug build would be great for digging into that.

With the one I'm seeing in `testhash`, it looks like they're not using their thread API correctly?
```
 [ERROR] 21:41:22 #000074F2                      ks_thread.c:121   __ks_thread_destroy_ex                           Thread still in use. Shut worker first. Thread: 0xaaaaaaadfe60, tid: 000074F3
 [ERROR] 21:41:22 #000074F2                      ks_thread.c:121   __ks_thread_destroy_ex                           Thread still in use. Shut worker first. Thread: 0xaaaaaaacf3d0, tid: 000074F4
 [ERROR] 21:41:22 #000074F2                      ks_thread.c:121   __ks_thread_destroy_ex                           Thread still in use. Shut worker first. Thread: 0xaaaaaaac1d80, tid: 000074F5
 [ERROR] 21:41:22 #000074F2                      ks_thread.c:121   __ks_thread_destroy_ex                           Thread still in use. Shut worker first. Thread: 0xaaaaaaae01f0, tid: 000074F6
 [ERROR] 21:41:22 #000074F2                      ks_thread.c:121   __ks_thread_destroy_ex                           Thread still in use. Shut worker first. Thread: 0xaaaaaaade490, tid: 000074F7
ok 2
RESULT [FOO][BAR][BAZ]
ok 3
[Thread 0xfffff7fed020 (LWP 29938) exited]
[New LWP 29938]
[Thread 0xfffff746ed00 (LWP 29939) exited]
[Thread 0xfffff73ded00 (LWP 29940) exited]
[Thread 0xfffff734ed00 (LWP 29941) exited]
[Thread 0xfffff72bed00 (LWP 29942) exited]

Thread 6 received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0xfffff722ed00 (LWP 29943)]
0x0000fffff76437dc in pthread_mutex_lock@@GLIBC_2.17 ()
   from /nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/libc.so.6
(gdb) bt
#0  0x0000fffff76437dc in pthread_mutex_lock@@GLIBC_2.17 ()
   from /nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/libc.so.6
#1  0x0000fffff7f704ec in __ks_mutex_lock (mutex=<error reading variable: Cannot access memory at address 0xfffff7226028>, 
    file=<error reading variable: Cannot access memory at address 0xfffff7226020>, 
    line=<error reading variable: Cannot access memory at address 0xfffff722601c>, 
    tag=<error reading variable: Cannot access memory at address 0xfffff7226010>) at /build/source/src/ks_mutex.c:288
Backtrace stopped: previous frame identical to this frame (corrupt stack?)
(gdb) info threads
  Id   Target Id                         Frame 
* 6    Thread 0xfffff722ed00 (LWP 29943) 0x0000fffff76437dc in pthread_mutex_lock@@GLIBC_2.17 ()
   from /nix/store/cnw00vg7w28qsn4jc6vxbwlignc35w4n-glibc-2.40-66/lib/libc.so.6
  7    LWP 29938                         Unable to fetch general registers: No such process.
```
It looks like they never request the shutdown of the threads they spawn for the second test, so the threads just keep running and eventually things break during execution shutdown. I'll see if I can write a fix for that, submit it upstream, and include it on our end.

Edit: Test log look good now, submitted upstream: https://github.com/signalwire/libks/pull/246
