From: "MaddyGuthridge" <MaddyGuthridge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pinta: segmentation fault when selecting text tool
Date: Tue, 02 Jun 2026 15:08:07 +0000
Message-ID: <527173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527173
X-GitHub-Login: MaddyGuthridge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

When I select the text tool in pinta, it crashes with a segmentation fault.

https://github.com/user-attachments/assets/83a9c79c-b384-4303-8605-f8cc710da700

### Steps to reproduce

1. Launch Pinta
2. Click the text tool

### Expected behaviour

The text tool works correctly

### Screenshots

https://github.com/user-attachments/assets/1f365b40-f31e-46c0-87aa-051a1489ce6f

### Relevant log output
```console
$ pinta
(process:44080): Gtk-WARNING **: 00:59:49.062: Locale not supported by C library.
        Using the fallback 'C' locale.

(Pinta:44080): Gtk-WARNING **: 00:59:49.763: Widget reports min width of 110 for height of 602, but overall min width of 165

(Pinta:44080): Gtk-WARNING **: 00:59:49.763: Widget reports min width of 110 for height of 602, but overall min width of 165

(Pinta:44080): Gtk-WARNING **: 00:59:49.764: Widget reports min width of 110 for height of 602, but overall min width of 165

(Pinta:44080): Gtk-WARNING **: 00:59:49.764: Widget reports min width of 459 for height of 602, but overall min width of 514

(Pinta:44080): Gtk-WARNING **: 00:59:49.766: Widget reports min width of 55 for height of 1260, but overall min width of 165

(Pinta:44080): Gtk-WARNING **: 00:59:49.766: Widget reports min width of 55 for height of 1260, but overall min width of 165

(Pinta:44080): Gtk-WARNING **: 00:59:49.766: Widget reports min width of 55 for height of 1260, but overall min width of 165

(Pinta:44080): Gtk-WARNING **: 00:59:49.766: Widget reports min width of 404 for height of 1260, but overall min width of 514

(Pinta:44080): Gtk-WARNING **: 00:59:49.846: Widget reports min width of 459 for height of 602, but overall min width of 514

(Pinta:44080): Gtk-WARNING **: 00:59:49.846: Widget reports min width of 404 for height of 1260, but overall min width of 514
[1]    44080 segmentation fault (core dumped)  pinta
$ coredumpctl gdb 44080
           PID: 44080 (Pinta)
           UID: 1000 (maddy)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Wed 2026-06-03 00:59:52 AEST (3min 24s ago)
  Command Line: /nix/store/yzszp29035wc7djxacrhcgd5zshwdw27-Pinta-3.1.2/lib/Pinta/Pinta
    Executable: /nix/store/yzszp29035wc7djxacrhcgd5zshwdw27-Pinta-3.1.2/lib/Pinta/Pinta
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-ghostty-surface-transient-43191.scope
          Unit: user@1000.service
     User Unit: app-ghostty-surface-transient-43191.scope
         Slice: user-1000.slice
     Owner UID: 1000 (maddy)
       Boot ID: 9c458d974fc74adfadcaa6f3e6088997
    Machine ID: fecf0a3787164b399fab7857a099b6eb
      Hostname: yzma
       Storage: /var/lib/systemd/coredump/core.Pinta.1000.9c458d974fc74adfadcaa6f3e6088997.44080.1780412392000000.zst (present)
  Size on Disk: 14.4M
       Message: Process 44080 (Pinta) of user 1000 dumped core.

                Module libxcb-glx.so.0 without build-id.
                Module libdisplay-info.so.3 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libdconfsettings.so without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libfyaml.so.0 without build-id.
                Module libxmlb.so.2 without build-id.
                Module libappstream.so.5 without build-id.
                Module libibus-1.0.so.5 without build-id.
                Module libim-ibus.so without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module liblzo2.so.2 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libwebp.so.7 without build-id.
                Module libzstd.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libdrm.so.2 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libGLX.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module libunwind.so.8 without build-id.
                Module liborc-0.4.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libthai.so.0 without build-id.
                Module libcups.so.2 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libtiff.so.6 without build-id.
                Module libpng16.so.16 without build-id.
                Module libvulkan.so.1 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libXi.so.6 without build-id.
                Module libgraphene-1.0.so.0 without build-id.
                Module libgstplay-1.0.so.0 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libharfbuzz-subset.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libselinux.so.1 without build-id.
                Module libffi.so.8 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module liburcu-common.so.8 without build-id.
                Module libatomic.so.1 without build-id.
                Module liburcu-cds.so.8 without build-id.
                Module liburcu-bp.so.8 without build-id.
                Module libnuma.so.1 without build-id.
                Module liblttng-ust-tracepoint.so.0 without build-id.
                Module liblttng-ust.so.0 without build-id.
                Module libicudata.so.76 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libicuuc.so without build-id.
                Module libicui18n.so without build-id.
                Module libgssapi_krb5.so without build-id.
                Stack trace of thread 44080:
                #0  0x00007f6d6767f78e g_type_check_instance_is_fundamentally_a (libgobject-2.0.so.0 + 0x3f78e)
                #1  0x00007f6d676645b6 g_object_ref_sink (libgobject-2.0.so.0 + 0x245b6)
                #2  0x00007f6cfeb7d7a1 n/a (n/a + 0x0)
                #3  0x00007f6cfeb7d6f9 n/a (n/a + 0x0)
                #4  0x00007f6d00ca02f2 n/a (n/a + 0x0)
                #5  0x00007f6d00ca0292 n/a (n/a + 0x0)
                #6  0x00007f6d00ca024f n/a (n/a + 0x0)
                #7  0x00007f6d00ca0176 n/a (n/a + 0x0)
                #8  0x00007f6d0059e061 n/a (n/a + 0x0)
                #9  0x00007f6d00c995cc n/a (n/a + 0x0)
                #10 0x00007f6d00579f06 n/a (n/a + 0x0)
                #11 0x00007f6d00579d4c n/a (n/a + 0x0)
                #12 0x00007f6d00c9fff7 n/a (n/a + 0x0)
                #13 0x00007f6d00c9fe5f n/a (n/a + 0x0)
                #14 0x00007f6d00c9d485 n/a (n/a + 0x0)
                #15 0x00007f6d00c5bd77 n/a (n/a + 0x0)
                #16 0x00007f6d00c5aab0 n/a (n/a + 0x0)
                #17 0x00007f6d00c9b621 n/a (n/a + 0x0)
                #18 0x00007f6cfeb83d3a n/a (n/a + 0x0)
                #19 0x00007f6d00c984e7 n/a (n/a + 0x0)
                #20 0x00007f6cfeb833f0 n/a (n/a + 0x0)
                #21 0x00007f6d676581bc g_closure_invoke (libgobject-2.0.so.0 + 0x181bc)
                #22 0x00007f6d6766e14a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
                #23 0x00007f6d6766fbcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
                #24 0x00007f6d67675804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #25 0x00007f6d676758cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #26 0x00007f6cfd108c7c _gtk_marshal_VOID__INT_DOUBLE_DOUBLEv (libgtk-4.so.1 + 0x108c7c)
                #27 0x00007f6d67658446 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18446)
                #28 0x00007f6d6766fd11 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fd11)
                #29 0x00007f6d67675804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #30 0x00007f6d676758cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #31 0x00007f6cfd1cb694 gtk_gesture_click_end (libgtk-4.so.1 + 0x1cb694)
                #32 0x00007f6d6765b9df g_cclosure_marshal_VOID__BOXEDv (libgobject-2.0.so.0 + 0x1b9df)
                #33 0x00007f6d67658446 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18446)
                #34 0x00007f6d6766fd11 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fd11)
                #35 0x00007f6d67675804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #36 0x00007f6d676758cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #37 0x00007f6cfd1c82dd _gtk_gesture_check_recognized (libgtk-4.so.1 + 0x1c82dd)
                #38 0x00007f6cfd1c9bbb gtk_gesture_handle_event (libgtk-4.so.1 + 0x1c9bbb)
                #39 0x00007f6cfd1ccf49 gtk_gesture_single_handle_event (libgtk-4.so.1 + 0x1ccf49)
                #40 0x00007f6cfd1930c9 gtk_event_controller_handle_event (libgtk-4.so.1 + 0x1930c9)
                #41 0x00007f6cfd34e4c8 gtk_widget_run_controllers (libgtk-4.so.1 + 0x34e4c8)
                #42 0x00007f6cfd355ee0 _gtk_widget_captured_event (libgtk-4.so.1 + 0x355ee0)
                #43 0x00007f6cfd2128ee gtk_propagate_event_internal (libgtk-4.so.1 + 0x2128ee)
                #44 0x00007f6cfd212f93 gtk_main_do_event (libgtk-4.so.1 + 0x212f93)
                #45 0x00007f6cfd5303f4 _gdk_marshal_BOOLEAN__POINTERv (libgtk-4.so.1 + 0x5303f4)
                #46 0x00007f6cfd5e488a gdk_surface_event_marshallerv (libgtk-4.so.1 + 0x5e488a)
                #47 0x00007f6d67658446 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18446)
                #48 0x00007f6d6766ef6c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2ef6c)
                #49 0x00007f6d67675804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                #50 0x00007f6d676758cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                #51 0x00007f6cfd5e899a gdk_surface_handle_event (libgtk-4.so.1 + 0x5e899a)
                #52 0x00007f6cfd545fa2 gdk_wayland_event_source_dispatch (libgtk-4.so.1 + 0x545fa2)
                #53 0x00007f6d78100c4b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c4b)
                #54 0x00007f6d78104218 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66218)
                #55 0x00007f6d78104adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #56 0x00007f6d67100cd5 g_application_run (libgio-2.0.so.0 + 0x100cd5)
                #57 0x00007f6cfeb832c4 n/a (n/a + 0x0)
                #58 0x00007f6cfeb82ffd n/a (n/a + 0x0)
                #59 0x00007f6cfeb82ee6 n/a (n/a + 0x0)
                #60 0x00007f6cfeb27e17 n/a (n/a + 0x0)
                #61 0x00007f6cfeb2701d n/a (n/a + 0x0)
                #62 0x00007f6cfeb26f47 n/a (n/a + 0x0)
                #63 0x00007f6cfeb26ee7 n/a (n/a + 0x0)

                Stack trace of thread 44083:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f6d7ff1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007f6d7d2daea5 _ZN7CorUnix26CPalSynchronizationManager24ReadBytesFromProcessPipeEiPhi (libcoreclr.so + 0x4daea5)
                #5  0x00007f6d7d2da503 _ZN7CorUnix26CPalSynchronizationManager12WorkerThreadEPv (libcoreclr.so + 0x4da503)
                #6  0x00007f6d7d2e4326 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4326)
                #7  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44086:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f6d7fe9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f6d7d2d8792 _ZN7CorUnix26CPalSynchronizationManager16ThreadNativeWaitEPNS_21_ThreadNativeWaitDataEjPNS_18ThreadWakeupReasonEPj (libcoreclr.so + 0x4d8792)
                #5  0x00007f6d7d2d838a _ZN7CorUnix26CPalSynchronizationManager11BlockThreadEPNS_10CPalThreadEjbbPNS_18ThreadWakeupReasonEPj (libcoreclr.so + 0x4d838a)
                #6  0x00007f6d7d2dd0c4 _ZN7CorUnix32InternalWaitForMultipleObjectsExEPNS_10CPalThreadEjPKPvijii (libcoreclr.so + 0x4dd0c4)
                #7  0x00007f6d7d2dd3d3 WaitForMultipleObjectsEx (libcoreclr.so + 0x4dd3d3)
                #8  0x00007f6d7d1ca4a4 _ZN16DebuggerRCThread8MainLoopEv (libcoreclr.so + 0x3ca4a4)
                #9  0x00007f6d7d1ca2ef _ZN16DebuggerRCThread10ThreadProcEv (libcoreclr.so + 0x3ca2ef)
                #10 0x00007f6d7d1c9fc5 _ZN16DebuggerRCThread16ThreadProcStaticEPv (libcoreclr.so + 0x3c9fc5)
                #11 0x00007f6d7d2e4326 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4326)
                #12 0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #13 0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44090:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f6d7ff17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007f6d78104308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007f6d78104adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007f6d78104b31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                #7  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44094:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f6d7ff17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007f6d78104308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007f6d78104adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x00007f2c5842686d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                #7  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44089:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d78138457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007f6d780c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007f6d78138ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                #4  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44081:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d804be1ee ust_listener_thread (liblttng-ust.so.0 + 0x211ee)
                #2  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #3  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44088:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f6d7fe9d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00007f6d7d2d8735 _ZN7CorUnix26CPalSynchronizationManager16ThreadNativeWaitEPNS_21_ThreadNativeWaitDataEjPNS_18ThreadWakeupReasonEPj (libcoreclr.so + 0x4d8735)
                #5  0x00007f6d7d2d838a _ZN7CorUnix26CPalSynchronizationManager11BlockThreadEPNS_10CPalThreadEjbbPNS_18ThreadWakeupReasonEPj (libcoreclr.so + 0x4d838a)
                #6  0x00007f6d7d2dd8b9 SleepEx (libcoreclr.so + 0x4dd8b9)
                #7  0x00007f6d7cf6d6aa _ZN24TieredCompilationManager21BackgroundWorkerStartEv (libcoreclr.so + 0x16d6aa)
                #8  0x00007f6d7cf6d54e _ZN24TieredCompilationManager29BackgroundWorkerBootstrapper1EPv (libcoreclr.so + 0x16d54e)
                #9  0x00007f6d7cf69ef8 _ZL31ManagedThreadBase_DispatchOuterP22ManagedThreadCallState (libcoreclr.so + 0x169ef8)
                #10 0x00007f6d7cf6a2dd _ZN17ManagedThreadBase7KickOffEPFvPvES0_ (libcoreclr.so + 0x16a2dd)
                #11 0x00007f6d7cf6d450 _ZN24TieredCompilationManager29BackgroundWorkerBootstrapper0EPv (libcoreclr.so + 0x16d450)
                #12 0x00007f6d7d2e4326 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4326)
                #13 0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #14 0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44087:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f6d7fe9d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x00007f6d7d2d8735 _ZN7CorUnix26CPalSynchronizationManager16ThreadNativeWaitEPNS_21_ThreadNativeWaitDataEjPNS_18ThreadWakeupReasonEPj (libcoreclr.so + 0x4d8735)
                #5  0x00007f6d7d2d838a _ZN7CorUnix26CPalSynchronizationManager11BlockThreadEPNS_10CPalThreadEjbbPNS_18ThreadWakeupReasonEPj (libcoreclr.so + 0x4d838a)
                #6  0x00007f6d7d2dd0c4 _ZN7CorUnix32InternalWaitForMultipleObjectsExEPNS_10CPalThreadEjPKPvijii (libcoreclr.so + 0x4dd0c4)
                #7  0x00007f6d7d2dd3d3 WaitForMultipleObjectsEx (libcoreclr.so + 0x4dd3d3)
                #8  0x00007f6d7cfdafd1 _ZN15FinalizerThread21WaitForFinalizerEventEP8CLREvent (libcoreclr.so + 0x1dafd1)
                #9  0x00007f6d7cfdb13f _ZN15FinalizerThread21FinalizerThreadWorkerEPv (libcoreclr.so + 0x1db13f)
                #10 0x00007f6d7cf69ef8 _ZL31ManagedThreadBase_DispatchOuterP22ManagedThreadCallState (libcoreclr.so + 0x169ef8)
                #11 0x00007f6d7cf6a32d _ZN17ManagedThreadBase13FinalizerBaseEPFvPvE (libcoreclr.so + 0x16a32d)
                #12 0x00007f6d7cfdb3a8 _ZN15FinalizerThread20FinalizerThreadStartEPv (libcoreclr.so + 0x1db3a8)
                #13 0x00007f6d7d2e4326 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4326)
                #14 0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #15 0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44082:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d804be1ee ust_listener_thread (liblttng-ust.so.0 + 0x211ee)
                #2  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #3  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44084:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f6d7ff1778e __poll (libc.so.6 + 0x11778e)
                #4  0x00007f6d7d1d2478 _Z11ds_ipc_pollP25_DiagnosticsIpcPollHandlemjPFvPKcjE (libcoreclr.so + 0x3d2478)
                #5  0x00007f6d7d28ade9 _Z47ds_ipc_stream_factory_get_next_available_streamPFvPKcjE (libcoreclr.so + 0x48ade9)
                #6  0x00007f6d7d288982 _ZL13server_threadPv (libcoreclr.so + 0x488982)
                #7  0x00007f6d7d2e4326 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4326)
                #8  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44085:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f6d7ff17537 __open (libc.so.6 + 0x117537)
                #4  0x00007f6d7d1d2f6d _ZN10TwoWayPipe17WaitForConnectionEv (libcoreclr.so + 0x3d2f6d)
                #5  0x00007f6d7d1cce27 _ZN19DbgTransportSession15TransportWorkerEv (libcoreclr.so + 0x3cce27)
                #6  0x00007f6d7d1cbdf5 _ZN19DbgTransportSession21TransportWorkerStaticEPv (libcoreclr.so + 0x3cbdf5)
                #7  0x00007f6d7d2e4326 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4326)
                #8  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44103:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44106:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44092:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d78138457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x00007f6d780c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x00007f6d780c85a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                #4  0x00007f6cfdc999c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44100:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44099:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f6d7fe9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f2c35afd9d9 cnd_wait (libvulkan_intel.so + 0x4fd9d9)
                #5  0x00007f2c35adf46c util_queue_thread_func (libvulkan_intel.so + 0x4df46c)
                #6  0x00007f2c35afd938 impl_thrd_routine (libvulkan_intel.so + 0x4fd938)
                #7  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44091:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f6d7ff17d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x00007f6d78104308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x00007f6d78104d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x00007f6d67143a2e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x143a2e)
                #7  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44104:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44108:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44107:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44105:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44109:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44102:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44110:
                #0  0x00007f6d7ff2320d syscall (libc.so.6 + 0x12320d)
                #1  0x00007f6d7813897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x00007f6d780c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x00007f6d780c8739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x00007f6d7813929f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x00007f6d78138c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44097:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f6d7fe9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f2c35afd9d9 cnd_wait (libvulkan_intel.so + 0x4fd9d9)
                #5  0x00007f2c35adf46c util_queue_thread_func (libvulkan_intel.so + 0x4df46c)
                #6  0x00007f2c35afd938 impl_thrd_routine (libvulkan_intel.so + 0x4fd938)
                #7  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44095:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f6d7fe9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f2c35afd9d9 cnd_wait (libvulkan_intel.so + 0x4fd9d9)
                #5  0x00007f2c35adf46c util_queue_thread_func (libvulkan_intel.so + 0x4df46c)
                #6  0x00007f2c35afd938 impl_thrd_routine (libvulkan_intel.so + 0x4fd938)
                #7  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44096:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f6d7fe9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f2c35afd9d9 cnd_wait (libvulkan_intel.so + 0x4fd9d9)
                #5  0x00007f2c35adf46c util_queue_thread_func (libvulkan_intel.so + 0x4df46c)
                #6  0x00007f2c35afd938 impl_thrd_routine (libvulkan_intel.so + 0x4fd938)
                #7  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)

                Stack trace of thread 44098:
                #0  0x00007f6d7fea6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f6d7fe9a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f6d7fe9a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f6d7fe9d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f2c35afd9d9 cnd_wait (libvulkan_intel.so + 0x4fd9d9)
                #5  0x00007f2c35adf46c util_queue_thread_func (libvulkan_intel.so + 0x4df46c)
                #6  0x00007f2c35afd938 impl_thrd_routine (libvulkan_intel.so + 0x4fd938)
                #7  0x00007f6d7fe9dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f6d7ff2563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
(gdb) bt
#0  0x00007f6d6767f78e in g_type_check_instance_is_fundamentally_a (type_instance=type_instance@entry=0x6115cb13ae30,
    fundamental_type=fundamental_type@entry=80) at ../gobject/gtype.c:3918
#1  0x00007f6d676645b6 in g_object_ref_sink (_object=0x6115cb13ae30) at ../gobject/gobject.c:4199
#2  0x00007f6cfeb7d7a1 in ?? ()
#3  0x00007ffef11a2248 in ?? ()
#4  0x000000000090f1a5 in ?? ()
#5  0x00007f6d7d481808 in vtable for InlinedCallFrame ()
   from /nix/store/4h7zc6q81rqdsgglkwdx60xlnr89yg60-dotnet-runtime-8.0.27/share/dotnet/shared/Microsoft.NETCore.App/8.0.27/libcoreclr.so
#6  0x00007ffef11a44d0 in ?? ()
#7  0x00007f6cff4ed8d8 in ?? ()
#8  0x0000000000000000 in ?? ()
```
### Additional context

This crash started happening after I updated my system to 26.05.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.10, NixOS, 26.05 (Yarara), 26.05.889.b51242d7d436`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/6p1fv0wbwxyc0zhikcim3p7yybf356cz-nixos-26.05/nixos`

### Notify maintainers

@thiagokokada @philocalyst

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/527173
