From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/gnome: unstable (crash)
Date: Tue, 01 Dec 2026 15:10:46 +0000
Message-ID: <596140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596140
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

The GNOME desktop and apps like Console crash.

### Steps to reproduce

I had the desktop crash multiple times when opening the firefox browser with many tabs. It restarted and i have seen the login screen.

The console crashed while i was using the browser, without interacting with it.

### Expected behaviour

Software should not crash!

### Screenshots

_No response_

### Relevant log output

Desktop crash when opening firefox with many tabs:
```console
Nov 30 07:29:08 workstation rtkit-daemon[1692]: Successfully made thread 472888 of process 471846 owned by '1000' RT at priority 10.
Nov 30 07:29:26 workstation gnome-shell[468695]: (../clutter/clutter/clutter-actor-meta.c:94):clutter_actor_meta_real_set_actor: runtime check failed: (!priv->actor || !CLUTTER_ACTOR_IN_PAINT (priv->actor))
Nov 30 07:29:26 workstation gnome-shell[468695]: clutter_actor_get_stage: assertion 'CLUTTER_IS_ACTOR (actor)' failed
Nov 30 07:29:26 workstation gnome-shell[468695]: **
Nov 30 07:29:26 workstation gnome-shell[468695]: Clutter:ERROR:../clutter/clutter/clutter-paint-nodes.c:932:clutter_actor_node_new: assertion failed: (actor != NULL)
Nov 30 07:29:26 workstation gnome-shell[468695]: Bail out! Clutter:ERROR:../clutter/clutter/clutter-paint-nodes.c:932:clutter_actor_node_new: assertion failed: (actor != NULL)
Nov 30 07:29:26 workstation gnome-shell[468695]: == Stack trace for context 0x5648afcf4540 ==
Nov 30 07:29:26 workstation gnome-shell[468695]: #0   5648afdc07a0 i   resource:///org/gnome/shell/ui/windowManager.js:1309 (16e02b60c970 @ 41)
Nov 30 07:29:26 workstation gnome-shell[468695]: #1   5648afdc06e8 i   resource:///org/gnome/shell/ui/windowManager.js:1301 (16e02b60c920 @ 156)
Nov 30 07:29:26 workstation gnome-shell[468695]: #2   5648afdc0658 i   resource:///org/gnome/shell/ui/init.js:20 (32e71768f8d0 @ 48)
Nov 30 07:29:26 workstation systemd-coredump[472915]: Process 468695 (.gnome-shell-wr) of user 1000 terminated abnormally with signal 6/ABRT, processing...
Nov 30 07:29:26 workstation systemd[1]: Started Process Core Dump (PID 472915/UID 0).
Nov 30 07:29:28 workstation systemd-coredump[472928]: Process 468695 (.gnome-shell-wr) of user 1000 dumped core.
                                                      
...
```
(Field can not be longer than 65536 characters)

Console randomly crash without interaction:
```
Dez 01 12:41:45 workstation kernel: .kgx-wrapped[3990]: segfault at 1 ip 0000790c1a8d08e4 sp 00007ffecab136e0 error 4 in libadwaita-1.so.0[d08e4,790c1a83b000+d7000] likely on CPU 2 (core 2, socket 0)
Dez 01 12:41:45 workstation kernel: Code: 31 f6 31 ff 45 31 c0 45 31 c9 c3 66 66 2e 0f 1f 84 00 00 00 00 00 55 48 89 e5 41 54 49 89 fc 53 e8 21 fe f6 ff 4d 85 e4 74 5c <49> 8b 14 24 48 85 d2 74 05 48 3b 02 74 0f 48 89 c6 4c 89 e7 e8 43
Dez 01 12:41:45 workstation systemd-coredump[347885]: Process 3990 (.kgx-wrapped) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Dez 01 12:41:45 workstation systemd[1]: Started Process Core Dump (PID 347885/UID 0).
Dez 01 12:41:46 workstation systemd-coredump[347886]: Process 3990 (.kgx-wrapped) of user 1000 dumped core.
                                                      
                                                      Module libxcb-glx.so.0 without build-id.
                                                      Module libdisplay-info.so.3 without build-id.
                                                      Module libxcb-keysyms.so.1 without build-id.
                                                      Module libxshmfence.so.1 without build-id.
                                                      Module libxcb-randr.so.0 without build-id.
                                                      Module libxcb-sync.so.1 without build-id.
                                                      Module libxcb-xfixes.so.0 without build-id.
                                                      Module libxcb-present.so.0 without build-id.
                                                      Module libxcb-dri3.so.0 without build-id.
                                                      Module libibus-1.0.so.5 without build-id.
                                                      Module libim-ibus.so without build-id.
                                                      Module libdconfsettings.so without build-id.
                                                      Module libkeyutils.so.1 without build-id.
                                                      Module libkrb5support.so.0 without build-id.
                                                      Module libcom_err.so.3 without build-id.
                                                      Module libk5crypto.so.3 without build-id.
                                                      Module libkrb5.so.3 without build-id.
                                                      Module libgssapi_krb5.so.2 without build-id.
                                                      Module libpsl.so.5 without build-id.
                                                      Module libssh2.so.1 without build-id.
                                                      Module libnghttp2.so.14 without build-id.
                                                      Module libngtcp2.so.16 without build-id.
                                                      Module libngtcp2_crypto_ossl.so.0 without build-id.
                                                      Module libnghttp3.so.9 without build-id.
                                                      Module libssp.so.0 without build-id.
                                                      Module libGLdispatch.so.0 without build-id.
                                                      Module libbrotlicommon.so.1 without build-id.
                                                      Module libXdmcp.so.6 without build-id.
                                                      Module libXau.so.6 without build-id.
                                                      Module libicudata.so.76 without build-id.
                                                      Module libgmp.so.10 without build-id.
                                                      Module libnettle.so.8 without build-id.
                                                      Module libhogweed.so.6 without build-id.
                                                      Module libtasn1.so.6 without build-id.
                                                      Module libunistring.so.5 without build-id.
                                                      Module libidn2.so.0 without build-id.
                                                      Module libp11-kit.so.0 without build-id.
                                                      Module libfyaml.so.0 without build-id.
                                                      Module libxmlb.so.2 without build-id.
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
                                                      Module libdatrie.so.1 without build-id.
                                                      Module libgcc_s.so.1 without build-id.
                                                      Module libstdc++.so.6 without build-id.
                                                      Module libsimdutf.so.34 without build-id.
                                                      Module liblz4.so.1 without build-id.
                                                      Module libicuuc.so.76 without build-id.
                                                      Module libgnutls.so.30 without build-id.
                                                      Module libappstream.so.5 without build-id.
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
                                                      Module libharfbuzz-subset.so.0 without build-id.
                                                      Module libharfbuzz.so.0 without build-id.
                                                      Module libthai.so.0 without build-id.
                                                      Module libfribidi.so.0 without build-id.
                                                      Module libffi.so.8 without build-id.
                                                      Module libselinux.so.1 without build-id.
                                                      Module libpcre2-8.so.0 without build-id.
                                                      Module libgtop-2.0.so.11 without build-id.
                                                      Module libvte-2.91-gtk4.so.0 without build-id.
                                                      Module libpangocairo-1.0.so.0 without build-id.
                                                      Module libpango-1.0.so.0 without build-id.
                                                      Module .kgx-wrapped without build-id.
                                                      Stack trace of thread 3990:
                                                      #0  0x0000790c1a8d08e4 adw_tab_view_invalidate_thumbnails (libadwaita-1.so.0 + 0xd08e4)
                                                      #1  0x0000790c1bc881ac g_closure_invoke (libgobject-2.0.so.0 + 0x181ac)
                                                      #2  0x0000790c1bc9e14a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
                                                      #3  0x0000790c1bc9fbcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
                                                      #4  0x0000790c1bca5804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                                                      #5  0x0000790c1bca58cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                                                      #6  0x0000790c1bc8ca04 g_object_dispatch_properties_changed (libgobject-2.0.so.0 + 0x1ca04)
                                                      #7  0x0000790c1bc91372 g_object_notify_by_pspec (libgobject-2.0.so.0 + 0x21372)
                                                      #8  0x0000790c1bc881ac g_closure_invoke (libgobject-2.0.so.0 + 0x181ac)
                                                      #9  0x0000790c1bc9e14a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
                                                      #10 0x0000790c1bc9fbcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
                                                      #11 0x0000790c1bca5804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                                                      #12 0x0000790c1bca58cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                                                      #13 0x0000790c1bc8ca04 g_object_dispatch_properties_changed (libgobject-2.0.so.0 + 0x1ca04)
                                                      #14 0x0000790c1bc91372 g_object_notify_by_pspec (libgobject-2.0.so.0 + 0x21372)
                                                      #15 0x0000790c1bc8a9db g_cclosure_marshal_VOID__BOOLEANv (libgobject-2.0.so.0 + 0x1a9db)
                                                      #16 0x0000790c1bc88436 _g_closure_invoke_va (libgobject-2.0.so.0 + 0x18436)
                                                      #17 0x0000790c1bc9fd11 signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fd11)
                                                      #18 0x0000790c1bca5804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                                                      #19 0x0000790c1bca58cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                                                      #20 0x0000790c1a910fa2 changed_cb (libadwaita-1.so.0 + 0x110fa2)
                                                      #21 0x0000790c1bc881ac g_closure_invoke (libgobject-2.0.so.0 + 0x181ac)
                                                      #22 0x0000790c1bc9e14a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
                                                      #23 0x0000790c1bc9fbcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
                                                      #24 0x0000790c1bca5804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                                                      #25 0x0000790c1bca58cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                                                      #26 0x0000790c1bb3eeb9 on_signal_received (libgio-2.0.so.0 + 0x13eeb9)
                                                      #27 0x0000790c1bb299d0 emit_signal_instance_in_idle_cb (libgio-2.0.so.0 + 0x1299d0)
                                                      #28 0x0000790c1bd35ba9 g_idle_dispatch (libglib-2.0.so.0 + 0x60ba9)
                                                      #29 0x0000790c1bd37c0b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c0b)
                                                      #30 0x0000790c1bd3b1d8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x661d8)
                                                      #31 0x0000790c1bd3ba9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                                                      #32 0x0000790c1bafffc5 g_application_run (libgio-2.0.so.0 + 0xfffc5)
                                                      #33 0x00005d4bec7497be main (.kgx-wrapped + 0x117be)
                                                      #34 0x0000790c1a42b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                                      #35 0x0000790c1a42b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                                      #36 0x00005d4bec749805 _start (.kgx-wrapped + 0x11805)
                                                      
                                                      Stack trace of thread 3994:
                                                      #0  0x0000790c1a4a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                      #1  0x0000790c1a49910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                      #2  0x0000790c1a499184 __syscall_cancel (libc.so.6 + 0x99184)
                                                      #3  0x0000790c1a5169f6 ppoll (libc.so.6 + 0x1169f6)
                                                      #4  0x0000790c1bd3b2c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                                                      #5  0x0000790c1bd3bcf7 g_main_loop_run (libglib-2.0.so.0 + 0x66cf7)
                                                      #6  0x0000790c1bb42d0e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x142d0e)
                                                      #7  0x0000790c1bd6fbae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                                                      #8  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #9  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      
                                                      Stack trace of thread 4010:
                                                      #0  0x0000790c1a4a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                      #1  0x0000790c1a49910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                      #2  0x0000790c1a49988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                      #3  0x0000790c1a49c500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
                                                      #4  0x0000790bde9f56ec n/a (libnvidia-glcore.so.595.112.07 + 0x9f56ec)
                                                      #5  0x0000790bdee58f02 n/a (libnvidia-glcore.so.595.112.07 + 0xe58f02)
                                                      #6  0x0000790bde9f58a4 n/a (libnvidia-glcore.so.595.112.07 + 0x9f58a4)
                                                      #7  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #8  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      
                                                      Stack trace of thread 4013:
                                                      #0  0x0000790c1a4a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                      #1  0x0000790c1a49910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                      #2  0x0000790c1a49988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                      #3  0x0000790c1a49c500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
                                                      #4  0x0000790bde9f56ec n/a (libnvidia-glcore.so.595.112.07 + 0x9f56ec)
                                                      #5  0x0000790bdef72099 n/a (libnvidia-glcore.so.595.112.07 + 0xf72099)
                                                      #6  0x0000790bdef53446 n/a (libnvidia-glcore.so.595.112.07 + 0xf53446)
                                                      #7  0x0000790bde9f58a4 n/a (libnvidia-glcore.so.595.112.07 + 0x9f58a4)
                                                      #8  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #9  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      
                                                      Stack trace of thread 3995:
                                                      #0  0x0000790c1a521ecd syscall (libc.so.6 + 0x121ecd)
                                                      #1  0x0000790c1bd6f3d7 g_cond_wait (libglib-2.0.so.0 + 0x9a3d7)
                                                      #2  0x0000790c1bcff06c g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06c)
                                                      #3  0x0000790c1bcff568 g_async_queue_pop (libglib-2.0.so.0 + 0x2a568)
                                                      #4  0x0000790c19af69c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                                                      #5  0x0000790c1bd6fbae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                                                      #6  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #7  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      
                                                      Stack trace of thread 4007:
                                                      #0  0x0000790c1a4a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                      #1  0x0000790c1a49910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                      #2  0x0000790c1a49988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                      #3  0x0000790c1a49c500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
                                                      #4  0x0000790bde9f56ec n/a (libnvidia-glcore.so.595.112.07 + 0x9f56ec)
                                                      #5  0x0000790bdee4ead1 n/a (libnvidia-glcore.so.595.112.07 + 0xe4ead1)
                                                      #6  0x0000790bde9f58a4 n/a (libnvidia-glcore.so.595.112.07 + 0x9f58a4)
                                                      #7  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #8  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      
                                                      Stack trace of thread 3991:
                                                      #0  0x0000790c1a521ecd syscall (libc.so.6 + 0x121ecd)
                                                      #1  0x0000790c1bd6f3d7 g_cond_wait (libglib-2.0.so.0 + 0x9a3d7)
                                                      #2  0x0000790c1bcff06c g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06c)
                                                      #3  0x0000790c1bd6fe64 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9ae64)
                                                      #4  0x0000790c1bd6fbae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                                                      #5  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #6  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      
                                                      Stack trace of thread 3992:
                                                      #0  0x0000790c1a4a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                      #1  0x0000790c1a49910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                      #2  0x0000790c1a499184 __syscall_cancel (libc.so.6 + 0x99184)
                                                      #3  0x0000790c1a5169f6 ppoll (libc.so.6 + 0x1169f6)
                                                      #4  0x0000790c1bd3b2c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                                                      #5  0x0000790c1bd3ba9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                                                      #6  0x0000790c1bd3baf1 glib_worker_main (libglib-2.0.so.0 + 0x66af1)
                                                      #7  0x0000790c1bd6fbae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                                                      #8  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #9  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      
                                                      Stack trace of thread 3993:
                                                      #0  0x0000790c1a4a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                      #1  0x0000790c1a49910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                      #2  0x0000790c1a499184 __syscall_cancel (libc.so.6 + 0x99184)
                                                      #3  0x0000790c1a5169f6 ppoll (libc.so.6 + 0x1169f6)
                                                      #4  0x0000790c1bd3b2c8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x662c8)
                                                      #5  0x0000790c1bd3ba9f g_main_context_iteration (libglib-2.0.so.0 + 0x66a9f)
                                                      #6  0x0000790c14bd686d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                                                      #7  0x0000790c1bd6fbae g_thread_proxy (libglib-2.0.so.0 + 0x9abae)
                                                      #8  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #9  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      
                                                      Stack trace of thread 4008:
                                                      #0  0x0000790c1a4a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                      #1  0x0000790c1a49910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                      #2  0x0000790c1a49988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                      #3  0x0000790c1a49c2ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9c2ee)
                                                      #4  0x0000790bde9f568c n/a (libnvidia-glcore.so.595.112.07 + 0x9f568c)
                                                      #5  0x0000790bdee4400e n/a (libnvidia-glcore.so.595.112.07 + 0xe4400e)
                                                      #6  0x0000790bde9f58a4 n/a (libnvidia-glcore.so.595.112.07 + 0x9f58a4)
                                                      #7  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #8  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      
                                                      Stack trace of thread 4011:
                                                      #0  0x0000790c1a4a5a02 __syscall_cancel_arch (libc.so.6 + 0xa5a02)
                                                      #1  0x0000790c1a49910c __internal_syscall_cancel (libc.so.6 + 0x9910c)
                                                      #2  0x0000790c1a49988c __futex_abstimed_wait_common (libc.so.6 + 0x9988c)
                                                      #3  0x0000790c1a49c500 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9c500)
                                                      #4  0x0000790bde9f56ec n/a (libnvidia-glcore.so.595.112.07 + 0x9f56ec)
                                                      #5  0x0000790bdee32bdd n/a (libnvidia-glcore.so.595.112.07 + 0xe32bdd)
                                                      #6  0x0000790bde9f58a4 n/a (libnvidia-glcore.so.595.112.07 + 0x9f58a4)
                                                      #7  0x0000790c1a49ce53 start_thread (libc.so.6 + 0x9ce53)
                                                      #8  0x0000790c1a52429c __clone3 (libc.so.6 + 0x12429c)
                                                      ELF object binary architecture: AMD x86-64
```
### Additional context

Full logs: [gnome-crash-logs.zip](https://github.com/user-attachments/files/35689448/gnome-crash-logs.zip)

Probably not worth investigating since the new NixOS version will be released in 3 days. Other distros will probably keep using GNOME 50 longer.

I'm evaluating GNOME, since Pantheon desktop is extremely unstable on NixOS and crash regularly (https://github.com/NixOS/nixpkgs/issues/556713). It is very concerning that GNOME also crashes. I hoped it receives more care and is more mature!

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.65, NixOS, 26.05 (Yarara), 26.05.15439.9aa1957a9779`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"home-manager-26.05.tar.gz, nixos-26.05, nixos-unstable"`
 - nixpkgs: `/nix/store/4hkhp2hzpwwc0x821vz1sp5hg3qiw8vj-nixos-26.05/nixos`

### Notify maintainers

@bobby285271 @jtojnar @nekowinston @theCapypara @thunze

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596140
