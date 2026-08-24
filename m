From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: librewolf: systematic crash on unlock session
Date: Mon, 24 Aug 2026 13:34:13 +0000
Message-ID: <550198.c5395969903@nixpkgs.nixlore.dev>
In-Reply-To: <550198@nixpkgs.nixlore.dev>
References: <550198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550198#issuecomment-5395969903
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been driving me insane recently. On unstable, 154.0-2.

```
 $ nixos-version
26.11.20260819.ffb3c9b (Zokor)
```

```
Operating System: NixOS 26.11
KDE Plasma Version: 6.7.4
KDE Frameworks Version: 6.29.0
Qt Version: 6.11.1
Kernel Version: 6.18.44 (64-bit)
Graphics Platform: Wayland
Processors: 16 × AMD Ryzen 7 PRO 7840U w/ Radeon 780M Graphics
Memory: 32 GiB of RAM (27.1 GiB usable)
Graphics Processor: AMD Radeon 780M Graphics
Manufacturer: LENOVO
Product Name: 21K5CTO1WW
System Version: ThinkPad P14s Gen 4
```

My system flake (public version): https://github.com/vs49688/nix-repo
`nix build 'github:vs49688/nix-repo?rev=caf863123689320aa2604eff5873d3729052e313#MORNINGSTAR'`

Seems related to https://blog.vladzahorodnii.com/2026/03/24/addressing-global-removal-race-in-wayland/, but I thought this had been fixed.


Different stacktrace, but same reproducer.
```
Aug 24 23:22:37 MORNINGSTAR kwin_wayland_wrapper[3204]: error in client communication (pid 1309529)
Aug 24 23:22:37 MORNINGSTAR librewolf[1309529]: Crash Annotation GraphicsCriticalError: |[0][GFX1-]: (kde) Wayland protocol error: wl_fixes#65: error 0: the given registry did not announce global 76
Aug 24 23:22:37 MORNINGSTAR librewolf[1309529]:  (t=10811.7) [GFX1-]: (kde) Wayland protocol error: wl_fixes#65: error 0: the given registry did not announce global 76
Aug 24 23:22:37 MORNINGSTAR systemd-coredump[1385693]: Process 1309529 (.librewolf-wrap) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Aug 24 23:22:37 MORNINGSTAR systemd[1]: Started Process Core Dump (PID 1385693/UID 0).
░░ Subject: A start job for unit systemd-coredump@3-16386-1385693_1385694-0.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit systemd-coredump@3-16386-1385693_1385694-0.service has finished successfully.
░░
░░ The job identifier is 51627.
Aug 24 23:22:37 MORNINGSTAR systemd[1]: Started Pass systemd-coredump journal entries to relevant user for potential DrKonqi handling.
░░ Subject: A start job for unit drkonqi-coredump-processor@3-16386-1385693_1385694-0.service has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit drkonqi-coredump-processor@3-16386-1385693_1385694-0.service has finished successfully.
░░
░░ The job identifier is 51644.
Aug 24 23:22:42 MORNINGSTAR systemd[3071]: Started LibreWolf - Web Browser.
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit UNIT has finished successfully.
░░
░░ The job identifier is 8146.
Aug 24 23:22:51 MORNINGSTAR systemd-coredump[1385695]: [🡕] Process 1309529 (.librewolf-wrap) of user 1000 dumped core.

                                                       Module libcanberra-pulse.so without build-id.
                                                       Module libltdl.so.7 without build-id.
                                                       Module libvorbisfile.so.3 without build-id.
                                                       Module libcanberra.so.0 without build-id.
                                                       Module libdav1d.so.7 without build-id.
                                                       Module librsvg-2.so.2 without build-id.
                                                       Module libpixbufloader_svg.so without build-id.
                                                       Module libtasn1.so.6 without build-id.
                                                       Module libnssckbi.so without build-id.
                                                       Module libfreeblpriv3.so without build-id.
                                                       Module libsoftokn3.so without build-id.
                                                       Module libGLX.so.0 without build-id.
                                                       Module libGL.so without build-id.
                                                       Module libGLdispatch.so.0 without build-id.
                                                       Module libEGL.so without build-id.
                                                       Module libpciaccess.so.0 without build-id.
                                                       Module liblzma.so.5 without build-id.
                                                       Module libdrm_intel.so.1 without build-id.
                                                       Module libdrm_amdgpu.so.1 without build-id.
                                                       Module libxcb-dri3.so.0 without build-id.
                                                       Module libxcb-xfixes.so.0 without build-id.
                                                       Module libxshmfence.so.1 without build-id.
                                                       Module libxcb-present.so.0 without build-id.
                                                       Module libxcb-sync.so.1 without build-id.
                                                       Module libxcb-randr.so.0 without build-id.
                                                       Module libsensors.so.5 without build-id.
                                                       Module libzstd.so.1 without build-id.
                                                       Module libdrm.so.2 without build-id.
                                                       Module libgbm.so.1 without build-id.
                                                       Module libmp3lame.so.0 without build-id.
                                                       Module libmpg123.so.0 without build-id.
                                                       Module libogg.so.0 without build-id.
                                                       Module libopus.so.0 without build-id.
                                                       Module libvorbisenc.so.2 without build-id.
                                                       Module libvorbis.so.0 without build-id.
                                                       Module libFLAC.so.14 without build-id.
                                                       Module libsndfile.so.1 without build-id.
                                                       Module libpulsecommon-17.0.so without build-id.
                                                       Module libpulse.so.0 without build-id.
                                                       Module libdconfsettings.so without build-id.
                                                       Module libsharpyuv.so.0 without build-id.
                                                       Module libX11-xcb.so.1 without build-id.
                                                       Module libvpx.so.12 without build-id.
                                                       Module libevent-2.1.so.7 without build-id.
                                                       Module libwebpdemux.so.2 without build-id.
                                                       Module libwebp.so.7 without build-id.
                                                       Module libnssutil3.so without build-id.
                                                       Module libnss3.so without build-id.
                                                       Module libsmime3.so without build-id.
                                                       Module libssl3.so without build-id.
                                                       Module libasound.so.2 without build-id.
                                                       Module libbrotlicommon.so.1 without build-id.
                                                       Module libXdmcp.so.6 without build-id.
                                                       Module libXau.so.6 without build-id.
                                                       Module libz.so.1 without build-id.
                                                       Module libbrotlidec.so.1 without build-id.
                                                       Module libbz2.so.1 without build-id.
                                                       Module libdatrie.so.1 without build-id.
                                                       Module libxml2.so.16 without build-id.
                                                       Module libjson-glib-1.0.so.0 without build-id.
                                                       Module libjpeg.so.62 without build-id.
                                                       Module libexpat.so.1 without build-id.
                                                       Module libxcb-shm.so.0 without build-id.
                                                       Module libxcb-render.so.0 without build-id.
                                                       Module libxcb.so.1 without build-id.
                                                       Module libXrender.so.1 without build-id.
                                                       Module libpng16.so.16 without build-id.
                                                       Module libgraphite2.so.3 without build-id.
                                                       Module libfreetype.so.6 without build-id.
                                                       Module libthai.so.0 without build-id.
                                                       Module libselinux.so.1 without build-id.
                                                       Module libffi.so.8 without build-id.
                                                       Module libpcre2-8.so.0 without build-id.
                                                       Module libXinerama.so.1 without build-id.
                                                       Module libXrandr.so.2 without build-id.
                                                       Module libXcomposite.so.1 without build-id.
                                                       Module libXdamage.so.1 without build-id.
                                                       Module libXcursor.so.1 without build-id.
                                                       Module libXext.so.6 without build-id.
                                                       Module libxkbcommon.so.0 without build-id.
                                                       Module libXfixes.so.3 without build-id.
                                                       Module libtinysparql-3.0.so.0 without build-id.
                                                       Module libX11.so.6 without build-id.
                                                       Module libXi.so.6 without build-id.
                                                       Module libepoxy.so.0 without build-id.
                                                       Module libfribidi.so.0 without build-id.
                                                       Module libfontconfig.so.1 without build-id.
                                                       Module libpangoft2-1.0.so.0 without build-id.
                                                       Module libharfbuzz.so.0 without build-id.
                                                       Module libpango-1.0.so.0 without build-id.
                                                       Module libpangocairo-1.0.so.0 without build-id.
                                                       Module libnspr4.so without build-id.
                                                       Module libplc4.so without build-id.
                                                       Module libplds4.so without build-id.
                                                       Module libgcc_s.so.1 without build-id.
                                                       Module libstdc++.so.6 without build-id.
                                                       Stack trace of thread 1309621:
                                                       #0  0x00007ec6f907cecc __pthread_kill_implementation (libc.so.6 + 0x9eecc)
                                                       #1  0x00007ec6f902016e raise (libc.so.6 + 0x4216e)
                                                       #2  0x00007ec6eb801aa1 _ZN13nsProfileLock18FatalSignalHandlerEiP9siginfo_tPv (libxul.so + 0x8873aa1)
                                                       #3  0x00007ec6ebc9c922 _ZL15WasmTrapHandleriP9siginfo_tPv (libxul.so + 0x8d0e922)
                                                       #4  0x00007ec6f90202a0 __restore_rt (libc.so.6 + 0x422a0)
                                                       #5  0x00007ec6eb206d8e _ZN7mozilla6widgetL12WlLogHandlerEPKcP13__va_list_tag (libxul.so + 0x8278d8e)
                                                       #6  0x00007ec6ee7b707e wl_log (libwayland-client.so.0 + 0xe07e)
                                                       #7  0x00007ec6ee7b081a display_handle_error (libwayland-client.so.0 + 0x781a)
                                                       #8  0x00007ec6ee6ab052 ffi_call_unix64 (libffi.so.8 + 0xe052)
                                                       #9  0x00007ec6ee6a802e ffi_call_int (libffi.so.8 + 0xb02e)
                                                       #10 0x00007ec6ee6a94e5 ffi_call (libffi.so.8 + 0xc4e5)
                                                       #11 0x00007ec6ee7b5bcc wl_closure_invoke (libwayland-client.so.0 + 0xcbcc)
                                                       #12 0x00007ec6ee7b110c dispatch_event (libwayland-client.so.0 + 0x810c)
                                                       #13 0x00007ec6ee7b250f wl_display_dispatch_queue_pending (libwayland-client.so.0 + 0x950f)
                                                       #14 0x00007ec6ee7b29ca wl_display_dispatch_queue_timeout (libwayland-client.so.0 + 0x99ca)
                                                       #15 0x00007ec6ee7b2a8b wl_display_dispatch_queue (libwayland-client.so.0 + 0x9a8b)
                                                       #16 0x00007ec6ee7b35cb wl_display_roundtrip_queue (libwayland-client.so.0 + 0xa5cb)
                                                       #17 0x00007ec6c037908c dri2_wl_create_window_surface (libEGL_mesa.so.0 + 0x2f08c)
                                                       #18 0x00007ec6c036c660 dri2_create_window_surface (libEGL_mesa.so.0 + 0x22660)
                                                       #19 0x00007ec6c035dc77 _eglCreateWindowSurfaceCommon (libEGL_mesa.so.0 + 0x13c77)
                                                       #20 0x00007ec6e9255329 _ZN7mozilla2glL29CreateSurfaceFromNativeWindowERNS0_10EglDisplayEPvS3_ (libxul.so + 0x62c7329)
                                                       #21 0x00007ec6e92569d7 _ZN7mozilla2gl12GLContextEGL35CreateEGLSurfaceForCompositorWidgetEPNS_6widget16CompositorWidgetEPv (libxul.so + 0x62c89d7)
                                                       #22 0x00007ec6e94c2a5b _ZN7mozilla2wr19RenderCompositorEGL16CreateEGLSurfaceEv (libxul.so + 0x6534a5b)
                                                       #23 0x00007ec6e94c2c3a _ZN7mozilla2wr19RenderCompositorEGLC2ERK6RefPtrINS_6widget16CompositorWidgetEEOS2_INS_2gl9GLContextEE (libxul.so + 0x6534c3a)
                                                       #24 0x00007ec6e8299bc4 _ZN7mozilla2wr19RenderCompositorEGL6CreateERK6RefPtrINS_6widget16CompositorWidgetEER12nsTSubstringIcE (libxul.so + 0x530bbc4)
                                                       #25 0x00007ec6e8299c6c _ZN7mozilla2wr16RenderCompositor6CreateERK6RefPtrINS_6widget16CompositorWidgetEER12nsTSubstringIcE (libxul.so + 0x530bc6c)
                                                       #26 0x00007ec6e829843d _ZN7mozilla6detail21ProxyFunctionRunnableIZNS_2wr12WebRenderAPI6CreateE6RefPtrINS_6layers22CompositorBridgeParentEES4_INS_6widget16CompositorWidgetEERKNS2_10WrWindowIdENS_3gfx12IntSizeTypedINS_17LayoutDevicePixelEEENS5_10WindowKindEE3$_0NS_10MozPromiseIS4_IS3_E9nsTStringIcELb1EEEE3RunEv (libxul.so + 0x530a43d)
                                                       #27 0x00007ec6e685be1c _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cde1c)
                                                       #28 0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #29 0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #30 0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #31 0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #32 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #33 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309547:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f90f41ce __poll (libc.so.6 + 0x1161ce)
                                                       #4  0x00007ec6eb20bb72 _ZN12WaylandProxy15PollConnectionsEv (libxul.so + 0x827db72)
                                                       #5  0x00007ec6eb20be84 _ZN12WaylandProxy3RunEv (libxul.so + 0x827de84)
                                                       #6  0x00007ec6eb20bfde _ZN12WaylandProxy14RunProxyThreadEPS_ (libxul.so + 0x827dfde)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309542:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f90f47be read (libc.so.6 + 0x1167be)
                                                       #4  0x00007ec6e7f6f57f _ZL29AsyncSignalControlThreadEntryPv (libxul.so + 0x4fe157f)
                                                       #5  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #6  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309543:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6ef3413d7 g_cond_wait (libglib-2.0.so.0 + 0x9a3d7)
                                                       #2  0x00007ec6ef2d106c g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06c)
                                                       #3  0x00007ec6ef341e64 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9ae64)
                                                       #4  0x00007ec6ef341bae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                                                       #5  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #6  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309544:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f90f4776 ppoll (libc.so.6 + 0x116776)
                                                       #4  0x00007ec6ef30d2c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                                                       #5  0x00007ec6ef30da9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                                                       #6  0x00007ec6ef30daf1 glib_worker_main (libglib-2.0.so.0 + 0x66af1)
                                                       #7  0x00007ec6ef341bae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                                                       #8  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #9  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309550:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f90f4776 ppoll (libc.so.6 + 0x116776)
                                                       #4  0x00007ec6ef30d2c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                                                       #5  0x00007ec6ef30da9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                                                       #6  0x00007ec6e273286d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                                                       #7  0x00007ec6ef341bae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                                                       #8  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #9  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309553:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9102375 epoll_wait (libc.so.6 + 0x124375)
                                                       #4  0x00007ec6e2b4e865 epoll_dispatch (libevent-2.1.so.7 + 0x2e865)
                                                       #5  0x00007ec6e2b445b8 event_base_loop (libevent-2.1.so.7 + 0x245b8)
                                                       #6  0x00007ec6e6f99e42 _ZN4base19MessagePumpLibevent3RunEPNS_11MessagePump8DelegateE (libxul.so + 0x400be42)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f6f8a5 _ZN4base6Thread10ThreadMainEv (libxul.so + 0x4fe18a5)
                                                       #9  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309551:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e8a3d15a _RNvNtNtNtNtCs82cP7IqP7wY_3std3sys3pal4unix5futex10futex_wait (libxul.so + 0x5aaf15a)
                                                       #2  0x00007ec6e750e6e2 _RNvNtNtCs82cP7IqP7wY_3std6thread9functions4park (libxul.so + 0x45806e2)
                                                       #3  0x00007ec6e750c9a4 _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCINvNtCsdoxeMsjhCpd_10glean_core6thread5spawnNCNvMs1_NtB1e_10dispatcherNtB1Z_10Dispatcher3new0uE0uEB1e_ (libxul.so + 0x457e9a4)
                                                       #4  0x00007ec6e86c8845 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCINvNtCsdoxeMsjhCpd_10glean_core6thread5spawnNCNvMs1_NtB1a_10dispatcherNtB1V_10Dispatcher3new0uE0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1a_ (libxul.so + 0x573a845)
                                                       #5  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #6  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #7  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309549:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f90f4776 ppoll (libc.so.6 + 0x116776)
                                                       #4  0x00007ec6ef30d2c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                                                       #5  0x00007ec6ef30dcf7 g_main_loop_run (libglib-2.0.so.0 + 0x66cf7)
                                                       #6  0x00007ec6ef16cd0e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x142d0e)
                                                       #7  0x00007ec6ef341bae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                                                       #8  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #9  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309585:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e686388e _ZN7mozilla20ThreadFuncPoolThreadEPv (libxul.so + 0x38d588e)
                                                       #6  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309703:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9102375 epoll_wait (libc.so.6 + 0x124375)
                                                       #4  0x00007ec6e86cbfb6 _RNvMNtCs33uCloSTPbh_3mio4pollNtB2_4Poll4poll (libxul.so + 0x573dfb6)
                                                       #5  0x00007ec6e86cacac _RNvMs_NtCshZpZYT6SpUJ_9audioipc27ipccoreNtB4_9EventLoop4poll (libxul.so + 0x573ccac)
                                                       #6  0x00007ec6e86c9cea _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCINvMs5_NtCshZpZYT6SpUJ_9audioipc27ipccoreNtB1g_15EventLoopThread3newNCNvCs1IZnYs06sOz_16audioipc2_server12init_threadss1_0NCB2h_s2_0E0INtNtCs6nm8tU1dKu4_4core6result6ResultuNtNtNtB6_2io5error5ErrorEEB2j_ (libxul.so + 0x573bcea)
                                                       #7  0x00007ec6e86c9be6 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCINvMs5_NtCshZpZYT6SpUJ_9audioipc27ipccoreNtB1c_15EventLoopThread3newNCNvCs1IZnYs06sOz_16audioipc2_server12init_threadss1_0NCB2d_s2_0E0INtNtCs6nm8tU1dKu4_4core6result6ResultuNtNtNtBd_2io5error5ErrorEEs_0INtNtNtB3k_3ops8function6FnOnceuE9call_once6vtableB2f_ (libxul.so + 0x573bbe6)
                                                       #8  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #9  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #10 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1321909:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9102375 epoll_wait (libc.so.6 + 0x124375)
                                                       #4  0x00007ec6e86cbfb6 _RNvMNtCs33uCloSTPbh_3mio4pollNtB2_4Poll4poll (libxul.so + 0x573dfb6)
                                                       #5  0x00007ec6e86cacac _RNvMs_NtCshZpZYT6SpUJ_9audioipc27ipccoreNtB4_9EventLoop4poll (libxul.so + 0x573ccac)
                                                       #6  0x00007ec6e86c9913 _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCINvMs5_NtCshZpZYT6SpUJ_9audioipc27ipccoreNtB1g_15EventLoopThread3newNCNvXs1_NtCs2L3D7d6Dp45_16audioipc2_client7contextNtB2n_13ClientContextNtNtCsfdAnL45ewDB_13cubeb_backend6traits10ContextOps4inits4_0NCB2h_s5_0E0INtNtCs6nm8tU1dKu4_4core6result6ResultuNtNtNtB6_2io5error5ErrorEEB2p_ (libxul.so + 0x573b913)
                                                       #7  0x00007ec6e86c9826 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCINvMs5_NtCshZpZYT6SpUJ_9audioipc27ipccoreNtB1c_15EventLoopThread3newNCNvXs1_NtCs2L3D7d6Dp45_16audioipc2_client7contextNtB2j_13ClientContextNtNtCsfdAnL45ewDB_13cubeb_backend6traits10ContextOps4inits4_0NCB2d_s5_0E0INtNtCs6nm8tU1dKu4_4core6result6ResultuNtNtNtBd_2io5error5ErrorEEs_0INtNtNtB4A_3ops8function6FnOnceuE9call_once6vtableB2l_ (libxul.so + 0x573b826)
                                                       #8  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #9  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #10 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309791:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e883100b _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar12wait_timeout (libxul.so + 0x58a300b)
                                                       #2  0x00007ec6e88309a2 _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCINvNtCsdoxeMsjhCpd_10glean_core6thread5spawnNCINvNtB1e_9scheduler15start_schedulerNtB1W_25GleanMetricsPingSubmitterE0uE0uEB1e_ (libxul.so + 0x58a29a2)
                                                       #3  0x00007ec6e8830868 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCINvNtCsdoxeMsjhCpd_10glean_core6thread5spawnNCINvNtB1a_9scheduler15start_schedulerNtB1S_25GleanMetricsPingSubmitterE0uE0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1a_ (libxul.so + 0x58a2868)
                                                       #4  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #5  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #6  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309643:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309631:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8db3 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573adb3)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309571:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8b91 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNvNtCs6BLbzz5b7l2_5style17global_style_data12thread_spawn0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB19_ (libxul.so + 0x573ab91)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309566:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309601:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9103fa1 recvmsg (libc.so.6 + 0x125fa1)
                                                       #4  0x00007ec6e7464a06 _ZN7mozilla19SandboxBrokerCommon10RecvWithFdEiPK5iovecmPi (libxul.so + 0x44d6a06)
                                                       #5  0x00007ec6e745ad79 _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x44ccd79)
                                                       #6  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1385691:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
                                                       #4  0x00005622986eac0d _ZN7mozilla6detail21ConditionVariableImpl8wait_forERNS0_9MutexImplERKNS_16BaseTimeDurationINS_27TimeDurationValueCalculatorEEE (librewolf + 0x84c0d)
                                                       #5  0x00007ec6e6f934bd _ZN12nsThreadPool3RunEv (libxul.so + 0x40054bd)
                                                       #6  0x00007ec6e685be1c _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cde1c)
                                                       #7  0x00007ec6e685a26e _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc26e)
                                                       #8  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #9  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #10 0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #11 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #12 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309555:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f90f41ce __poll (libc.so.6 + 0x1161ce)
                                                       #4  0x00007ec6e850e3b1 _ZN7mozilla3net14NetlinkService3RunEv (libxul.so + 0x55803b1)
                                                       #5  0x00007ec6e685be1c _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cde1c)
                                                       #6  0x00007ec6e685a26e _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc26e)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309713:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309607:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00007ec6ce632c09 cnd_wait (libgallium-26.2.0.so + 0x750c09)
                                                       #5  0x00007ec6ce5e60ec util_queue_thread_func (libgallium-26.2.0.so + 0x7040ec)
                                                       #6  0x00007ec6ce632b38 impl_thrd_routine (libgallium-26.2.0.so + 0x750b38)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309557:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1324362:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9103fa1 recvmsg (libc.so.6 + 0x125fa1)
                                                       #4  0x00007ec6e7464a06 _ZN7mozilla19SandboxBrokerCommon10RecvWithFdEiPK5iovecmPi (libxul.so + 0x44d6a06)
                                                       #5  0x00007ec6e745b27e _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x44cd27e)
                                                       #6  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309608:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00007ec6ce632c09 cnd_wait (libgallium-26.2.0.so + 0x750c09)
                                                       #5  0x00007ec6ce5e60ec util_queue_thread_func (libgallium-26.2.0.so + 0x7040ec)
                                                       #6  0x00007ec6ce632b38 impl_thrd_routine (libgallium-26.2.0.so + 0x750b38)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1363747:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e8a3d15a _RNvNtNtNtNtCs82cP7IqP7wY_3std3sys3pal4unix5futex10futex_wait (libxul.so + 0x5aaf15a)
                                                       #2  0x00007ec6e750e6e2 _RNvNtNtCs82cP7IqP7wY_3std6thread9functions4park (libxul.so + 0x45806e2)
                                                       #3  0x00007ec6e750e868 _RNCNvMs1_NtNtCs5jPPFq2mfZC_17crossbeam_channel7flavors4listINtB7_7ChannelNtNtCsi4QJn6ScnHr_9webrender10render_api6ApiMsgE4recvs_0B1d_ (libxul.so + 0x4580868)
                                                       #4  0x00007ec6e750ec96 _RNvMsa_NtCs5jPPFq2mfZC_17crossbeam_channel7channelINtB5_8ReceiverNtNtCsi4QJn6ScnHr_9webrender10render_api6ApiMsgE4recvB15_ (libxul.so + 0x4580c96)
                                                       #5  0x00007ec6e74f8548 _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNvNtNtCsi4QJn6ScnHr_9webrender8renderer4init25create_webrender_instances4_0uEB1f_ (libxul.so + 0x456a548)
                                                       #6  0x00007ec6e86c8a58 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNvNtNtCsi4QJn6ScnHr_9webrender8renderer4init25create_webrender_instances4_0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573aa58)
                                                       #7  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #8  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #9  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309582:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e686388e _ZN7mozilla20ThreadFuncPoolThreadEPv (libxul.so + 0x38d588e)
                                                       #6  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309568:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8b91 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNvNtCs6BLbzz5b7l2_5style17global_style_data12thread_spawn0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB19_ (libxul.so + 0x573ab91)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309763:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309624:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8db3 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573adb3)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309583:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e686388e _ZN7mozilla20ThreadFuncPoolThreadEPv (libxul.so + 0x38d588e)
                                                       #6  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1363745:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e8a3d15a _RNvNtNtNtNtCs82cP7IqP7wY_3std3sys3pal4unix5futex10futex_wait (libxul.so + 0x5aaf15a)
                                                       #2  0x00007ec6e750e6e2 _RNvNtNtCs82cP7IqP7wY_3std6thread9functions4park (libxul.so + 0x45806e2)
                                                       #3  0x00007ec6e7510a0b _RNCNvMs1_NtNtCs5jPPFq2mfZC_17crossbeam_channel7flavors4listINtB7_7ChannelNtNtCsi4QJn6ScnHr_9webrender20scene_builder_thread19SceneBuilderRequestE4recvs_0B1d_ (libxul.so + 0x4582a0b)
                                                       #4  0x00007ec6e750fb9e _RNvMsa_NtCs5jPPFq2mfZC_17crossbeam_channel7channelINtB5_8ReceiverNtNtCsi4QJn6ScnHr_9webrender20scene_builder_thread19SceneBuilderRequestE4recvB15_ (libxul.so + 0x4581b9e)
                                                       #5  0x00007ec6e751995c _RNvMs0_NtCsi4QJn6ScnHr_9webrender20scene_builder_threadNtB5_18SceneBuilderThread3run (libxul.so + 0x458b95c)
                                                       #6  0x00007ec6e8781204 _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNvNtNtCsi4QJn6ScnHr_9webrender8renderer4init25create_webrender_instances0_0uEB1f_ (libxul.so + 0x57f3204)
                                                       #7  0x00007ec6e86c8978 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNvNtNtCsi4QJn6ScnHr_9webrender8renderer4init25create_webrender_instances0_0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573a978)
                                                       #8  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #9  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #10 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1310136:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e746a8e5 _ZN7mozilla3dom13WorkerPrivate9DoRunLoopEP9JSContext (libxul.so + 0x44dc8e5)
                                                       #6  0x00007ec6e7aa77fd _ZN7mozilla3dom15workerinternals12_GLOBAL__N_127WorkerThreadPrimaryRunnable3RunEv (libxul.so + 0x4b197fd)
                                                       #7  0x00007ec6e685be1c _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cde1c)
                                                       #8  0x00007ec6e685a26e _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc26e)
                                                       #9  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #10 0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #11 0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #12 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #13 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1321908:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f90f41ce __poll (libc.so.6 + 0x1161ce)
                                                       #4  0x00007ec6d1be46e4 poll_func (libpulse.so.0 + 0x386e4)
                                                       #5  0x00007ec6d1bd5001 pa_mainloop_poll (libpulse.so.0 + 0x29001)
                                                       #6  0x00007ec6d1bd5701 pa_mainloop_iterate (libpulse.so.0 + 0x29701)
                                                       #7  0x00007ec6d1bd57d0 pa_mainloop_run (libpulse.so.0 + 0x297d0)
                                                       #8  0x00007ec6d1be47c9 thread (libpulse.so.0 + 0x387c9)
                                                       #9  0x00007ec6d1b88c67 internal_thread_func (libpulsecommon-17.0.so + 0x61c67)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309630:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8db3 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573adb3)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309627:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8db3 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573adb3)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309628:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8db3 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573adb3)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309577:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1310227:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00007ec6ce632c09 cnd_wait (libgallium-26.2.0.so + 0x750c09)
                                                       #5  0x00007ec6ce5e60ec util_queue_thread_func (libgallium-26.2.0.so + 0x7040ec)
                                                       #6  0x00007ec6ce632b38 impl_thrd_routine (libgallium-26.2.0.so + 0x750b38)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309641:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00007ec6ce632c09 cnd_wait (libgallium-26.2.0.so + 0x750c09)
                                                       #5  0x00007ec6ce5e60ec util_queue_thread_func (libgallium-26.2.0.so + 0x7040ec)
                                                       #6  0x00007ec6ce632b38 impl_thrd_routine (libgallium-26.2.0.so + 0x750b38)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1324415:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e8a3d15a _RNvNtNtNtNtCs82cP7IqP7wY_3std3sys3pal4unix5futex10futex_wait (libxul.so + 0x5aaf15a)
                                                       #2  0x00007ec6e750e6e2 _RNvNtNtCs82cP7IqP7wY_3std6thread9functions4park (libxul.so + 0x45806e2)
                                                       #3  0x00007ec6e7510a0b _RNCNvMs1_NtNtCs5jPPFq2mfZC_17crossbeam_channel7flavors4listINtB7_7ChannelNtNtCsi4QJn6ScnHr_9webrender20scene_builder_thread19SceneBuilderRequestE4recvs_0B1d_ (libxul.so + 0x4582a0b)
                                                       #4  0x00007ec6e750fb9e _RNvMsa_NtCs5jPPFq2mfZC_17crossbeam_channel7channelINtB5_8ReceiverNtNtCsi4QJn6ScnHr_9webrender20scene_builder_thread19SceneBuilderRequestE4recvB15_ (libxul.so + 0x4581b9e)
                                                       #5  0x00007ec6e751995c _RNvMs0_NtCsi4QJn6ScnHr_9webrender20scene_builder_threadNtB5_18SceneBuilderThread3run (libxul.so + 0x458b95c)
                                                       #6  0x00007ec6e8781204 _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNvNtNtCsi4QJn6ScnHr_9webrender8renderer4init25create_webrender_instances0_0uEB1f_ (libxul.so + 0x57f3204)
                                                       #7  0x00007ec6e86c8978 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNvNtNtCsi4QJn6ScnHr_9webrender8renderer4init25create_webrender_instances0_0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573a978)
                                                       #8  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #9  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #10 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1358818:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9103fa1 recvmsg (libc.so.6 + 0x125fa1)
                                                       #4  0x00007ec6e7464a06 _ZN7mozilla19SandboxBrokerCommon10RecvWithFdEiPK5iovecmPi (libxul.so + 0x44d6a06)
                                                       #5  0x00007ec6e745b27e _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x44cd27e)
                                                       #6  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309529:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eacb7 _ZN7mozilla6detail21ConditionVariableImpl8wait_forERNS0_9MutexImplERKNS_16BaseTimeDurationINS_27TimeDurationValueCalculatorEEE (librewolf + 0x84cb7)
                                                       #5  0x00007ec6e7ca2f5e _ZN7mozilla3ipc9IProtocol11ChannelSendESt10unique_ptrIN3IPC7MessageESt14default_deleteIS4_EEPS7_ (libxul.so + 0x4d14f5e)
                                                       #6  0x00007ec6e822afb1 _ZN7mozilla6layers21PWebRenderBridgeChild19SendEnsureConnectedEPNS0_24TextureFactoryIdentifierEPNS_5MaybeINS_2wr11IdNamespaceEEEP9nsTStringIcE (libxul.so + 0x529cfb1)
                                                       #7  0x00007ec6e822ae34 _ZN7mozilla6layers20WebRenderBridgeChild19SendEnsureConnectedEPNS0_24TextureFactoryIdentifierEPNS_5MaybeINS_2wr11IdNamespaceEEEP9nsTStringIcE (libxul.so + 0x529ce34)
                                                       #8  0x00007ec6e822ab48 _ZN7mozilla6layers21WebRenderLayerManager10InitializeEPNS0_24TextureFactoryIdentifierER9nsTStringIcE (libxul.so + 0x529cb48)
                                                       #9  0x00007ec6e8226302 _ZN9nsIWidget23CreateCompositorSessionEiiPN7mozilla6layers17CompositorOptionsE (libxul.so + 0x5298302)
                                                       #10 0x00007ec6e8145306 _ZN9nsIWidget16CreateCompositorEii (libxul.so + 0x51b7306)
                                                       #11 0x00007ec6e8145148 _ZN9nsIWidget17GetWindowRendererEv (libxul.so + 0x51b7148)
                                                       #12 0x00007ec6e80bbe29 _ZN7mozilla6layout20RemoteLayerTreeOwner10InitializeEPNS_3dom13BrowserParentE (libxul.so + 0x512de29)
                                                       #13 0x00007ec6e80bb0be _ZN7mozilla3dom13BrowserParent13InitRenderingEv (libxul.so + 0x512d0be)
                                                       #14 0x00007ec6e80b8aa3 _ZN13nsFrameLoader24TryRemoteBrowserInternalEv (libxul.so + 0x512aaa3)
                                                       #15 0x00007ec6e77e6c56 _ZN13nsFrameLoader15ShowRemoteFrameEP18nsSubDocumentFrame (libxul.so + 0x4858c56)
                                                       #16 0x00007ec6e77e7467 _ZN13nsFrameLoader4ShowEP18nsSubDocumentFrame (libxul.so + 0x4859467)
                                                       #17 0x00007ec6e77e5a8f _ZN18nsSubDocumentFrame10ShowViewerEv (libxul.so + 0x4857a8f)
                                                       #18 0x00007ec6e77e59af _ZN14AsyncFrameInit3RunEv (libxul.so + 0x48579af)
                                                       #19 0x00007ec6e6b87225 _ZN7mozilla9PresShell27DoFlushPendingNotificationsENS_14ChangesToFlushE (libxul.so + 0x3bf9225)
                                                       #20 0x00007ec6e6347e9b _ZN7mozilla3dom8Document25FlushPendingNotificationsENS_14ChangesToFlushE (libxul.so + 0x33b9e9b)
                                                       #21 0x00007ec6e80b8654 _ZN13nsFrameLoader24TryRemoteBrowserInternalEv (libxul.so + 0x512a654)
                                                       #22 0x00007ec6e9769ea9 _ZN13nsFrameLoader16TryRemoteBrowserEv (libxul.so + 0x67dbea9)
                                                       #23 0x00007ec6e7d29c19 _ZN13nsFrameLoader26ReallyStartLoadingInternalEv (libxul.so + 0x4d9bc19)
                                                       #24 0x00007ec6e7d290b7 _ZN7mozilla3dom8Document35MaybeInitializeFinalizeFrameLoadersEv (libxul.so + 0x4d9b0b7)
                                                       #25 0x00007ec6e68c19bc _ZN7mozilla6detail18RunnableMethodImplIPNS_11PreferencesEMS2_F8nsresultvELb1ELNS_12RunnableKindE0EJEE3RunEv (libxul.so + 0x39339bc)
                                                       #26 0x00007ec6e6b49ac8 _ZN7nsINode21ReplaceOrInsertBeforeEbPS_S0_22MutationEffectOnScriptRN7mozilla11ErrorResultE (libxul.so + 0x3bbbac8)
                                                       #27 0x00007ec6e6b3adef _ZN7mozilla3dom12Node_BindingL11appendChildEP9JSContextN2JS6HandleIP8JSObjectEEPvRK19JSJitMethodCallArgs (libxul.so + 0x3bacdef)
                                                       #28 0x00007ec6e6a6d266 _ZN7mozilla3dom14binding_detail13GenericMethodINS1_16NormalThisPolicyENS1_15ThrowExceptionsEEEbP9JSContextjPN2JS5ValueE (libxul.so + 0x3adf266)
                                                       #29 0x00007ec6e72dba2d _ZN2js9InterpretEP9JSContextRNS_8RunStateE (libxul.so + 0x434da2d)
                                                       #30 0x00007ec6e72eb171 _ZN2js13CallFromStackEP9JSContextRKN2JS8CallArgsENS_10CallReasonE (libxul.so + 0x435d171)
                                                       #31 0x00007ec6e72e9e70 _ZN2js3jit14DoCallFallbackEP9JSContextPNS0_13BaselineFrameEPNS0_14ICFallbackStubEjPN2JS5ValueENS7_13MutableHandleIS8_EE (libxul.so + 0x435be70)
                                                       #32 0x00001960fa885804 n/a (n/a + 0x0)
                                                       #33 0x00001960fa88b6f6 n/a (n/a + 0x0)
                                                       #34 0x00001960fa88da5c n/a (n/a + 0x0)
                                                       #35 0x00001960fa8833be n/a (n/a + 0x0)
                                                       #36 0x00007ec6e68a2c04 _ZN2js3jit13MaybeEnterJitEP9JSContextRNS_8RunStateE (libxul.so + 0x3914c04)
                                                       #37 0x00007ec6e72daec2 _ZN2js9InterpretEP9JSContextRNS_8RunStateE (libxul.so + 0x434cec2)
                                                       #38 0x00007ec6e640e3c1 _ZN2js4CallEP9JSContextN2JS6HandleINS2_5ValueEEES5_RKNS_13AnyInvokeArgsENS2_13MutableHandleIS4_EENS_10CallReasonE (libxul.so + 0x34803c1)
                                                       #39 0x00007ec6e640d319 _ZN2JS4CallEP9JSContextNS_6HandleINS_5ValueEEES4_RKNS_16HandleValueArrayENS_13MutableHandleIS3_EE (libxul.so + 0x347f319)
                                                       #40 0x00007ec6e6a660fc _ZN7mozilla3dom19EventHandlerNonNull4CallERNS0_18BindingCallContextEN2JS6HandleINS4_5ValueEEERNS0_5EventENS4_13MutableHandleIS6_EERNS_11ErrorResultE (libxul.so + 0x3ad80fc)
                                                       #41 0x00007ec6e6a655c2 _ZN7mozilla14JSEventHandler11HandleEventEPNS_3dom5EventE (libxul.so + 0x3ad75c2)
                                                       #42 0x00007ec6e6a5dbd3 _ZN7mozilla20EventTargetChainItem11HandleEventERNS_21EventChainPostVisitorERNS_19ELMCreationDetectorE (libxul.so + 0x3acfbd3)
                                                       #43 0x00007ec6e6a544f3 _ZN7mozilla20EventTargetChainItem22HandleEventTargetChainER8nsTArrayIS0_ERNS_21EventChainPostVisitorEPNS_24EventDispatchingCallbackERNS_19ELMCreationDetectorE (libxul.so + 0x3ac64f3)
                                                       #44 0x00007ec6e6b1e85e _ZN7mozilla15EventDispatcher8DispatchEPNS_3dom11EventTargetEP13nsPresContextPNS_11WidgetEventEPNS1_5EventEP13nsEventStatusPNS_24EventDispatchingCallbackEP8nsTArrayIS3_E (libxul.so + 0x3b9085e)
                                                       #45 0x00007ec6e707170a _ZN7mozilla17EventStateManager35DispatchMouseOrPointerBoundaryEventEPNS_16WidgetMouseEventENS_12EventMessageEP10nsIContentS5_ (libxul.so + 0x40e370a)
                                                       #46 0x00007ec6e7322322 _ZN7mozilla17EventStateManager15NotifyMouseOverEPNS_16WidgetMouseEventEP10nsIContent (libxul.so + 0x4394322)
                                                       #47 0x00007ec6e7321c42 _ZN7mozilla17EventStateManager22GenerateMouseEnterExitEPNS_16WidgetMouseEventE (libxul.so + 0x4393c42)
                                                       #48 0x00007ec6e731f419 _ZN7mozilla17EventStateManager14PreHandleEventEP13nsPresContextPNS_11WidgetEventEP8nsIFrameP10nsIContentP13nsEventStatusS8_ (libxul.so + 0x4391419)
                                                       #49 0x00007ec6e706789e _ZN7mozilla9PresShell12EventHandler31HandleEventWithCurrentEventInfoEPNS_11WidgetEventEP13nsEventStatusbP10nsIContent (libxul.so + 0x40d989e)
                                                       #50 0x00007ec6e706ea9a _ZN7mozilla9PresShell12EventHandler11HandleEventER13AutoWeakFramePNS_14WidgetGUIEventEbP13nsEventStatus (libxul.so + 0x40e0a9a)
                                                       #51 0x00007ec6e706d506 _ZN7mozilla9PresShell11HandleEventEP8nsIFramePNS_14WidgetGUIEventEbP13nsEventStatus (libxul.so + 0x40df506)
                                                       #52 0x00007ec6e706d276 _ZN7mozilla23PresShellWidgetListener11HandleEventEPNS_14WidgetGUIEventE (libxul.so + 0x40df276)
                                                       #53 0x00007ec6e8148d03 _ZN9nsIWidget28ProcessUntransformedAPZEventEPN7mozilla16WidgetInputEventERKNS0_6layers14APZEventResultE (libxul.so + 0x51bad03)
                                                       #54 0x00007ec6e8148903 _ZN9nsIWidget18DispatchInputEventEPN7mozilla16WidgetInputEventE (libxul.so + 0x51ba903)
                                                       #55 0x00007ec6eb18b019 _ZN8nsWindow19OnMotionNotifyEventEP15_GdkEventMotion (libxul.so + 0x81fd019)
                                                       #56 0x00007ec6eb18f7bd _ZL22motion_notify_event_cbP10_GtkWidgetP15_GdkEventMotion (libxul.so + 0x82017bd)
                                                       #57 0x00007ec6ef5c20f6 _gtk_marshal_BOOLEAN__BOXED (libgtk-3.so.0 + 0xa50f6)
                                                       #58 0x00007ec6ef25a1ac g_closure_invoke (libgobject-2.0.so.0 + 0x181ac)
                                                       #59 0x00007ec6ef27014a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
                                                       #60 0x00007ec6ef271473 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2f473)
                                                       #61 0x00007ec6ef277804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                                                       #62 0x00007ec6ef2778cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                                                       #63 0x00007ec6ef8aad3d gtk_widget_event_internal.part.0 (libgtk-3.so.0 + 0x38dd3d)

                                                       Stack trace of thread 1309661:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1310225:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00007ec6ce632c09 cnd_wait (libgallium-26.2.0.so + 0x750c09)
                                                       #5  0x00007ec6ce5e60ec util_queue_thread_func (libgallium-26.2.0.so + 0x7040ec)
                                                       #6  0x00007ec6ce632b38 impl_thrd_routine (libgallium-26.2.0.so + 0x750b38)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309711:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1321912:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f90f41ce __poll (libc.so.6 + 0x1161ce)
                                                       #4  0x00007ec6d1be46e4 poll_func (libpulse.so.0 + 0x386e4)
                                                       #5  0x00007ec6d1bd5001 pa_mainloop_poll (libpulse.so.0 + 0x29001)
                                                       #6  0x00007ec6d1bd5701 pa_mainloop_iterate (libpulse.so.0 + 0x29701)
                                                       #7  0x00007ec6d1bd57d0 pa_mainloop_run (libpulse.so.0 + 0x297d0)
                                                       #8  0x00007ec6d1be47c9 thread (libpulse.so.0 + 0x387c9)
                                                       #9  0x00007ec6d1b88c67 internal_thread_func (libpulsecommon-17.0.so + 0x61c67)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309556:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f90f41ce __poll (libc.so.6 + 0x1161ce)
                                                       #4  0x00007ec6f8f73dc5 _pr_poll_with_poll (libnspr4.so + 0x29dc5)
                                                       #5  0x00007ec6e745f9f7 _ZN7mozilla3net24nsSocketTransportService3RunEv (libxul.so + 0x44d19f7)
                                                       #6  0x00007ec6e745f3fa _ZThn32_N7mozilla3net24nsSocketTransportService3RunEv (libxul.so + 0x44d13fa)
                                                       #7  0x00007ec6e685be1c _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cde1c)
                                                       #8  0x00007ec6e685a26e _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc26e)
                                                       #9  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #10 0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #11 0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #12 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #13 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1366845:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9103fa1 recvmsg (libc.so.6 + 0x125fa1)
                                                       #4  0x00007ec6e7464a06 _ZN7mozilla19SandboxBrokerCommon10RecvWithFdEiPK5iovecmPi (libxul.so + 0x44d6a06)
                                                       #5  0x00007ec6e745b27e _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x44cd27e)
                                                       #6  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309712:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1333806:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9103fa1 recvmsg (libc.so.6 + 0x125fa1)
                                                       #4  0x00007ec6e7464a06 _ZN7mozilla19SandboxBrokerCommon10RecvWithFdEiPK5iovecmPi (libxul.so + 0x44d6a06)
                                                       #5  0x00007ec6e745b27e _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x44cd27e)
                                                       #6  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309567:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8b91 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNvNtCs6BLbzz5b7l2_5style17global_style_data12thread_spawn0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB19_ (libxul.so + 0x573ab91)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1357273:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9103fa1 recvmsg (libc.so.6 + 0x125fa1)
                                                       #4  0x00007ec6e7464a06 _ZN7mozilla19SandboxBrokerCommon10RecvWithFdEiPK5iovecmPi (libxul.so + 0x44d6a06)
                                                       #5  0x00007ec6e745b27e _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x44cd27e)
                                                       #6  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309623:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8db3 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573adb3)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1368600:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9103fa1 recvmsg (libc.so.6 + 0x125fa1)
                                                       #4  0x00007ec6e7464a06 _ZN7mozilla19SandboxBrokerCommon10RecvWithFdEiPK5iovecmPi (libxul.so + 0x44d6a06)
                                                       #5  0x00007ec6e745b27e _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x44cd27e)
                                                       #6  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309569:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8b91 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNvNtCs6BLbzz5b7l2_5style17global_style_data12thread_spawn0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB19_ (libxul.so + 0x573ab91)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1361672:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
                                                       #4  0x00005622986eac0d _ZN7mozilla6detail21ConditionVariableImpl8wait_forERNS0_9MutexImplERKNS_16BaseTimeDurationINS_27TimeDurationValueCalculatorEEE (librewolf + 0x84c0d)
                                                       #5  0x00007ec6e6f934bd _ZN12nsThreadPool3RunEv (libxul.so + 0x40054bd)
                                                       #6  0x00007ec6e685be1c _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cde1c)
                                                       #7  0x00007ec6e685a26e _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc26e)
                                                       #8  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #9  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #10 0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #11 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #12 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309797:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9103fa1 recvmsg (libc.so.6 + 0x125fa1)
                                                       #4  0x00007ec6e7464a06 _ZN7mozilla19SandboxBrokerCommon10RecvWithFdEiPK5iovecmPi (libxul.so + 0x44d6a06)
                                                       #5  0x00007ec6e745b27e _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x44cd27e)
                                                       #6  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309626:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8db3 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x573adb3)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309662:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1364482:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f9077184 __syscall_cancel (libc.so.6 + 0x99184)
                                                       #3  0x00007ec6f9103fa1 recvmsg (libc.so.6 + 0x125fa1)
                                                       #4  0x00007ec6e7464a06 _ZN7mozilla19SandboxBrokerCommon10RecvWithFdEiPK5iovecmPi (libxul.so + 0x44d6a06)
                                                       #5  0x00007ec6e745b27e _ZN7mozilla13SandboxBroker10ThreadMainEv (libxul.so + 0x44cd27e)
                                                       #6  0x00007ec6e900efc7 _ZL10ThreadFuncPv (libxul.so + 0x6080fc7)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1374006:
                                                       #0  0x00007ec6f9083a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                       #1  0x00007ec6f907710c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                       #2  0x00007ec6f907788c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                       #3  0x00007ec6f907a2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                       #4  0x00005622986eaad6 _ZN7mozilla6detail21ConditionVariableImpl4waitERNS0_9MutexImplE (librewolf + 0x84ad6)
                                                       #5  0x00007ec6e685bc57 _Z19NS_ProcessNextEventP9nsIThreadb (libxul.so + 0x38cdc57)
                                                       #6  0x00007ec6e685a339 _ZN7mozilla3ipc28MessagePumpForNonMainThreads3RunEPN4base11MessagePump8DelegateE (libxul.so + 0x38cc339)
                                                       #7  0x00007ec6e7f71d9d _ZN11MessageLoop3RunEv (libxul.so + 0x4fe3d9d)
                                                       #8  0x00007ec6e7f718b5 _ZN8nsThread10ThreadFuncEPv (libxul.so + 0x4fe38b5)
                                                       #9  0x00007ec6f8f7920f _pt_root (libnspr4.so + 0x2f20f)
                                                       #10 0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #11 0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1363746:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e8a3d15a _RNvNtNtNtNtCs82cP7IqP7wY_3std3sys3pal4unix5futex10futex_wait (libxul.so + 0x5aaf15a)
                                                       #2  0x00007ec6e750e6e2 _RNvNtNtCs82cP7IqP7wY_3std6thread9functions4park (libxul.so + 0x45806e2)
                                                       #3  0x00007ec6e7510a0b _RNCNvMs1_NtNtCs5jPPFq2mfZC_17crossbeam_channel7flavors4listINtB7_7ChannelNtNtCsi4QJn6ScnHr_9webrender20scene_builder_thread19SceneBuilderRequestE4recvs_0B1d_ (libxul.so + 0x4582a0b)
                                                       #4  0x00007ec6e750fb9e _RNvMsa_NtCs5jPPFq2mfZC_17crossbeam_channel7channelINtB5_8ReceiverNtNtCsi4QJn6ScnHr_9webrender20scene_builder_thread19SceneBuilderRequestE4recvB15_ (libxul.so + 0x4581b9e)
                                                       #5  0x00007ec6e73cd7ad _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNvNtNtCsi4QJn6ScnHr_9webrender8renderer4init25create_webrender_instances1_0uEB1f_ (libxul.so + 0x443f7ad)
                                                       #6  0x00007ec6e73cd6c8 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNvNtNtCsi4QJn6ScnHr_9webrender8renderer4init25create_webrender_instances1_0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB1b_ (libxul.so + 0x443f6c8)
                                                       #7  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #8  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #9  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)

                                                       Stack trace of thread 1309570:
                                                       #0  0x00007ec6f90ffc4d syscall (libc.so.6 + 0x121c4d)
                                                       #1  0x00007ec6e798d295 _RNvMNtNtNtNtCs82cP7IqP7wY_3std3sys4sync7condvar5futexNtB2_7Condvar4wait (libxul.so + 0x49ff295)
                                                       #2  0x00007ec6e7507531 _RNvMs8_NtCsaRPRWXpJ9I4_10rayon_core8registryNtB5_12WorkerThread15wait_until_cold (libxul.so + 0x4579531)
                                                       #3  0x00007ec6e86c8fc4 _RNvMNtCsaRPRWXpJ9I4_10rayon_core8registryNtB2_13ThreadBuilder3run (libxul.so + 0x573afc4)
                                                       #4  0x00007ec6e86c8e3e _RINvNtNtCs82cP7IqP7wY_3std3sys9backtrace28___rust_begin_short_backtraceNCNCNvNtCs2HW9QEsG8yS_18webrender_bindings8bindings18wr_thread_pool_news0_00uEB1f_ (libxul.so + 0x573ae3e)
                                                       #5  0x00007ec6e86c8b91 _RNSNvYNCINvNtNtCs82cP7IqP7wY_3std6thread9lifecycle15spawn_uncheckedNCNvNtCs6BLbzz5b7l2_5style17global_style_data12thread_spawn0uEs_0INtNtNtCs6nm8tU1dKu4_4core3ops8function6FnOnceuE9call_once6vtableB19_ (libxul.so + 0x573ab91)
                                                       #6  0x00007ec6e8a3dba2 _RNvNvMs0_NtNtNtCs82cP7IqP7wY_3std3sys6thread4unixNtB7_6Thread3new12thread_start (libxul.so + 0x5aafba2)
                                                       #7  0x00007ec6f907ae53 start_thread (libc.so.6 + 0x9ce53)
                                                       #8  0x00007ec6f910207c __clone3 (libc.so.6 + 0x12407c)
                                                       ELF object binary architecture: AMD x86-64
░░ Subject: Process 1309529 (.librewolf-wrap) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░
░░ Process 1309529 (.librewolf-wrap) crashed and dumped core.
░░
░░ This usually indicates a programming error in the crashing program and
░░ should be reported to its vendor as a bug.
Aug 24 23:22:52 MORNINGSTAR systemd[1]: systemd-coredump@3-16386-1385693_1385694-0.service: Deactivated successfully.
░░ Subject: Unit succeeded
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit systemd-coredump@3-16386-1385693_1385694-0.service has successfully entered the 'dead' state.
Aug 24 23:22:52 MORNINGSTAR systemd[1]: systemd-coredump@3-16386-1385693_1385694-0.service: Consumed 14.240s CPU time over 14.730s wall clock time, 1.5G memory peak, 18.5M read from disk.
░░ Subject: Resources consumed by unit runtime
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit systemd-coredump@3-16386-1385693_1385694-0.service completed and consumed the indicated resources.
Aug 24 23:22:52 MORNINGSTAR librewolf[1383341]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1383348]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1383278]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1383335]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1372565]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1373345]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1372899]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1369279]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1369099]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1367713]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1368599]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1366844]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1368981]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1368670]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1364481]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1364682]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1362163]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1333805]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1364912]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1357272]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1331642]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1323570]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1333715]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1324361]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1363795]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1322939]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1326657]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1367881]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1368415]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1326874]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1319934]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1367959]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1364790]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1320896]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1358817]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1357218]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1309796]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1309725]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1309812]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR librewolf[1309658]: Exiting due to channel error.
Aug 24 23:22:52 MORNINGSTAR systemd[3071]: app-librewolf@a3d3504b65124b23b5052cc8df0b84dd.service: Main process exited, code=dumped, status=11/SEGV
░░ Subject: Unit process exited
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ An ExecStart= process belonging to unit UNIT has exited.
░░
░░ The process' exit code is 'dumped' and its exit status is 11.
Aug 24 23:22:52 MORNINGSTAR drkonqi-coredump-processor[1385696]: "/nix/store/1igpjajxyl4mbw8p4kfs541qp81h7frp-librewolf-154.0-2/lib/librewolf/librewolf" 1309529 "/var/lib/systemd/coredump/core.\\x2elibrewolf-wrap.1000.8bdd7747a3a24ec394c8967cb291bd8d.1309529.1787577757000000.zst"
Aug 24 23:22:52 MORNINGSTAR systemd[3071]: Started Launch DrKonqi for a systemd-coredump crash (PID 1385696/UID 0).
░░ Subject: A start job for unit UNIT has finished successfully
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ A start job for unit UNIT has finished successfully.
░░
░░ The job identifier is 8166.
Aug 24 23:22:52 MORNINGSTAR systemd[3071]: app-librewolf@a3d3504b65124b23b5052cc8df0b84dd.service: Failed with result 'core-dump'.
░░ Subject: Unit failed
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░
░░ The unit UNIT has entered the 'failed' state with result 'core-dump'.
Aug 24 23:22:52 MORNINGSTAR systemd[3071]: app-librewolf@a3d3504b65124b23b5052cc8df0b84dd.service: Consumed 30min 23.659s CPU time over 3h 26.663s wall clock time, 3.6G memory peak, 2.7G memory swap peak.
```
