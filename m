From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6.qttools: Crash notification after user login
Date: Sun, 10 May 2026 15:09:33 +0000
Message-ID: <517705.c4415610989@nixpkgs.nixlore.dev>
In-Reply-To: <517705@nixpkgs.nixlore.dev>
References: <517705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517705#issuecomment-4415610989
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get this too, but with another command line.

```
           PID: 4949 (qdbus)
           UID: 1000 (void)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Sun 2026-05-10 15:06:23 UTC (2min 34s ago)
  Command Line: /run/current-system/sw/bin/qdbus org.kde.kglobalaccel /component/kwin org.kde.kglobalaccel.Component.shortcutNames
    Executable: /nix/store/r7ql268kllgllx5l3sby2mzf689y042j-qttools-6.11.0/bin/qdbus
 Control Group: /user.slice/user-1000.slice/user@1000.service/session.slice/plasma-plasmashell.service
          Unit: user@1000.service
     User Unit: plasma-plasmashell.service
         Slice: user-1000.slice
     Owner UID: 1000 (void)
       Boot ID: 9ab49a4031af4baba63d654ed903bff2
    Machine ID: 9dc36b05283e4a0d9de703e07c627dd7
      Hostname: apostle
       Storage: /var/lib/systemd/coredump/core.qdbus.1000.9ab49a4031af4baba63d654ed903bff2.4949.1778425583000000.zst (present)
  Size on Disk: 1.1M
       Message: Process 4949 (qdbus) of user 1000 dumped core.
                
                Module libgomp.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libzstd.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libz.so.1 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Stack trace of thread 4949:
                #0  0x00007e1e7e8487d3 _ZN9QMetaType18unregisterMetaTypeES_.cold (libQt6Core.so.6 + 0xdf7d3)
                #1  0x00007e1e7eef5fda _ZZL23registerComplexDBusTypeRK10QByteArrayEN4HashD2Ev (libQt6DBus.so.6 + 0x79fda)
                #2  0x00007e1e7e1fa0d1 __run_exit_handlers (libc.so.6 + 0x450d1)
                #3  0x00007e1e7e1fa1ae exit (libc.so.6 + 0x451ae)
                #4  0x00007e1e7e1e028c __libc_start_call_main (libc.so.6 + 0x2b28c)
                #5  0x00007e1e7e1e0338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #6  0x00005ee223c3e965 _start (/nix/store/r7ql268kllgllx5l3sby2mzf689y042j-qttools-6.11.0/bin/qdbus + 0x8965)
                
                Stack trace of thread 4950:
                #0  0x00007e1e7e25b922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007e1e7e24f00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007e1e7e24f084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007e1e7e2ccd36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007e1e7bc04278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66278)
                #5  0x00007e1e7bc04a2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #6  0x00007e1e7ec7bd0d _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x512d0d)
                #7  0x00007e1e7e9329ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c99ab)
                #8  0x00007e1e7ea63375 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2fa375)
                #9  0x00007e1e7eec1bc1 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x45bc1)
                #10 0x00007e1e7eb22188 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3b9188)
                #11 0x00007e1e7e252d53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007e1e7e2da63c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```
