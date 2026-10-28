From: "silikeite" <silikeite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: patchelf: Launching any JACK clients cause segmentation faults. (originally filed as pipewire)
Date: Wed, 28 Oct 2026 06:55:21 +0000
Message-ID: <579810.c6462737667@nixpkgs.nixlore.dev>
In-Reply-To: <579810@nixpkgs.nixlore.dev>
References: <579810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/579810#issuecomment-6462737667
X-GitHub-Login: silikeite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switched to Pianoteq which is unwrapped since I have no idea how to unwrap Reaper.

```
> LD_DEBUG=all Pianoteq\ 9 
    106621:	tls: assign modid 1 to Pianoteq 9 [0]
    106621:	symbol=__vdso_clock_gettime;  lookup in file=linux-vdso.so.1 [0]
    106621:	binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_clock_gettime' [LINUX_2.6]
    106621:	symbol=__vdso_gettimeofday;  lookup in file=linux-vdso.so.1 [0]
    106621:	binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_gettimeofday' [LINUX_2.6]
    106621:	symbol=__vdso_time;  lookup in file=linux-vdso.so.1 [0]
    106621:	binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_time' [LINUX_2.6]
    106621:	symbol=__vdso_getcpu;  lookup in file=linux-vdso.so.1 [0]
    106621:	binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_getcpu' [LINUX_2.6]
    106621:	symbol=__vdso_clock_getres;  lookup in file=linux-vdso.so.1 [0]
    106621:	binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_clock_getres' [LINUX_2.6]
    106621:	symbol=__vdso_getrandom;  lookup in file=linux-vdso.so.1 [0]
    106621:	binding file linux-vdso.so.1 [0] to linux-vdso.so.1 [0]: normal symbol `__vdso_getrandom' [LINUX_2.6]
```

```
❯ coredumpctl info
           PID: 106621 (Pianoteq 9)
           TID: 106621 (Pianoteq 9)
           UID: 1000 (kei)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2026-10-28 14:53:46 +08 (1min 11s ago)
  Command Line: $'Pianoteq 9'
    Executable: /nix/store/bqipwkv4g1igyhgmhvfjybghfd1q0a9h-pianoteq-standard-9.2.5/bin/Pianoteq 9
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.konsole-5842.scope/tab(19579).scope
          Unit: user@1000.service
     User Unit: app-org.kde.konsole-5842.scope
         Slice: user-1000.slice
     Owner UID: 1000 (kei)
       Boot ID: 2bad6eaff5a24030b43f3790d79c0179
    Machine ID: 
      Hostname: substrate
       Storage: /var/lib/systemd/coredump/core.Pianoteq\x209.1000.2bad6eaff5a24030b43f3790d79c0179.106621.1793170426000000.zst (present)
  Size on Disk: 142.1K
       Message: Process 106621 (Pianoteq 9) of user 1000 dumped core.
                
                Stack trace of thread 106621:
                #0  0x000078568ce73a74 dl_main (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x25a74)
                #1  0x000078568ce70630 _dl_sysdep_start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x22630)
                #2  0x000078568ce71ee1 _dl_start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x23ee1)
                #3  0x000078568ce70be8 _start (/nix/store/pqyiidz5mi73wv5f91d48s9plcqyj5bz-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x22be8)
                ELF object binary architecture: AMD x86-64
```
