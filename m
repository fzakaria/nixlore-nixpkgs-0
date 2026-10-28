From: "emenel" <emenel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 13:19:58 +0000
Message-ID: <579810.c6470068940@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6470068940
X-GitHub-Login: emenel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 17\. > 2. this also impacts `renoise`
>          
>          
>          [@emenel](https://github.com/emenel)  Can you try debugging against renoise as well and see if you get the same uninformative errors or something else?
>          Currently running verify but that's gonna uhhh take a while.

Here's the ld debug for renoise:

```
     26110:     tls: assign modid 1 to renoise [0]
     26110:     symbol=__vdso_clock_gettime;  lookup in file=linux-vdso.so.1 [0]
     26110:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_clock_gettime' [LINUX_2.6]
     26110:     symbol=__vdso_gettimeofday;  lookup in file=linux-vdso.so.1 [0]
     26110:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_gettimeofday' [LINUX_2.6]
     26110:     symbol=__vdso_time;  lookup in file=linux-vdso.so.1 [0]
     26110:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_time' [LINUX_2.6]
     26110:     symbol=__vdso_getcpu;  lookup in file=linux-vdso.so.1 [0]
     26110:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_getcpu' [LINUX_2.6]
     26110:     symbol=__vdso_clock_getres;  lookup in file=linux-vdso.so.1 [0]
     26110:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_clock_getres' [LINUX_2.6]
     26110:     symbol=__vdso_getrandom;  lookup in file=linux-vdso.so.1 [0]
     26110:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_getrandom' [LINUX_2.6]
fish: Job 1, 'LD_DEBUG=all renoise' terminated by signal SIGSEGV (Address boundary error)
```

and from reaper unwrapped:

```
     32311:     symbol=__vdso_clock_gettime;  lookup in file=linux-vdso.so.1 [0]
     32311:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_clock_gettime' [LINUX_2.6]
     32311:     symbol=__vdso_gettimeofday;  lookup in file=linux-vdso.so.1 [0]
     32311:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_gettimeofday' [LINUX_2.6]
     32311:     symbol=__vdso_time;  lookup in file=linux-vdso.so.1 [0]
     32311:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_time' [LINUX_2.6]
     32311:     symbol=__vdso_getcpu;  lookup in file=linux-vdso.so.1 [0]
     32311:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_getcpu' [LINUX_2.6]
     32311:     symbol=__vdso_clock_getres;  lookup in file=linux-vdso.so.1 [0]
     32311:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_clock_getres' [LINUX_2.6]
     32311:     symbol=__vdso_getrandom;  lookup in file=linux-vdso.so.1 [0]
     32311:     binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_getrandom' [LINUX_2.6]
fish: Job 1, 'LD_DEBUG=all /nix/store/bv8j2qb…' terminated by signal SIGSEGV (Address boundary error)

```
