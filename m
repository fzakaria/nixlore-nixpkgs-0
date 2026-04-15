From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Wed, 15 Apr 2026 20:43:05 +0000
Message-ID: <474696.c4255326098@nixpkgs.nixlore.dev>
In-Reply-To: <474696@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#issuecomment-4255326098
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I nuked the shadPS4 and shadPS4-qt configs, tried running this PR from scratch, and it segfaults.

On a related note, launching shadps4-qt from the terminal complains about missing pipewire symbols.

```
~ shadps4-qt 
qt.multimedia.symbolsresolver: Couldn't load pipewire-0.3 library
qt.multimedia.symbolsresolver: Couldn't resolve pipewire-0.3 symbols
```

Segfault stacktraces:
```
           PID: 230473 (shadps4-qt)
           UID: 1000 (void)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2026-04-15 20:40:14 UTC (5s ago)
  Command Line: /run/current-system/sw/bin/shadps4-qt
    Executable: /nix/store/wy74md5avq408g11bkhyjcq366iwidd7-shadps4-qt-224/bin/shadps4-qt
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-net.shadps4.shadps4\x2dqtlauncher@606c772d211b443ab3c50fc35467842c.service
          Unit: user@1000.service
     User Unit: app-net.shadps4.shadps4\x2dqtlauncher@606c772d211b443ab3c50fc35467842c.service
         Slice: user-1000.slice
     Owner UID: 1000 (void)
       Boot ID: ade7ed4412d34bd89feb0b3aa2eb5a79
    Machine ID: 9dc36b05283e4a0d9de703e07c627dd7
      Hostname: apostle
       Storage: /var/lib/systemd/coredump/core.shadps4-qt.1000.ade7ed4412d34bd89feb0b3aa2eb5a79.230473.1776285614000000.zst (present)
  Size on Disk: 5.8M
       Message: Process 230473 (shadps4-qt) of user 1000 dumped core.
                
                Module /nix/store/wy74md5avq408g11bkhyjcq366iwidd7-shadps4-qt-224/bin/shadps4-qt without build-id.
                Module libjasper.so.7 without build-id.
                Module libLerc.so.4 without build-id.
                Module libtiff.so.6 without build-id.
                Module libmng.so.2 without build-id.
                Module libdav1d.so.7 without build-id.
                Module libyuv.so without build-id.
                Module libavif.so.16 without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module libjxl_cms.so.0.11 without build-id.
                Module libjxl_threads.so.0.11 without build-id.
                Module libjxl.so.0.11 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libImath-3_2.so.30 without build-id.
                Module libOpenEXRCore-3_3.so.32 without build-id.
                Module libIex-3_3.so.32 without build-id.
                Module libIlmThread-3_3.so.32 without build-id.
                Module libOpenEXR-3_3.so.32 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libwebp.so.7 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libatomic.so.1 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libnuma.so.1 without build-id.
                Module libaom.so.3 without build-id.
                Module libde265.so without build-id.
                Module libx265.so.215 without build-id.
                Module libheif.so.1 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libraw.so.23 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libkvantum.so without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libxml2.so.16 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libgbm.so.1 without build-id.
                Module libdrm.so.2 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libimobiledevice-glue-1.0.so.0 without build-id.
                Module libusbmuxd-2.0.so.7 without build-id.
                Module libltdl.so.7 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libplist-2.0.so.4 without build-id.
                Module libimobiledevice-1.0.so.6 without build-id.
                Module libcanberra.so.0 without build-id.
                Module libXrender.so.1 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libxcb-res.so.0 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libunistring.so.5 without build-id.
                Module libselinux.so.1 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libduktape.so.207 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libxcb.so.1 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libX11.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libEGL.so.1 without build-id.
                Module libvulkan.so without build-id.
                Module libproxy.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libpulse.so.0 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libfmt.so.12 without build-id.
                Stack trace of thread 230473:
                #0  0x00007fbe7d153dfd _ZNK9QLineEdit4textEv (libQt6Widgets.so.6 + 0x375dfd)
                #1  0x00005577d94da59e _ZN17GameInstallDialog4SaveEv (/nix/store/wy74md5avq408g11bkhyjcq366iwidd7-shadps4-qt-224/bin/shadps4-qt + 0x19e59e)
                #2  0x00007fbe7b201789 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22f789)
                #3  0x00007fbe7d1c25b0 _ZN23QDialogButtonBoxPrivate19handleButtonClickedEv (libQt6Widgets.so.6 + 0x3e45b0)
                #4  0x00007fbe7b201789 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22f789)
                #5  0x00007fbe7d0dc3ca _ZN15QAbstractButton7clickedEb (libQt6Widgets.so.6 + 0x2fe3ca)
                #6  0x00007fbe7d0dc683 _ZN22QAbstractButtonPrivate11emitClickedEv (libQt6Widgets.so.6 + 0x2fe683)
                #7  0x00007fbe7d0ddf93 _ZN22QAbstractButtonPrivate5clickEv (libQt6Widgets.so.6 + 0x2fff93)
                #8  0x00007fbe7d0de213 _ZN15QAbstractButton17mouseReleaseEventEP11QMouseEvent (libQt6Widgets.so.6 + 0x300213)
                #9  0x00007fbe7cff4178 _ZN7QWidget5eventEP6QEvent (libQt6Widgets.so.6 + 0x216178)
                #10 0x00007fbe7cf8544f _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a744f)
                #11 0x00007fbe7cf9025b _ZN12QApplication6notifyEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1b225b)
                #12 0x00007fbe7b191d28 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1bfd28)
                #13 0x00007fbe7cf8ea19 _ZN19QApplicationPrivate14sendMouseEventEP7QWidgetP11QMouseEventS1_S1_PS1_R8QPointerIS0_Ebb (libQt6Widgets.so.6 + 0x1b0a19)
                #14 0x00007fbe7d009bf2 _ZN13QWidgetWindow16handleMouseEventEP11QMouseEvent (libQt6Widgets.so.6 + 0x22bbf2)
                #15 0x00007fbe7d00ccc3 _ZN13QWidgetWindow5eventEP6QEvent (libQt6Widgets.so.6 + 0x22ecc3)
                #16 0x00007fbe7cf8544f _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a744f)
                #17 0x00007fbe7b191d28 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1bfd28)
                #18 0x00007fbe7b9329db _ZN22QGuiApplicationPrivate17processMouseEventEPN29QWindowSystemInterfacePrivate10MouseEventE (libQt6Gui.so.6 + 0x2109db)
                #19 0x00007fbe7b9a1304 _ZN22QWindowSystemInterface22sendWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Gui.so.6 + 0x27f304)
                #20 0x00007fbe7bf3c124 _ZL23userEventSourceDispatchP8_GSourcePFiPvES1_ (libQt6Gui.so.6 + 0x81a124)
                #21 0x00007fbe7a5a6bab g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62bab)
                #22 0x00007fbe7a5aa188 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66188)
                #23 0x00007fbe7a5aaa2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #24 0x00007fbe7b4d07cd _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4fe7cd)
                #25 0x00007fbe7b19fd2b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cdd2b)
                #26 0x00007fbe7d24deb7 _ZN7QDialog4execEv (libQt6Widgets.so.6 + 0x46feb7)
                #27 0x00005577d940f006 main (/nix/store/wy74md5avq408g11bkhyjcq366iwidd7-shadps4-qt-224/bin/shadps4-qt + 0xd3006)
                #28 0x00007fbe7aa44285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #29 0x00007fbe7aa44338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #30 0x00005577d940f455 _start (/nix/store/wy74md5avq408g11bkhyjcq366iwidd7-shadps4-qt-224/bin/shadps4-qt + 0xd3455)
                
                Stack trace of thread 230478:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab3084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007fbe7ab30d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007fbe7a5aa278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66278)
                #5  0x00007fbe7a5aaa2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #6  0x00007fbe7b4d07cd _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4fe7cd)
                #7  0x00007fbe7b19fd2b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cdd2b)
                #8  0x00007fbe7b2cca3a _ZN7QThread4execEv (libQt6Core.so.6 + 0x2faa3a)
                #9  0x00007fbe7a918881 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x45881)
                #10 0x00007fbe7b37b41f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #11 0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230479:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab3084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007fbe7ab3078e __poll (libc.so.6 + 0x11778e)
                #4  0x00007fbe761e6ac2 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x9bac2)
                #5  0x00007fbe7b37b41f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #6  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230480:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab3084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007fbe7ab3078e __poll (libc.so.6 + 0x11778e)
                #4  0x00007fbe761e6ac2 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x9bac2)
                #5  0x00007fbe7b37b41f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #6  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230482:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007fbe65183c49 cnd_wait (libgallium-26.0.4.so + 0x73ec49)
                #5  0x00007fbe6513761c util_queue_thread_func (libgallium-26.0.4.so + 0x6f261c)
                #6  0x00007fbe65183b78 impl_thrd_routine (libgallium-26.0.4.so + 0x73eb78)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230484:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007fbe65183c49 cnd_wait (libgallium-26.0.4.so + 0x73ec49)
                #5  0x00007fbe6513761c util_queue_thread_func (libgallium-26.0.4.so + 0x6f261c)
                #6  0x00007fbe65183b78 impl_thrd_routine (libgallium-26.0.4.so + 0x73eb78)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230483:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007fbe65183c49 cnd_wait (libgallium-26.0.4.so + 0x73ec49)
                #5  0x00007fbe6513761c util_queue_thread_func (libgallium-26.0.4.so + 0x6f261c)
                #6  0x00007fbe65183b78 impl_thrd_routine (libgallium-26.0.4.so + 0x73eb78)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230481:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007fbe65183c49 cnd_wait (libgallium-26.0.4.so + 0x73ec49)
                #5  0x00007fbe6513761c util_queue_thread_func (libgallium-26.0.4.so + 0x6f261c)
                #6  0x00007fbe65183b78 impl_thrd_routine (libgallium-26.0.4.so + 0x73eb78)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230485:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007fbe65183c49 cnd_wait (libgallium-26.0.4.so + 0x73ec49)
                #5  0x00007fbe6513761c util_queue_thread_func (libgallium-26.0.4.so + 0x6f261c)
                #6  0x00007fbe65183b78 impl_thrd_routine (libgallium-26.0.4.so + 0x73eb78)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230499:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab6400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00007fbe7b384093 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b2093)
                #5  0x00007fbe7b2d12ca _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2ff2ca)
                #6  0x00007fbe7b37b41f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230486:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007fbe65183c49 cnd_wait (libgallium-26.0.4.so + 0x73ec49)
                #5  0x00007fbe6513761c util_queue_thread_func (libgallium-26.0.4.so + 0x6f261c)
                #6  0x00007fbe65183b78 impl_thrd_routine (libgallium-26.0.4.so + 0x73eb78)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230498:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab6400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00007fbe7b384093 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b2093)
                #5  0x00007fbe7b2d12ca _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2ff2ca)
                #6  0x00007fbe7b37b41f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230501:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab6400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00007fbe7b384093 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b2093)
                #5  0x00007fbe7b2d12ca _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2ff2ca)
                #6  0x00007fbe7b37b41f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230500:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab6400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00007fbe7b384093 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b2093)
                #5  0x00007fbe7b2d12ca _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2ff2ca)
                #6  0x00007fbe7b37b41f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a941f)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 230487:
                #0  0x00007fbe7aabf922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007fbe7aab300c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007fbe7aab378c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007fbe7aab61ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007fbe65183c49 cnd_wait (libgallium-26.0.4.so + 0x73ec49)
                #5  0x00007fbe6513761c util_queue_thread_func (libgallium-26.0.4.so + 0x6f261c)
                #6  0x00007fbe65183b78 impl_thrd_routine (libgallium-26.0.4.so + 0x73eb78)
                #7  0x00007fbe7aab6d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007fbe7ab3e63c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```
