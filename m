From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: inkscape: SIGTRAP crash upon opening files (including 'new document')
Date: Tue, 29 Jul 2025 23:24:01 +0000
Message-ID: <429486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429486
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

When starting inkscape, the greeting menu opens fine, but when opening an existing or new document, inkscape crashes with the following message:
```
** (org.inkscape.Inkscape:77666): ERROR **: 16:12:36.757:
unhandled exception (type std::exception) in signal handler:
what: std::bad_alloc

fish: Job 1, 'inkscape' terminated by signal SIGTRAP (Trace or breakpoint trap)
```
while starting inkscape, it also produces these:
```
Gtk-Message: 16:28:12.859: Failed to load module "colorreload-gtk-module"
CMSSystem::load_profiles: /run/current-system/sw/share/color/icc/colord/x11-colors.icc is not an ICC file!
CMSSystem::load_profiles: /run/current-system/sw/share/color/icc/colord/Crayons.icc is not an ICC file!
```
Update: I just observed that my emacs does not display any svg images anymore, which might be related. Cross-post on discourse: https://discourse.nixos.org/t/image-rendering-broken-in-inkscape-and-emacs-after-update/67360

### Steps to reproduce
- Open inkscape (v1.4.2 (ebf0e940d0, 2025-05-08))

- Press "new document", or open an existing svg

I run NixOS 25.05 with EXWM/Emacs, yet the error also occurs with XFCE

### Expected behaviour

inkscape does not crash..

### Screenshots

_No response_

### Relevant log output
```console
Core dump: (`NIX_DEBUG_INFO_DIRS=$(nix-build '<nixpkgs>' --no-out-link -A gtk3.debug)/lib/debug:$(nix-build '<nixpkgs>' --no-out-link -A glib.debug)/lib/debug coredumpctl gdb`)
                Stack trace of thread 91241:
                #0  0x0000fffee00e1454 __pthread_kill_implementation (libc.so.6 + 0x91454)
                #1  0x0000fffee008b75c raise (libc.so.6 + 0x3b75c)
                #2  0x0000fffee2e41398 g_log_default_handler (libglib-2.0.so.0 + 0x71398)
                #3  0x0000fffee2e416b0 g_logv (libglib-2.0.so.0 + 0x716b0)
                #4  0x0000fffee2e41954 g_log (libglib-2.0.so.0 + 0x71954)
                #5  0x0000fffee19cb99c _ZN4Glib25exception_handlers_invokeEv (libglibmm-2.4.so.1 + 0x6b99c)
                #6  0x0000fffee19d4c60 _ZN4Glib17SignalProxyNormal19slot0_void_callbackEP8_GObjectPv (libglibmm-2.4.so.1 + 0x74c60)
                #7  0x0000fffee3609858 g_closure_invoke (libgobject-2.0.so.0 + 0x19858)
                #8  0x0000fffee3620fd4 signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x30fd4)
                #9  0x0000fffee362274c signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x3274c)
                #10 0x0000fffee36282b4 g_signal_emit_valist (libgobject-2.0.so.0 + 0x382b4)
                #11 0x0000fffee362836c g_signal_emit (libgobject-2.0.so.0 + 0x3836c)
                #12 0x0000fffee0eefbb8 g_application_real_local_command_line (libgio-2.0.so.0 + 0x10fbb8)
                #13 0x0000fffee0eefd40 g_application_run (libgio-2.0.so.0 + 0x10fd40)
                #14 0x00000000004034bc main (/nix/store/nym1i2sh3k6h5k3sygx04j55rii3ymmb-inkscape-1.4.2/bin/.inkscape-wrapped + 0x34bc)
                #15 0x0000fffee00762b4 __libc_start_call_main (libc.so.6 + 0x262b4)
                #16 0x0000fffee0076398 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x26398)
                #17 0x0000000000403f30 _start (/nix/store/nym1i2sh3k6h5k3sygx04j55rii3ymmb-inkscape-1.4.2/bin/.inkscape-wrapped + 0x3f30)

                Stack trace of thread 91264:
                #0  0x0000fffee00db4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
                #1  0x0000fffee00de704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
                #2  0x0000fffee4c91eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
                #3  0x0000fffee4ca5b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
                #4  0x0000fffee4c9cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91247:
                #0  0x0000fffee014bee4 syscall (libc.so.6 + 0xfbee4)
                #1  0x0000fffee2e6cff8 g_cond_wait (libglib-2.0.so.0 + 0x9cff8)
                #2  0x0000fffee2df9f34 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29f34)
                #3  0x0000fffee2dfa508 g_async_queue_pop (libglib-2.0.so.0 + 0x2a508)
                #4  0x0000fffee372d920 fc_thread_func (libpangoft2-1.0.so.0 + 0xd920)
                #5  0x0000fffee2e6d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
                #6  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #7  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91251:
                #0  0x0000fffee014bee4 syscall (libc.so.6 + 0xfbee4)
                #1  0x0000fffee2e6cff8 g_cond_wait (libglib-2.0.so.0 + 0x9cff8)
                #2  0x0000fffee2df9f34 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29f34)
                #3  0x0000fffee2dfa508 g_async_queue_pop (libglib-2.0.so.0 + 0x2a508)
                #4  0x0000fffee372d920 fc_thread_func (libpangoft2-1.0.so.0 + 0xd920)
                #5  0x0000fffee2e6d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
                #6  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #7  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91255:
                #0  0x0000fffee014bee4 syscall (libc.so.6 + 0xfbee4)
                #1  0x0000fffee2e6d5c8 g_cond_wait_until (libglib-2.0.so.0 + 0x9d5c8)
                #2  0x0000fffee2df9efc g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29efc)
                #3  0x0000fffee2e6e03c g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9e03c)
                #4  0x0000fffee2e6d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91262:
                #0  0x0000fffee00db4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
                #1  0x0000fffee00de704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
                #2  0x0000fffee4c91eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
                #3  0x0000fffee4ca5b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
                #4  0x0000fffee4c9cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91245:
                #0  0x0000fffee01426fc ppoll (libc.so.6 + 0xf26fc)
                #1  0x0000fffee2e381c0 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x681c0)
                #2  0x0000fffee2e38b3c g_main_context_iteration (libglib-2.0.so.0 + 0x68b3c)
                #3  0x0000fffee2e38bac glib_worker_main (libglib-2.0.so.0 + 0x68bac)
                #4  0x0000fffee2e6d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91246:
                #0  0x0000fffee01426fc ppoll (libc.so.6 + 0xf26fc)
                #1  0x0000fffee2e381c0 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x681c0)
                #2  0x0000fffee2e38e0c g_main_loop_run (libglib-2.0.so.0 + 0x68e0c)
                #3  0x0000fffee0f37960 gdbus_shared_thread_func (libgio-2.0.so.0 + 0x157960)
                #4  0x0000fffee2e6d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91257:
                #0  0x0000fffee014bee4 syscall (libc.so.6 + 0xfbee4)
                #1  0x0000fffee2e6d5c8 g_cond_wait_until (libglib-2.0.so.0 + 0x9d5c8)
                #2  0x0000fffee2df9efc g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29efc)
                #3  0x0000fffee2e6e03c g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9e03c)
                #4  0x0000fffee2e6d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91244:
                #0  0x0000fffee014bee4 syscall (libc.so.6 + 0xfbee4)
                #1  0x0000fffee2e6cff8 g_cond_wait (libglib-2.0.so.0 + 0x9cff8)
                #2  0x0000fffee2df9f34 g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29f34)
                #3  0x0000fffee2e6dc44 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9dc44)
                #4  0x0000fffee2e6d8f0 g_thread_proxy (libglib-2.0.so.0 + 0x9d8f0)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91259:
                #0  0x0000fffee00db4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
                #1  0x0000fffee00de704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
                #2  0x0000fffee4c91eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
                #3  0x0000fffee4ca5b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
                #4  0x0000fffee4c9cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91258:
                #0  0x0000fffee00db4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
                #1  0x0000fffee00de704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
                #2  0x0000fffee4c91eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
                #3  0x0000fffee4ca5b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
                #4  0x0000fffee4c9cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91261:
                #0  0x0000fffee00db4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
                #1  0x0000fffee00de704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
                #2  0x0000fffee4c91eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
                #3  0x0000fffee4ca5b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
                #4  0x0000fffee4c9cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91260:
                #0  0x0000fffee00db4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
                #1  0x0000fffee00de704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
                #2  0x0000fffee4c91eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
                #3  0x0000fffee4ca5b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
                #4  0x0000fffee4c9cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)

                Stack trace of thread 91263:
                #0  0x0000fffee00db4e0 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x8b4e0)
                #1  0x0000fffee00de704 pthread_cond_wait@@GLIBC_2.17 (libc.so.6 + 0x8e704)
                #2  0x0000fffee4c91eb8 _ZN5boost4asio6detail9scheduler3runERNS_6system10error_codeE.isra.0 (libinkscape_base.so.1.4.2.0 + 0x12e1eb8)
                #3  0x0000fffee4ca5b74 _ZN5boost4asio6detail12posix_thread4funcINS0_11thread_pool15thread_functionEE3runEv (libinkscape_base.so.1.4.2.0 + 0x12f5b74)
                #4  0x0000fffee4c9cd9c boost_asio_detail_posix_thread_function (libinkscape_base.so.1.4.2.0 + 0x12ecd9c)
                #5  0x0000fffee00df54c start_thread (libc.so.6 + 0x8f54c)
                #6  0x0000fffee014e6cc thread_start (libc.so.6 + 0xfe6cc)
                ELF object binary architecture: AARCH64

(gdb) bt
#0  0x0000fffee00e1454 in __pthread_kill_implementation () from /nix/store/r7pnxs3cfl3qxwacj38iakpm5v1ch6lz-glibc-2.40-66/lib/libc.so.6
#1  0x0000fffee008b75c in raise () from /nix/store/r7pnxs3cfl3qxwacj38iakpm5v1ch6lz-glibc-2.40-66/lib/libc.so.6
#2  0x0000fffee2e41398 in g_log_default_handler (log_domain=log_domain@entry=0x0, log_level=log_level@entry=6, message=<optimized out>, unused_data=<optimized out>)
    at ../glib/gmessages.c:3436
#3  0x0000fffee2e416b0 in g_logv (log_domain=0x0, log_level=G_LOG_LEVEL_ERROR, format=<optimized out>, args=...) at ../glib/gmessages.c:1260
#4  0x0000fffee2e41954 in g_log (log_domain=<optimized out>, log_level=<optimized out>, format=<optimized out>) at ../glib/gmessages.c:1329
#5  0x0000fffee19cb99c in Glib::exception_handlers_invoke() () from /nix/store/hw6q9k9rsvrrf3kijnmcbc4c9gl5flxr-glibmm-2.66.8/lib/libglibmm-2.4.so.1
#6  0x0000fffee19d4c60 in Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) () from /nix/store/hw6q9k9rsvrrf3kijnmcbc4c9gl5flxr-glibmm-2.66.8/lib/libglibmm-2.4.so.1
#7  0x0000fffee3609858 in g_closure_invoke (closure=0x125c33f0, return_value=0x0, n_param_values=n_param_values@entry=1, param_values=param_values@entry=0xffffc4442e60,
    invocation_hint=invocation_hint@entry=0xffffc4442d90) at ../gobject/gclosure.c:835
#8  0x0000fffee3620fd4 in signal_emit_unlocked_R (node=node@entry=0xffffc4442f48, detail=detail@entry=0, instance=instance@entry=0x12581190, emission_return=emission_return@entry=0x0,
    instance_and_params=instance_and_params@entry=0xffffc4442e60) at ../gobject/gsignal.c:3975
#9  0x0000fffee362274c in signal_emit_valist_unlocked (instance=instance@entry=0x12581190, signal_id=signal_id@entry=8, detail=detail@entry=0, var_args=...) at ../gobject/gsignal.c:3534
#10 0x0000fffee36282b4 in g_signal_emit_valist (instance=0x12581190, signal_id=8, detail=0, var_args=...) at ../gobject/gsignal.c:3277
#11 0x0000fffee362836c in g_signal_emit (instance=<optimized out>, signal_id=<optimized out>, detail=<optimized out>) at ../gobject/gsignal.c:3597
#12 0x0000fffee0eefbb8 in g_application_real_local_command_line (application=0x12581190, arguments=0xffffc4443278, exit_status=0xffffc4443274) at ../gio/gapplication.c:1188
#13 0x0000fffee0eefd40 in g_application_run (application=0x12581190, argc=1, argv=0x124cfdd0) at ../gio/gapplication.c:2684
#14 0x00000000004034bc in main ()
```
### Additional context

Maybe my envrionment is an issue, so I paste it for additional context
```
NIX_STORE=/nix/store
HOST_PATH=/nix/store/nym1i2sh3k6h5k3sygx04j55rii3ymmb-inkscape-1.4.2/bin:/nix/store/ybb017q1kkbindg9z5rl4sylch8f3cmv-coreutils-9.7/bin:/nix/store/s0ims0s25bm396qxq4kc9bx9v21y9wfm-findutils-4.10.0/bin:/nix/store/iaylv4cad8wik3lpc85rj815asv09h54-diffutils-3.12/bin:/nix/store/kmwgkp76m7969mdrvzph5sg8m29pyzki-gnused-4.9/bin:/nix/store/vixhy1sf3lak31ls61z85jqb8abz2z3j-gnugrep-3.11/bin:/nix/store/siv7v7qsg23j7zln755g8hkkb55wvq7l-gawk-5.3.2/bin:/nix/store/r2kpbpznwwsr2hphh6mys9gx3ryccvvn-gnutar-1.35/bin:/nix/store/jg5rdhg7limrg9fdgiw3j3cddk1xzgxp-gzip-1.14/bin:/nix/store/dlmzw9fvh99d817j5h6dhxq8ddycbh9i-bzip2-1.0.8-bin/bin:/nix/store/lhz54igyap7nz5vxqhkmwfayj53qln4r-gnumake-4.4.1/bin:/nix/store/73w6mr7zwjny5p2jbghmn4ii0vvz3alk-bash-5.2p37/bin:/nix/store/vxfhnbmx12j9mar32jk55wpg2z7djjw0-patch-2.7.6/bin:/nix/store/jn79vjkp2vbg240i53s49vgwh8bf30n3-xz-5.8.1-bin/bin:/nix/store/1qhxvy3b28n6hw756l5i2qvxm8qgxwdq-file-5.45/bin
NIX_BUILD_CORES=8
NIX_USER_PROFILE_DIR=/nix/var/nix/profiles/per-user/moritz
__structuredAttrs=
XDG_RUNTIME_DIR=/run/user/1000
XDG_SEAT_PATH=/org/freedesktop/DisplayManager/Seat0
LESSKEYIN_SYSTEM=/nix/store/0lhvg5cxzvnfnfjln95zwnhlyf86hzvs-lessconfig
GTK_A11Y=none
NIX_BUILD_TOP=/tmp/nix-shell-64308-0
builder=/nix/store/73w6mr7zwjny5p2jbghmn4ii0vvz3alk-bash-5.2p37/bin/bash
SNAKEMAKE_CONDA_PREFIX=/home/moritz/.conda
TZDIR=/etc/zoneinfo
stdenv=/nix/store/2vqg78xvjc9ppy0ppn2qysjdf6wvy58l-stdenv-linux
NO_AT_BRIDGE=1
XDG_SESSION_TYPE=x11
XDG_DATA_DIRS=/nix/store/8fcki8fl9a6d3k05mchyj6nzlpdkwxsi-patchelf-0.15.0/share:/nix/store/6n9rlwsb02p14pky576xvfsbabdlym0w-desktops/share:/home/moritz/.nix-profile/share:/nix/profile/share:/home/moritz/.local/state/nix/profile/share:/etc/profiles/per-user/moritz/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share
XDG_CONFIG_DIRS=/etc/xdg:/home/moritz/.nix-profile/etc/xdg:/nix/profile/etc/xdg:/home/moritz/.local/state/nix/profile/etc/xdg:/etc/profiles/per-user/moritz/etc/xdg:/nix/var/nix/profiles/default/etc/xdg:/run/current-system/sw/etc/xdg
RANLIB=ranlib
COLORFGBG=default;default
XDG_VTNR=7
CUPS_DATADIR=/nix/store/anffnarl4x5q2lyk852dcbc70zwb3ajy-cups-progs/share/cups
__ETC_PROFILE_DONE=1
DISPLAY=:0
buildCommandPath=/tmp/nix-shell-64308-0/.attr-0
OBJDUMP=objdump
XDG_SEAT=seat0
LD=ld
PAGER=less
nativeBuildInputs=
emacsWithPackages_siteLispNative=/nix/store/08g9440di2h7dsk412179kmla6k8mdz4-emacs-packages-deps/share/emacs/native-lisp
depsHostHostPropagated=
enableParallelBuilding=1
emacsWithPackages_invocationDirectory=/nix/store/cxkh4cxjklgdcp06aal5qnd3i5h0x8mj-emacs-with-packages-30.1/bin/
LOGNAME=moritz
EMACSNATIVELOADPATH=/nix/store/08g9440di2h7dsk412179kmla6k8mdz4-emacs-packages-deps/share/emacs/native-lisp:
TERMINFO_DIRS=/home/moritz/.nix-profile/share/terminfo:/nix/profile/share/terminfo:/home/moritz/.local/state/nix/profile/share/terminfo:/etc/profiles/per-user/moritz/share/terminfo:/nix/var/nix/profiles/default/share/terminfo:/run/current-system/sw/share/terminfo
TMUX_PANE=%2
cmakeFlags=
emacsWithPackages_invocationName=emacs
__NIXOS_SET_ENVIRONMENT_DONE=1
passAsFile=buildCommand
LIBEXEC_PATH=/home/moritz/.nix-profile/libexec:/nix/profile/libexec:/home/moritz/.local/state/nix/profile/libexec:/etc/profiles/per-user/moritz/libexec:/nix/var/nix/profiles/default/libexec:/run/current-system/sw/libexec
XCURSOR_PATH=/home/moritz/.icons:/home/moritz/.local/share/icons:/home/moritz/.nix-profile/share/icons:/home/moritz/.nix-profile/share/pixmaps:/nix/profile/share/icons:/nix/profile/share/pixmaps:/home/moritz/.local/state/nix/profile/share/icons:/home/moritz/.local/state/nix/profile/share/pixmaps:/etc/profiles/per-user/moritz/share/icons:/etc/profiles/per-user/moritz/share/pixmaps:/nix/var/nix/profiles/default/share/icons:/nix/var/nix/profiles/default/share/pixmaps:/run/current-system/sw/share/icons:/run/current-system/sw/share/pixmaps
depsBuildBuild=
SHELL=/run/current-system/sw/bin/fish
XDG_GREETER_DATA_DIR=/var/lib/lightdm-data/moritz
NIX_PROFILES=/run/current-system/sw /nix/var/nix/profiles/default /etc/profiles/per-user/moritz /home/moritz/.local/state/nix/profile /nix/profile /home/moritz/.nix-profile
XMODIFIERS=@im=fcitx
NIXPKGS_CONFIG=/etc/nix/nixpkgs-config.nix
COLORTERM=truecolor
system=aarch64-linux
GDK_PIXBUF_MODULE_FILE=/nix/store/wqkpbw0yqks63j84p1cj1ka02kgjg6nc-gdk-pixbuf-loaders.cache
GTK_PATH=/home/moritz/.nix-profile/lib/gtk-2.0:/home/moritz/.nix-profile/lib/gtk-3.0:/home/moritz/.nix-profile/lib/gtk-4.0:/nix/profile/lib/gtk-2.0:/nix/profile/lib/gtk-3.0:/nix/profile/lib/gtk-4.0:/home/moritz/.local/state/nix/profile/lib/gtk-2.0:/home/moritz/.local/state/nix/profile/lib/gtk-3.0:/home/moritz/.local/state/nix/profile/lib/gtk-4.0:/etc/profiles/per-user/moritz/lib/gtk-2.0:/etc/profiles/per-user/moritz/lib/gtk-3.0:/etc/profiles/per-user/moritz/lib/gtk-4.0:/nix/var/nix/profiles/default/lib/gtk-2.0:/nix/var/nix/profiles/default/lib/gtk-3.0:/nix/var/nix/profiles/default/lib/gtk-4.0:/run/current-system/sw/lib/gtk-2.0:/run/current-system/sw/lib/gtk-3.0:/run/current-system/sw/lib/gtk-4.0
TMP=/tmp/nix-shell-64308-0
EDITOR=vim
CXX=g++
name=shell
QT_AUTO_SCREEN_SCALE_FACTOR=1
OLDPWD=/home/moritz
NIX_LDFLAGS=-rpath /nix/store/8bfaq6hkwsj8h8wsrh67iir447smqbcg-shell/lib 
MCFLY_HISTFILE=/home/moritz/.local/share/fish/fish_history
mesonFlags=
depsTargetTarget=
propagatedNativeBuildInputs=
IN_NIX_SHELL=impure
XDG_SESSION_CLASS=user
XAUTHORITY=/home/moritz/.Xauthority
NIX_BINTOOLS_WRAPPER_TARGET_HOST_aarch64_unknown_linux_gnu=1
DBUS_SESSION_BUS_ADDRESS=unix:path=/run/user/1000/bus
buildInputs=/nix/store/nym1i2sh3k6h5k3sygx04j55rii3ymmb-inkscape-1.4.2
PWD=/home/moritz
NIX_HARDENING_ENABLE=bindnow format fortify fortify3 pic relro stackclashprotection stackprotector strictoverflow zerocallusedregs
SSH_ASKPASS=/nix/store/2kj50kk6j5pqln54k7f4cxgi2chr01wf-x11-ssh-askpass-1.2.4.1/libexec/x11-ssh-askpass
enableParallelInstalling=1
NIX_CFLAGS_COMPILE= -frandom-seed=8bfaq6hkws
INFOPATH=/home/moritz/.nix-profile/info:/home/moritz/.nix-profile/share/info:/nix/profile/info:/nix/profile/share/info:/home/moritz/.local/state/nix/profile/info:/home/moritz/.local/state/nix/profile/share/info:/etc/profiles/per-user/moritz/info:/etc/profiles/per-user/moritz/share/info:/nix/var/nix/profiles/default/info:/nix/var/nix/profiles/default/share/info:/run/current-system/sw/info:/run/current-system/sw/share/info
LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive
configureFlags=
INSIDE_EXWM=1
TERM=xterm-256color
TMPDIR=/tmp/nix-shell-64308-0
patches=
TERM_PROGRAM_VERSION=3.5a
GPG_TTY=/dev/pts/0
NIX_CC_WRAPPER_TARGET_HOST_aarch64_unknown_linux_gnu=1
WINDOWID=16777222
TMUX=/tmp/tmux-1000/default,53750,1
depsBuildTarget=
STRINGS=strings
XDG_CURRENT_DESKTOP=none+exwm
MCFLY_HISTORY=/dev/null
DESKTOP_SESSION=none+exwm
AR=ar
out=/nix/store/8bfaq6hkwsj8h8wsrh67iir447smqbcg-shell
XDG_SESSION_ID=4
ALSA_CONFIG_UCM2=/nix/store/a50qf9j4cnb2czn6z2n60wicba40srbb-alsa-ucm-conf-1.2.12-asahi-8/share/alsa/ucm2
enableParallelChecking=1
QT_QPA_PLATFORM_PLUGIN_PATH=/nix/store/h3hfk5h2vyhy0zczqkg79gk5gyhpgvrj-qtbase-5.15.17-bin/lib/qt-5.15.17/plugins
shell=/nix/store/73w6mr7zwjny5p2jbghmn4ii0vvz3alk-bash-5.2p37/bin/bash
PATH=/home/moritz/bin:/home/moritz/.mamba/condabin:/nix/store/1brs01aacvarh208jyqlqb2wr00i0wm3-bash-interactive-5.2p37/bin:/nix/store/8fcki8fl9a6d3k05mchyj6nzlpdkwxsi-patchelf-0.15.0/bin:/nix/store/31rvasjj1iqhknhkng27bvajgjpvkhw3-gcc-wrapper-14.2.1.20250322/bin:/nix/store/h1cq6d1phhyfijrxm7hp16w8sz8a5r7v-gcc-14.2.1.20250322/bin:/nix/store/1pwgi086rj273ira9nad21cn5fwm8bs6-glibc-2.40-66-bin/bin:/nix/store/ybb017q1kkbindg9z5rl4sylch8f3cmv-coreutils-9.7/bin:/nix/store/410mgdyqq1hc494l4b1gjpllwxw4haf4-binutils-wrapper-2.44/bin:/nix/store/z59p7fvjingyycpr25dkiaizxqsqzia3-binutils-2.44/bin:/nix/store/nym1i2sh3k6h5k3sygx04j55rii3ymmb-inkscape-1.4.2/bin:/nix/store/ybb017q1kkbindg9z5rl4sylch8f3cmv-coreutils-9.7/bin:/nix/store/s0ims0s25bm396qxq4kc9bx9v21y9wfm-findutils-4.10.0/bin:/nix/store/iaylv4cad8wik3lpc85rj815asv09h54-diffutils-3.12/bin:/nix/store/kmwgkp76m7969mdrvzph5sg8m29pyzki-gnused-4.9/bin:/nix/store/vixhy1sf3lak31ls61z85jqb8abz2z3j-gnugrep-3.11/bin:/nix/store/siv7v7qsg23j7zln755g8hkkb55wvq7l-gawk-5.3.2/bin:/nix/store/r2kpbpznwwsr2hphh6mys9gx3ryccvvn-gnutar-1.35/bin:/nix/store/jg5rdhg7limrg9fdgiw3j3cddk1xzgxp-gzip-1.14/bin:/nix/store/dlmzw9fvh99d817j5h6dhxq8ddycbh9i-bzip2-1.0.8-bin/bin:/nix/store/lhz54igyap7nz5vxqhkmwfayj53qln4r-gnumake-4.4.1/bin:/nix/store/73w6mr7zwjny5p2jbghmn4ii0vvz3alk-bash-5.2p37/bin:/nix/store/vxfhnbmx12j9mar32jk55wpg2z7djjw0-patch-2.7.6/bin:/nix/store/jn79vjkp2vbg240i53s49vgwh8bf30n3-xz-5.8.1-bin/bin:/nix/store/1qhxvy3b28n6hw756l5i2qvxm8qgxwdq-file-5.45/bin:/home/moritz/bin:/run/wrappers/bin:/home/moritz/.nix-profile/bin:/nix/profile/bin:/home/moritz/.local/state/nix/profile/bin:/etc/profiles/per-user/moritz/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/nix/store/08g9440di2h7dsk412179kmla6k8mdz4-emacs-packages-deps/bin:/nix/store/7mg8xbic99v8n4mflc3hrk9h78cqfwyr-emacs-30.1/libexec/emacs/30.1/aarch64-unknown-linux-gnu
JOURNAL_STREAM=9:262336
LS_COLORS=rs=0:di=01;34:ln=01;36:mh=00:pi=40;33:so=01;35:do=01;35:bd=40;33;01:cd=40;33;01:or=40;31;01:mi=00:su=37;41:sg=30;43:ca=00:tw=30;42:ow=34;42:st=37;44:ex=01;32:*.7z=01;31:*.ace=01;31:*.alz=01;31:*.apk=01;31:*.arc=01;31:*.arj=01;31:*.bz=01;31:*.bz2=01;31:*.cab=01;31:*.cpio=01;31:*.crate=01;31:*.deb=01;31:*.drpm=01;31:*.dwm=01;31:*.dz=01;31:*.ear=01;31:*.egg=01;31:*.esd=01;31:*.gz=01;31:*.jar=01;31:*.lha=01;31:*.lrz=01;31:*.lz=01;31:*.lz4=01;31:*.lzh=01;31:*.lzma=01;31:*.lzo=01;31:*.pyz=01;31:*.rar=01;31:*.rpm=01;31:*.rz=01;31:*.sar=01;31:*.swm=01;31:*.t7z=01;31:*.tar=01;31:*.taz=01;31:*.tbz=01;31:*.tbz2=01;31:*.tgz=01;31:*.tlz=01;31:*.txz=01;31:*.tz=01;31:*.tzo=01;31:*.tzst=01;31:*.udeb=01;31:*.war=01;31:*.whl=01;31:*.wim=01;31:*.xz=01;31:*.z=01;31:*.zip=01;31:*.zoo=01;31:*.zst=01;31:*.avif=01;35:*.jpg=01;35:*.jpeg=01;35:*.jxl=01;35:*.mjpg=01;35:*.mjpeg=01;35:*.gif=01;35:*.bmp=01;35:*.pbm=01;35:*.pgm=01;35:*.ppm=01;35:*.tga=01;35:*.xbm=01;35:*.xpm=01;35:*.tif=01;35:*.tiff=01;35:*.png=01;35:*.svg=01;35:*.svgz=01;35:*.mng=01;35:*.pcx=01;35:*.mov=01;35:*.mpg=01;35:*.mpeg=01;35:*.m2v=01;35:*.mkv=01;35:*.webm=01;35:*.webp=01;35:*.ogm=01;35:*.mp4=01;35:*.m4v=01;35:*.mp4v=01;35:*.vob=01;35:*.qt=01;35:*.nuv=01;35:*.wmv=01;35:*.asf=01;35:*.rm=01;35:*.rmvb=01;35:*.flc=01;35:*.avi=01;35:*.fli=01;35:*.flv=01;35:*.gl=01;35:*.dl=01;35:*.xcf=01;35:*.xwd=01;35:*.yuv=01;35:*.cgm=01;35:*.emf=01;35:*.ogv=01;35:*.ogx=01;35:*.aac=00;36:*.au=00;36:*.flac=00;36:*.m4a=00;36:*.mid=00;36:*.midi=00;36:*.mka=00;36:*.mp3=00;36:*.mpc=00;36:*.ogg=00;36:*.ra=00;36:*.wav=00;36:*.oga=00;36:*.opus=00;36:*.spx=00;36:*.xspf=00;36:*~=00;90:*#=00;90:*.bak=00;90:*.crdownload=00;90:*.dpkg-dist=00;90:*.dpkg-new=00;90:*.dpkg-old=00;90:*.dpkg-tmp=00;90:*.old=00;90:*.orig=00;90:*.part=00;90:*.rej=00;90:*.rpmnew=00;90:*.rpmorig=00;90:*.rpmsave=00;90:*.swp=00;90:*.tmp=00;90:*.ucf-dist=00;90:*.ucf-new=00;90:*.ucf-old=00;90:
CC=gcc
NIX_PATH=/home/moritz/.nix-defexpr/channels:nixpkgs=/nix/store/vjk8x60zj28wj5n07276s0cj7594bncn-source
SIZE=size
GDK_DPI_SCALE=1.2
GTK_SCALE=2
HOME=/home/moritz
depsTargetTargetPropagated=
SSH_AUTH_SOCK=/run/user/1000/ssh-agent
ANY_NIX_SHELL_PKGS= inkscape
TERM_PROGRAM=tmux
QUTE_BIB_FILEPATH=/home/moritz/wiki/papers/references.bib
doInstallCheck=
is_vim=ps -o state= -o comm= -t '#{pane_tty}'     | grep -iqE '^[^TXZ ]+ +(\S+\/)?g?(view|n?vim?x?)(diff)?$'
depsHostHost=
POWERLINE_COMMAND=powerline
NIX_CC=/nix/store/31rvasjj1iqhknhkng27bvajgjpvkhw3-gcc-wrapper-14.2.1.20250322
TEMPDIR=/tmp/nix-shell-64308-0
XDG_SESSION_DESKTOP=none+exwm
OBJCOPY=objcopy
LANG=en_US.UTF-8
GDK_SCALE=1
doCheck=
USER=moritz
outputs=out
GIO_EXTRA_MODULES=/nix/store/g5nq36gcddzb2mnyvcc74400b548qjmf-gvfs-1.57.2/lib/gio/modules:/nix/store/4ns27bmilm68ipiaikjpxahbb9b7bpg9-glib-networking-2.80.1/lib/gio/modules:/nix/store/azbwa3gsijimq2h6kzdd9a46vz2as2v2-dconf-0.40.0-lib/lib/gio/modules
AS=as
STRIP=strip
NIX_ENFORCE_NO_NATIVE=1
GTK_IM_MODULE=fcitx
CONFIG_SHELL=/nix/store/73w6mr7zwjny5p2jbghmn4ii0vvz3alk-bash-5.2p37/bin/bash
READELF=readelf
emacsWithPackages_siteLisp=/nix/store/08g9440di2h7dsk412179kmla6k8mdz4-emacs-packages-deps/share/emacs/site-lisp
TERMINFO=/nix/store/21w8kz4vsf2v4dh1mmwclhjaazwdc776-rxvt-unicode-unwrapped-9.31-terminfo/share/terminfo
NIX_BINTOOLS=/nix/store/410mgdyqq1hc494l4b1gjpllwxw4haf4-binutils-wrapper-2.44
__fish_nixos_env_preinit_sourced=1
depsBuildTargetPropagated=
QTWEBKIT_PLUGIN_PATH=/home/moritz/.nix-profile/lib/mozilla/plugins/:/nix/profile/lib/mozilla/plugins/:/home/moritz/.local/state/nix/profile/lib/mozilla/plugins/:/etc/profiles/per-user/moritz/lib/mozilla/plugins/:/nix/var/nix/profiles/default/lib/mozilla/plugins/:/run/current-system/sw/lib/mozilla/plugins/
QT_SCALE_FACTOR=1.2
strictDeps=
SNAKEMAKE_PROFILE=default
EMACSLOADPATH=/nix/store/08g9440di2h7dsk412179kmla6k8mdz4-emacs-packages-deps/share/emacs/site-lisp:
propagatedBuildInputs=
SOURCE_DATE_EPOCH=315532800
depsBuildBuildPropagated=
TEMP=/tmp/nix-shell-64308-0
NM=nm
GDMSESSION=none+exwm
MCFLY_SESSION_ID=i1LwiaaQ6JQtHdZzAbjAd9IM
XDG_SESSION_PATH=/org/freedesktop/DisplayManager/Session1
QT_IM_MODULE=fcitx
SHLVL=6
```
### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.14.8-asahi, NixOS, 25.05 (Warbler), 25.05.20250726.13e8d35`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/vjk8x60zj28wj5n07276s0cj7594bncn-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429486
