From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway: coredump starting around mid Sept 2025
Date: Wed, 12 Nov 2025 04:01:02 +0000
Message-ID: <449198.c3519815933@nixpkgs.nixlore.dev>
In-Reply-To: <449198@nixpkgs.nixlore.dev>
References: <449198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449198#issuecomment-3519815933
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirmed newer commits are causing the same crashes on a completely different laptop (1st is AMD Framework, 2nd is Intel Dell).

> [@senorsmile](https://github.com/senorsmile) can you provide the full backtrace of the crash? I ideally the output of backtrace from gdb.
>
> Ensure gdb is in your path, then
>
> ```
> $ coredumpctl list
> $ coredumpctl debug <id>
> # should be in gdb now
> $ bt
> ```
>
> Or something like that.

I see 3 sway's in the list.  I selected the most recent.
```
TIME                           PID  UID GID SIG     COREFILE     EXE                                                                            SIZE
Sun 2025-11-09 20:10:26 PST 989383  132 132 SIGABRT inaccessible /nix/store/w55qccy6s6xiqvabfpf6a4yz9v8srsj4-wireplumber-0.5.10/bin/wireplumber    -
Sun 2025-11-09 21:51:48 PST   3207 1000 986 SIGABRT present      /nix/store/aj8j86m472vmsdg80pykc1288s4pa9wk-sway-unwrapped-1.10.1/bin/sway     6.2M
Tue 2025-11-11 08:55:49 PST   3262 1000 986 SIGABRT present      /nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway     7.9M
Tue 2025-11-11 13:40:40 PST   3353 1000 986 SIGABRT present      /nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway     6.6M
```
```
$ coredumpctl debug 3353
           PID: 3353 (sway)
           UID: 1000 (shaun)
           GID: 986 (shaun)
        Signal: 6 (ABRT)
     Timestamp: Tue 2025-11-11 13:40:40 PST (6h ago)
  Command Line: /nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway
    Executable: /nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway
 Control Group: /user.slice/user-1000.slice/session-2.scope
          Unit: session-2.scope
         Slice: user-1000.slice
       Session: 2
     Owner UID: 1000 (shaun)
       Boot ID: 407efec47d594f588196ff497f70c494
    Machine ID: b4420f5a5e7d43ae80da697d341c42a2
      Hostname: shaun5560
       Storage: /var/lib/systemd/coredump/core.sway.1000.407efec47d594f588196ff497f70c494.3353.1762897240000000.zst (present)
  Size on Disk: 6.6M
       Message: Process 3353 (sway) of user 1000 dumped core.
                
                Module /nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway without build-id.
                Module libpciaccess.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libxml2.so.2 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libzstd.so.1 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libselinux.so.1 without build-id.
                Module libgudev-1.0.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libxcb-errors.so.0 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libxcb-ewmh.so.2 without build-id.
                Module libxcb-composite.so.0 without build-id.
                Module libxcb-xinput.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-render-util.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libliftoff.so.0 without build-id.
                Module libdisplay-info.so.2 without build-id.
                Module libseat.so.1 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libvulkan.so.1 without build-id.
                Module libGLESv2.so.2 without build-id.
                Module libgbm.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libthai.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libcap.so.2 without build-id.
                Module libwacom.so.9 without build-id.
                Module libmtdev.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libX11.so.6 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libz.so.1 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libxcb-icccm.so.4 without build-id.
                Module libxcb.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libwlroots-0.18.so without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libinput.so.10 without build-id.
                Module libevdev.so.2 without build-id.
                Module libjson-c.so.5 without build-id.
                Module libdrm.so.2 without build-id.
                Stack trace of thread 3353:
                #0  0x00007f3ded49984c __pthread_kill_implementation (libc.so.6 + 0x9984c)
                #1  0x00007f3ded441406 raise (libc.so.6 + 0x41406)
                #2  0x00007f3ded42893a abort (libc.so.6 + 0x2893a)
                #3  0x00007f3ded42885e __assert_fail_base.cold (libc.so.6 + 0x2885e)
                #4  0x00007f3ded4395e6 __assert_fail (libc.so.6 + 0x395e6)
                #5  0x00007f3ded8c33f9 wlr_render_pass_add_texture (libwlroots-0.18.so + 0x413f9)
                #6  0x00007f3ded8ffd42 wlr_scene_output_build_state (libwlroots-0.18.so + 0x7dd42)
                #7  0x00000000004236f6 output_repaint_timer_handler.part.0 (/nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway + 0x236f6)
                #8  0x0000000000423963 handle_frame (/nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway + 0x23963)
                #9  0x00007f3ded9bfc9c wl_signal_emit_mutable (libwayland-server.so.0 + 0xac9c)
                #10 0x00007f3ded9c1d4b wl_event_loop_dispatch_idle (libwayland-server.so.0 + 0xcd4b)
                #11 0x00007f3ded9c1f72 wl_event_loop_dispatch (libwayland-server.so.0 + 0xcf72)
                #12 0x00007f3ded9bf635 wl_display_run (libwayland-server.so.0 + 0xa635)
                #13 0x000000000041325a main (/nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway + 0x1325a)
                #14 0x00007f3ded42a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
                #15 0x00007f3ded42a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                #16 0x0000000000413435 _start (/nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway + 0x13435)
                
                Stack trace of thread 3366:
                #0  0x00007f3ded49450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007f3ded496e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007f3dea1d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f3dea19d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f3dea1d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f3ded4978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007f3ded51b9bc __clone3 (libc.so.6 + 0x11b9bc)
                
                Stack trace of thread 3365:
                #0  0x00007f3ded49450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007f3ded496e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007f3dea1d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f3dea19d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f3dea1d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f3ded4978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007f3ded51b9bc __clone3 (libc.so.6 + 0x11b9bc)
                
                Stack trace of thread 3369:
                #0  0x00007f3ded49450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007f3ded496e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007f3dea1d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f3dea19d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f3dea1d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f3ded4978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007f3ded51b9bc __clone3 (libc.so.6 + 0x11b9bc)
                
                Stack trace of thread 3367:
                #0  0x00007f3ded49450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007f3ded496e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007f3dea1d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f3dea19d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f3dea1d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f3ded4978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007f3ded51b9bc __clone3 (libc.so.6 + 0x11b9bc)
                
                Stack trace of thread 3368:
                #0  0x00007f3ded49450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007f3ded496e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007f3dea1d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f3dea19d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f3dea1d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f3ded4978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007f3ded51b9bc __clone3 (libc.so.6 + 0x11b9bc)
                
                Stack trace of thread 3370:
                #0  0x00007f3ded49450e __futex_abstimed_wait_common (libc.so.6 + 0x9450e)
                #1  0x00007f3ded496e68 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x96e68)
                #2  0x00007f3dea1d31b9 cnd_wait (libgallium-25.0.7.so + 0x5d31b9)
                #3  0x00007f3dea19d16b util_queue_thread_func (libgallium-25.0.7.so + 0x59d16b)
                #4  0x00007f3dea1d30e7 impl_thrd_routine (libgallium-25.0.7.so + 0x5d30e7)
                #5  0x00007f3ded4978ee start_thread (libc.so.6 + 0x978ee)
                #6  0x00007f3ded51b9bc __clone3 (libc.so.6 + 0x11b9bc)
                
                Stack trace of thread 3373:
                #0  0x00007f3ded51961d syscall (libc.so.6 + 0x11961d)
                #1  0x00007f3dedbbb740 g_cond_wait (libglib-2.0.so.0 + 0x95740)
                #2  0x00007f3dedb4f7eb g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x297eb)
                #3  0x00007f3dedb4fca7 g_async_queue_pop (libglib-2.0.so.0 + 0x29ca7)
                #4  0x00007f3deccfe231 fc_thread_func (libpangoft2-1.0.so.0 + 0xe231)
                #5  0x00007f3dedbbbe59 g_thread_proxy (libglib-2.0.so.0 + 0x95e59)
                #6  0x00007f3ded4978ee start_thread (libc.so.6 + 0x978ee)
                #7  0x00007f3ded51b9bc __clone3 (libc.so.6 + 0x11b9bc)
                ELF object binary architecture: AMD x86-64

GNU gdb (GDB) 16.2
Copyright (C) 2024 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway...
(No debugging symbols found in /nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway)

warning: Can't open file anon_inode:i915.gem during file-backed mapping note processing

warning: Can't open file /memfd:wayland-shm (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:gdk-wayland (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:wayland-cursor (deleted) during file-backed mapping note processing
[New LWP 3353]
[New LWP 3366]
[New LWP 3365]
[New LWP 3369]
[New LWP 3367]
[New LWP 3368]
[New LWP 3370]
[New LWP 3373]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libthread_db.so.1".
Core was generated by `/nix/store/s8m1q30kn65l16h65q136ba4a5jd2q7r-sway-unwrapped-1.10.1/bin/sway'.
Program terminated with signal SIGABRT, Aborted.
#0  0x00007f3ded49984c in __pthread_kill_implementation ()
   from /nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libc.so.6
[Current thread is 1 (Thread 0x7f3dec8eeac0 (LWP 3353))]
warning: File "/nix/store/8gfq9pn1shnhi6mha2a56aa3ny7g9r6f-glib-2.84.3/lib/libgobject-2.0.so.0.8400.3-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/cf1a53iqg6ncnygl698c4v0l8qam5a2q-gcc-14.3.0-lib".
To enable execution of this file add
	add-auto-load-safe-path /nix/store/8gfq9pn1shnhi6mha2a56aa3ny7g9r6f-glib-2.84.3/lib/libgobject-2.0.so.0.8400.3-gdb.py
line to your configuration file "/home/shaun/.config/gdb/gdbinit".
To completely disable this security protection add
	set auto-load safe-path /
line to your configuration file "/home/shaun/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
	info "(gdb)Auto-loading safe path"
warning: File "/nix/store/8gfq9pn1shnhi6mha2a56aa3ny7g9r6f-glib-2.84.3/lib/libglib-2.0.so.0.8400.3-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/cf1a53iqg6ncnygl698c4v0l8qam5a2q-gcc-14.3.0-lib".

```
```
(gdb) bt
#0  0x00007f3ded49984c in __pthread_kill_implementation ()
   from /nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libc.so.6
#1  0x00007f3ded441406 in raise () from /nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libc.so.6
#2  0x00007f3ded42893a in abort () from /nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libc.so.6
#3  0x00007f3ded42885e in __assert_fail_base.cold ()
   from /nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libc.so.6
#4  0x00007f3ded4395e6 in __assert_fail ()
   from /nix/store/i3ibgfskl99qd8rslafbpaa1dmxdzh1z-glibc-2.40-66/lib/libc.so.6
#5  0x00007f3ded8c33f9 in wlr_render_pass_add_texture ()
   from /nix/store/xqj5fl0x0v3yh9l0h9mi817bfplvaza9-wlroots-0.18.2/lib/libwlroots-0.18.so
#6  0x00007f3ded8ffd42 in wlr_scene_output_build_state ()
   from /nix/store/xqj5fl0x0v3yh9l0h9mi817bfplvaza9-wlroots-0.18.2/lib/libwlroots-0.18.so
#7  0x00000000004236f6 in output_repaint_timer_handler.part ()
#8  0x0000000000423963 in handle_frame ()
#9  0x00007f3ded9bfc9c in wl_signal_emit_mutable ()
   from /nix/store/b3gdmzfivf8dx6c6lvix14fybyig2i4w-wayland-1.23.1/lib/libwayland-server.so.0
#10 0x00007f3ded9c1d4b in wl_event_loop_dispatch_idle ()
   from /nix/store/b3gdmzfivf8dx6c6lvix14fybyig2i4w-wayland-1.23.1/lib/libwayland-server.so.0
#11 0x00007f3ded9c1f72 in wl_event_loop_dispatch ()
   from /nix/store/b3gdmzfivf8dx6c6lvix14fybyig2i4w-wayland-1.23.1/lib/libwayland-server.so.0
#12 0x00007f3ded9bf635 in wl_display_run ()
   from /nix/store/b3gdmzfivf8dx6c6lvix14fybyig2i4w-wayland-1.23.1/lib/libwayland-server.so.0
#13 0x000000000041325a in main ()

```
