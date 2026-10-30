From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pinta: segfault on startup
Date: Fri, 30 Oct 2026 20:54:42 +0000
Message-ID: <581132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581132
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

starting pinta results in a segfault.

### Steps to reproduce
```
$ nix-shell -p pinta
$ pinta
```
### Minimal reproducer
```nix

```
### Expected behaviour

launches without crash

### Screenshots

_No response_

### Relevant log output
```console
Oct 30 14:20:50 thxpod xmonad[282025]: Created TensorFlow Lite XNNPACK delegate for CPU.
Oct 30 14:42:19 thxpod kernel: Pinta[425408]: segfault at 6100736e615c ip 00007f42a016676e sp 00007ffedc64ea48 error 4 in libgobject-2.0.so.0.8800.3[3f76e,7f42a0137000+38000] likely on CPU 4>
Oct 30 14:42:19 thxpod kernel: Code: 5b 48 8b 07 48 85 c0 74 53 48 8b 00 48 3d fc 03 00 00 77 38 48 8d 15 41 4c 02 00 48 c1 e8 02 48 8b 04 c2 31 d2 48 85 c0 74 0f <0f> b6 50 0c 48 39 74 d0 4>
Oct 30 14:42:19 thxpod systemd-coredump[425440]: Process 425408 (Pinta) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Oct 30 14:42:19 thxpod systemd[1]: Started Process Core Dump (PID 425440/UID 0).
                                                 ELF object binary architecture: AMD x86-64
                                                 #8  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #7  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #6  0x00007f0164f47a38 impl_thrd_routine (libgallium-26.1.8.so + 0x747a38)
                                                 #5  0x00007f0164efa7dc util_queue_thread_func (libgallium-26.1.8.so + 0x6fa7dc)
                                                 #4  0x00007f0164f47b09 cnd_wait (libgallium-26.1.8.so + 0x747b09)
                                                 #3  0x00007f42a509d22e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d22e)
                                                 #2  0x00007f42a509a7cc __futex_abstimed_wait_common (libc.so.6 + 0x9a7cc)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425431:

                                                 #8  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #7  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #6  0x00007f0164f47a38 impl_thrd_routine (libgallium-26.1.8.so + 0x747a38)
                                                 #5  0x00007f0164efa7dc util_queue_thread_func (libgallium-26.1.8.so + 0x6fa7dc)
                                                 #4  0x00007f0164f47b09 cnd_wait (libgallium-26.1.8.so + 0x747b09)
                                                 #3  0x00007f42a509d22e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d22e)
                                                 #2  0x00007f42a509a7cc __futex_abstimed_wait_common (libc.so.6 + 0x9a7cc)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425426:

                                                 #9  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #8  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #7  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #6  0x00007f016c72f86d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd86d)
                                                 #5  0x00007f42a46f1adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                                                 #4  0x00007f42a46f1308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                                                 #3  0x00007f42a5117fb6 ppoll (libc.so.6 + 0x117fb6)
                                                 #2  0x00007f42a509a0c4 __syscall_cancel (libc.so.6 + 0x9a0c4)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425429:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4726452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                 #2  0x00007f42a46b506d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                 #1  0x00007f42a472597b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425439:

                                                 #9  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #8  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #7  0x00007f42a24e4366 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4366)
                                                 #6  0x00007f42a23cbdf5 _ZN19DbgTransportSession21TransportWorkerStaticEPv (libcoreclr.so + 0x3cbdf5)
                                                 #5  0x00007f42a23cce27 _ZN19DbgTransportSession15TransportWorkerEv (libcoreclr.so + 0x3cce27)
                                                 #4  0x00007f42a23d2f9d _ZN10TwoWayPipe17WaitForConnectionEv (libcoreclr.so + 0x3d2f9d)
                                                 #3  0x00007f42a51177b7 __open (libc.so.6 + 0x1177b7)
                                                 #2  0x00007f42a509a0c4 __syscall_cancel (libc.so.6 + 0x9a0c4)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425413:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4726452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                 #2  0x00007f42a46b506d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                 #1  0x00007f42a472597b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425434:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4726452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                 #2  0x00007f42a46b506d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                 #1  0x00007f42a472597b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425435:

                                                 #7  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #6  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #5  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #4  0x00007f42926129c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                                                 #3  0x00007f42a46b55a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                                                 #2  0x00007f42a46b50ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                                                 #1  0x00007f42a4725457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425423:

                                                 #8  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #7  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #6  0x00007f0164f47a38 impl_thrd_routine (libgallium-26.1.8.so + 0x747a38)
                                                 #5  0x00007f0164efa7dc util_queue_thread_func (libgallium-26.1.8.so + 0x6fa7dc)
                                                 #4  0x00007f0164f47b09 cnd_wait (libgallium-26.1.8.so + 0x747b09)
                                                 #3  0x00007f42a509d22e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d22e)
                                                 #2  0x00007f42a509a7cc __futex_abstimed_wait_common (libc.so.6 + 0x9a7cc)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425432:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4725ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                                                 #2  0x00007f42a46b50ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                                                 #1  0x00007f42a4725457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425417:

                                                 #8  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #7  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #6  0x00007f0164f47a38 impl_thrd_routine (libgallium-26.1.8.so + 0x747a38)
                                                 #5  0x00007f0164efa7dc util_queue_thread_func (libgallium-26.1.8.so + 0x6fa7dc)
                                                 #4  0x00007f0164f47b09 cnd_wait (libgallium-26.1.8.so + 0x747b09)
                                                 #3  0x00007f42a509d22e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d22e)
                                                 #2  0x00007f42a509a7cc __futex_abstimed_wait_common (libc.so.6 + 0x9a7cc)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425424:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4726452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                 #2  0x00007f42a46b506d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                 #1  0x00007f42a472597b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425428:

                                                 #14 0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #13 0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #12 0x00007f42a24e4366 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4366)
                                                 #11 0x00007f42a216d450 _ZN24TieredCompilationManager29BackgroundWorkerBootstrapper0EPv (libcoreclr.so + 0x16d450)
                                                 #10 0x00007f42a216a2dd _ZN17ManagedThreadBase7KickOffEPFvPvES0_ (libcoreclr.so + 0x16a2dd)
                                                 #9  0x00007f42a2169ef8 _ZL31ManagedThreadBase_DispatchOuterP22ManagedThreadCallState (libcoreclr.so + 0x169ef8)
                                                 #8  0x00007f42a216d54e _ZN24TieredCompilationManager29BackgroundWorkerBootstrapper1EPv (libcoreclr.so + 0x16d54e)
                                                 #7  0x00007f42a216d6aa _ZN24TieredCompilationManager21BackgroundWorkerStartEv (libcoreclr.so + 0x16d6aa)
                                                 #6  0x00007f42a24dd8f9 SleepEx (libcoreclr.so + 0x4dd8f9)
                                                 #5  0x00007f42a24d83ca _ZN7CorUnix26CPalSynchronizationManager11BlockThreadEPNS_10CPalThreadEjbbPNS_18ThreadWakeupReasonEPj (libcoreclr.so + >
                                                 #4  0x00007f42a24d8775 _ZN7CorUnix26CPalSynchronizationManager16ThreadNativeWaitEPNS_21_ThreadNativeWaitDataEjPNS_18ThreadWakeupReasonEPj (li>
                                                 #3  0x00007f42a509d440 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d440)
                                                 #2  0x00007f42a509a7cc __futex_abstimed_wait_common (libc.so.6 + 0x9a7cc)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425416:

                                                 #9  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #8  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #7  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #6  0x00007f4220d4358e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x14358e)
                                                 #5  0x00007f42a46f1d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                                                 #4  0x00007f42a46f1308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                                                 #3  0x00007f42a5117fb6 ppoll (libc.so.6 + 0x117fb6)
                                                 #2  0x00007f42a509a0c4 __syscall_cancel (libc.so.6 + 0x9a0c4)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425419:

                                                 #8  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #7  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #6  0x00007f0164f47a38 impl_thrd_routine (libgallium-26.1.8.so + 0x747a38)
                                                 #5  0x00007f0164efa7dc util_queue_thread_func (libgallium-26.1.8.so + 0x6fa7dc)
                                                 #4  0x00007f0164f47b09 cnd_wait (libgallium-26.1.8.so + 0x747b09)
                                                 #3  0x00007f42a509d22e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d22e)
                                                 #2  0x00007f42a509a7cc __futex_abstimed_wait_common (libc.so.6 + 0x9a7cc)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425427:

                                                 #3  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #2  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #1  0x00007f42a56be1ee ust_listener_thread (liblttng-ust.so.0 + 0x211ee)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425410:

                                                 #9  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #8  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #7  0x00007f42a24e4366 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4366)
                                                 #6  0x00007f42a24889b2 _ZL13server_threadPv (libcoreclr.so + 0x4889b2)
                                                 #5  0x00007f42a248ae19 _Z47ds_ipc_stream_factory_get_next_available_streamPFvPKcjE (libcoreclr.so + 0x48ae19)
                                                 #4  0x00007f42a23d24a8 _Z11ds_ipc_pollP25_DiagnosticsIpcPollHandlemjPFvPKcjE (libcoreclr.so + 0x3d24a8)
                                                 #3  0x00007f42a5117a0e __poll (libc.so.6 + 0x117a0e)
                                                 #2  0x00007f42a509a0c4 __syscall_cancel (libc.so.6 + 0x9a0c4)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425412:

                                                 #13 0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #12 0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #11 0x00007f42a24e4366 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4366)
                                                 #10 0x00007f42a23c9fc5 _ZN16DebuggerRCThread16ThreadProcStaticEPv (libcoreclr.so + 0x3c9fc5)
                                                 #9  0x00007f42a23ca2ef _ZN16DebuggerRCThread10ThreadProcEv (libcoreclr.so + 0x3ca2ef)
                                                 #8  0x00007f42a23ca4a4 _ZN16DebuggerRCThread8MainLoopEv (libcoreclr.so + 0x3ca4a4)
                                                 #7  0x00007f42a24dd413 WaitForMultipleObjectsEx (libcoreclr.so + 0x4dd413)
                                                 #6  0x00007f42a24dd104 _ZN7CorUnix32InternalWaitForMultipleObjectsExEPNS_10CPalThreadEjPKPvijii (libcoreclr.so + 0x4dd104)
                                                 #5  0x00007f42a24d83ca _ZN7CorUnix26CPalSynchronizationManager11BlockThreadEPNS_10CPalThreadEjbbPNS_18ThreadWakeupReasonEPj (libcoreclr.so + >
                                                 #4  0x00007f42a24d87d2 _ZN7CorUnix26CPalSynchronizationManager16ThreadNativeWaitEPNS_21_ThreadNativeWaitDataEjPNS_18ThreadWakeupReasonEPj (li>
                                                 #3  0x00007f42a509d22e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d22e)
                                                 #2  0x00007f42a509a7cc __futex_abstimed_wait_common (libc.so.6 + 0x9a7cc)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425414:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4726452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                 #2  0x00007f42a46b506d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                 #1  0x00007f42a472597b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425433:

                                                 #9  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #8  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #7  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #6  0x00007f42a46f1b31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                                                 #5  0x00007f42a46f1adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                                                 #4  0x00007f42a46f1308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                                                 #3  0x00007f42a5117fb6 ppoll (libc.so.6 + 0x117fb6)
                                                 #2  0x00007f42a509a0c4 __syscall_cancel (libc.so.6 + 0x9a0c4)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425418:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4726452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                 #2  0x00007f42a46b506d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                 #1  0x00007f42a472597b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425430:

                                                 #3  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #2  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #1  0x00007f42a56be1ee ust_listener_thread (liblttng-ust.so.0 + 0x211ee)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425409:

                                                 #16 0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #15 0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #14 0x00007f42a24e4366 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4366)
                                                 #13 0x00007f42a21db3a8 _ZN15FinalizerThread20FinalizerThreadStartEPv (libcoreclr.so + 0x1db3a8)
                                                 #12 0x00007f42a216a32d _ZN17ManagedThreadBase13FinalizerBaseEPFvPvE (libcoreclr.so + 0x16a32d)
                                                 #11 0x00007f42a2169ef8 _ZL31ManagedThreadBase_DispatchOuterP22ManagedThreadCallState (libcoreclr.so + 0x169ef8)
                                                 #10 0x00007f42a21db13f _ZN15FinalizerThread21FinalizerThreadWorkerEPv (libcoreclr.so + 0x1db13f)
                                                 #9  0x00007f42a21daf2f _ZN15FinalizerThread21WaitForFinalizerEventEP8CLREvent (libcoreclr.so + 0x1daf2f)
                                                 #8  0x00007f42a2272dfb _ZN12CLREventBase6WaitExEj8WaitModeP11PendingSync (libcoreclr.so + 0x272dfb)
                                                 #7  0x00007f42a24dd319 WaitForSingleObjectEx (libcoreclr.so + 0x4dd319)
                                                 #6  0x00007f42a24dd104 _ZN7CorUnix32InternalWaitForMultipleObjectsExEPNS_10CPalThreadEjPKPvijii (libcoreclr.so + 0x4dd104)
                                                 #5  0x00007f42a24d83ca _ZN7CorUnix26CPalSynchronizationManager11BlockThreadEPNS_10CPalThreadEjbbPNS_18ThreadWakeupReasonEPj (libcoreclr.so + >
                                                 #4  0x00007f42a24d8775 _ZN7CorUnix26CPalSynchronizationManager16ThreadNativeWaitEPNS_21_ThreadNativeWaitDataEjPNS_18ThreadWakeupReasonEPj (li>
                                                 #3  0x00007f42a509d440 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d440)
                                                 #2  0x00007f42a509a7cc __futex_abstimed_wait_common (libc.so.6 + 0x9a7cc)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425415:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4726452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                 #2  0x00007f42a46b506d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                 #1  0x00007f42a472597b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425438:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4726452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                 #2  0x00007f42a46b506d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                 #1  0x00007f42a472597b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425437:

                                                 #6  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #5  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #4  0x00007f42a4725c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                 #3  0x00007f42a4726452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                 #2  0x00007f42a46b506d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                 #1  0x00007f42a472597b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                 #0  0x00007f42a512348d syscall (libc.so.6 + 0x12348d)
                                                 Stack trace of thread 425436:

                                                 #8  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #7  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #6  0x00007f0164f47a38 impl_thrd_routine (libgallium-26.1.8.so + 0x747a38)
                                                 #5  0x00007f0164efa7dc util_queue_thread_func (libgallium-26.1.8.so + 0x6fa7dc)
                                                 #4  0x00007f0164f47b09 cnd_wait (libgallium-26.1.8.so + 0x747b09)
                                                 #3  0x00007f42a509d22e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d22e)
                                                 #2  0x00007f42a509a7cc __futex_abstimed_wait_common (libc.so.6 + 0x9a7cc)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425425:

                                                 #8  0x00007f42a51258bc __clone3 (libc.so.6 + 0x1258bc)
                                                 #7  0x00007f42a509dd93 start_thread (libc.so.6 + 0x9dd93)
                                                 #6  0x00007f42a24e4366 _ZN7CorUnix10CPalThread11ThreadEntryEPv (libcoreclr.so + 0x4e4366)
                                                 #5  0x00007f42a24da543 _ZN7CorUnix26CPalSynchronizationManager12WorkerThreadEPv (libcoreclr.so + 0x4da543)
                                                 #4  0x00007f42a24daee5 _ZN7CorUnix26CPalSynchronizationManager24ReadBytesFromProcessPipeEiPhi (libcoreclr.so + 0x4daee5)
                                                 #3  0x00007f42a5117a0e __poll (libc.so.6 + 0x117a0e)
                                                 #2  0x00007f42a509a0c4 __syscall_cancel (libc.so.6 + 0x9a0c4)
                                                 #1  0x00007f42a509a04c __internal_syscall_cancel (libc.so.6 + 0x9a04c)
                                                 #0  0x00007f42a50a6962 __syscall_cancel_arch (libc.so.6 + 0xa6962)
                                                 Stack trace of thread 425411:

                                                 #59 0x000061bc3e949159 n/a (Pinta + 0x7159)
                                                 #58 0x00007f42a502b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                                 #57 0x00007f42a502b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                                 #56 0x000061bc3e952e6f n/a (Pinta + 0x10e6f)
                                                 #55 0x000061bc3e952b4b n/a (Pinta + 0x10b4b)
                                                 #54 0x00007f42a5ae7d67 hostfxr_main_startupinfo (libhostfxr.so + 0xad67)
                                                 #53 0x00007f42a5aebafa _ZN10fx_muxer_t7executeENSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiPPKcRK19host_startup_info_tPciPi (libhost>
                                                 #52 0x00007f42a5aeca52 _ZN10fx_muxer_t24handle_exec_host_commandERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERK19host_startup_info_>
                                                 #51 0x00007f42a5ab1246 corehost_main (libhostpolicy.so + 0x22246)
                                                 #50 0x00007f42a5ab0210 _Z7run_appiPPKc (libhostpolicy.so + 0x21210)
                                                 #49 0x00007f42a5aafed4 _Z19run_app_for_contextRK20hostpolicy_context_tiPPKc (libhostpolicy.so + 0x20ed4)
                                                 #48 0x00007f42a2068872 coreclr_execute_assembly (libcoreclr.so + 0x68872)
                                                 #47 0x00007f42a20aaedc _ZN8CorHost215ExecuteAssemblyEjPKDsiPS1_Pj (libcoreclr.so + 0xaaedc)
                                                 #46 0x00007f42a207cda2 _ZN8Assembly17ExecuteMainMethodEPP8PtrArrayi (libcoreclr.so + 0x7cda2)
                                                 #45 0x00007f42a207c935 _Z7RunMainP10MethodDescsPiPP8PtrArray (libcoreclr.so + 0x7c935)
                                                 #44 0x00007f42a219cd9f _ZN18MethodDescCallSite16CallTargetWorkerEPKmPmi (libcoreclr.so + 0x19cd9f)
                                                 #43 0x00007f42a23690a7 CallDescrWorkerInternal (libcoreclr.so + 0x3690a7)
                                                 #42 0x00007f4223d21d7a n/a (n/a + 0x0)
                                                 #41 0x00007f4223d31d1c n/a (n/a + 0x0)
                                                 #40 0x00007f4223d320c0 n/a (n/a + 0x0)
                                                 #39 0x00007f4223d32277 n/a (n/a + 0x0)
                                                 #38 0x00007f4223d322d7 n/a (n/a + 0x0)
                                                 #37 0x00007f4223d323ad n/a (n/a + 0x0)
                                                 #36 0x00007f4223d331a7 n/a (n/a + 0x0)
                                                 #35 0x00007f4223d8de66 n/a (n/a + 0x0)
                                                 #34 0x00007f4223d8df7d n/a (n/a + 0x0)
                                                 #33 0x00007f4223d8e244 n/a (n/a + 0x0)
                                                 #32 0x00007f4220d00751 g_application_run (libgio-2.0.so.0 + 0x100751)
                                                 #31 0x00007f4220d005a0 g_application_real_local_command_line (libgio-2.0.so.0 + 0x1005a0)
                                                 #30 0x00007f4220d00136 g_application_activate (libgio-2.0.so.0 + 0x100136)
                                                 #29 0x00007f42a015c8cf g_signal_emit (libgobject-2.0.so.0 + 0x358cf)
                                                 #28 0x00007f42a015c804 g_signal_emit_valist (libgobject-2.0.so.0 + 0x35804)
                                                 #27 0x00007f42a0156bcc signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2fbcc)
                                                 #26 0x00007f42a015514a signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2e14a)
                                                 #25 0x00007f42a013f1ac g_closure_invoke (libgobject-2.0.so.0 + 0x181ac)
                                                 #24 0x00007f4223d8e370 n/a (n/a + 0x0)
                                                 #23 0x00007f4223d8e4df n/a (n/a + 0x0)
                                                 #22 0x00007f4223d8ecba n/a (n/a + 0x0)
                                                 #21 0x00007f42255881b8 n/a (n/a + 0x0)
                                                 #20 0x00007f4225c1c44f n/a (n/a + 0x0)
                                                 #19 0x00007f4225c1c67d n/a (n/a + 0x0)
                                                 #18 0x00007f4225c2e236 n/a (n/a + 0x0)
                                                 #17 0x00007f42255a2e4f n/a (n/a + 0x0)
                                                 #16 0x00007f4225c2ee78 n/a (n/a + 0x0)
                                                 #15 0x00007f422559928f n/a (n/a + 0x0)
                                                 #14 0x00007f4225c2eec0 n/a (n/a + 0x0)
                                                 #13 0x00007f4225c19c3f n/a (n/a + 0x0)
                                                 #12 0x00007f4225c2ef07 n/a (n/a + 0x0)
                                                 #11 0x00007f4225582e0c n/a (n/a + 0x0)
                                                 #10 0x00007f4225582fc6 n/a (n/a + 0x0)
                                                 #9  0x00007f42255832fc n/a (n/a + 0x0)
                                                 #8  0x00007f42255a7c81 n/a (n/a + 0x0)
                                                 #7  0x00007f4225c2f086 n/a (n/a + 0x0)
                                                 #6  0x00007f4225c2f15f n/a (n/a + 0x0)
                                                 #5  0x00007f4225c2f1a2 n/a (n/a + 0x0)
                                                 #4  0x00007f4225c2f202 n/a (n/a + 0x0)
                                                 #3  0x00007f4223d87e59 n/a (n/a + 0x0)
                                                 #2  0x00007f4223d87f01 n/a (n/a + 0x0)
                                                 #1  0x00007f42a014b5b6 g_object_ref_sink (libgobject-2.0.so.0 + 0x245b6)
                                                 #0  0x00007f42a016676e g_type_check_instance_is_fundamentally_a (libgobject-2.0.so.0 + 0x3f76e)
                                                 Stack trace of thread 425408:
                                                 Module libgssapi_krb5.so without build-id.
                                                 Module libicui18n.so without build-id.
                                                 Module libicuuc.so without build-id.
                                                 Module libstdc++.so.6 without build-id.
                                                 Module libgcc_s.so.1 without build-id.
                                                 Module libkrb5.so.3 without build-id.
                                                 Module libk5crypto.so.3 without build-id.
                                                 Module libcom_err.so.3 without build-id.
                                                 Module libkrb5support.so.0 without build-id.
                                                 Module libkeyutils.so.1 without build-id.
                                                 Module libicudata.so.76 without build-id.
                                                 Module liblttng-ust.so.0 without build-id.
                                                 Module liblttng-ust-tracepoint.so.0 without build-id.
                                                 Module libnuma.so.1 without build-id.
                                                 Module liburcu-bp.so.8 without build-id.
                                                 Module liburcu-cds.so.8 without build-id.
                                                 Module libatomic.so.1 without build-id.
                                                 Module liburcu-common.so.8 without build-id.
                                                 Module libpcre2-8.so.0 without build-id.
                                                 Module libffi.so.8 without build-id.
                                                 Module libselinux.so.1 without build-id.
                                                 Module libpangocairo-1.0.so.0 without build-id.
                                                 Module libpango-1.0.so.0 without build-id.
                                                 Module libharfbuzz.so.0 without build-id.
                                                 Module libharfbuzz-subset.so.0 without build-id.
                                                 Module libfribidi.so.0 without build-id.
                                                 Module libfontconfig.so.1 without build-id.
                                                 Module libepoxy.so.0 without build-id.
                                                 Module libgstplay-1.0.so.0 without build-id.
                                                 Module libgraphene-1.0.so.0 without build-id.
                                                 Module libXi.so.6 without build-id.
                                                 Module libX11.so.6 without build-id.
                                                 Module libpangoft2-1.0.so.0 without build-id.
                                                 Module libtinysparql-3.0.so.0 without build-id.
                                                 Module libvulkan.so.1 without build-id.
                                                 Module libpng16.so.16 without build-id.
                                                 Module libtiff.so.6 without build-id.
                                                 Module libjpeg.so.62 without build-id.
                                                 Module libxkbcommon.so.0 without build-id.
                                                 Module libXext.so.6 without build-id.
                                                 Module libXcursor.so.1 without build-id.
                                                 Module libXdamage.so.1 without build-id.
                                                 Module libXfixes.so.3 without build-id.
                                                 Module libXrandr.so.2 without build-id.
                                                 Module libXinerama.so.1 without build-id.
                                                 Module libcups.so.2 without build-id.
                                                 Module libthai.so.0 without build-id.
                                                 Module libfreetype.so.6 without build-id.
                                                 Module libgraphite2.so.3 without build-id.
                                                 Module libXrender.so.1 without build-id.
                                                 Module libxcb.so.1 without build-id.
                                                 Module libxcb-render.so.0 without build-id.
                                                 Module libxcb-shm.so.0 without build-id.
                                                 Module libbz2.so.1 without build-id.
                                                 Module libbrotlidec.so.1 without build-id.
                                                 Module libexpat.so.1 without build-id.
                                                 Module liborc-0.4.so.0 without build-id.
                                                 Module libunwind.so.8 without build-id.
                                                 Module libEGL.so.1 without build-id.
                                                 Module libGLX.so.0 without build-id.
                                                 Module libX11-xcb.so.1 without build-id.
                                                 Module libdrm.so.2 without build-id.
                                                 Module libjson-glib-1.0.so.0 without build-id.
                                                 Module libxml2.so.16 without build-id.
                                                 Module libz.so.1 without build-id.
                                                 Module libdeflate.so.0 without build-id.
                                                 Module libLerc.so.4 without build-id.
                                                 Module liblzma.so.5 without build-id.
                                                 Module libzstd.so.1 without build-id.
                                                 Module libwebp.so.7 without build-id.
                                                 Module libsharpyuv.so.0 without build-id.
                                                 Module liblzo2.so.2 without build-id.
                                                 Module libavahi-common.so.3 without build-id.
                                                 Module libavahi-client.so.3 without build-id.
                                                 Module libgnutls.so.30 without build-id.
                                                 Module libdatrie.so.1 without build-id.
                                                 Module libXau.so.6 without build-id.
                                                 Module libXdmcp.so.6 without build-id.
                                                 Module libbrotlicommon.so.1 without build-id.
                                                 Module libGLdispatch.so.0 without build-id.
                                                 Module libssp.so.0 without build-id.
                                                 Module libp11-kit.so.0 without build-id.
                                                 Module libidn2.so.0 without build-id.
                                                 Module libunistring.so.5 without build-id.
                                                 Module libtasn1.so.6 without build-id.
                                                 Module libhogweed.so.6 without build-id.
                                                 Module libnettle.so.8 without build-id.
                                                 Module libgmp.so.10 without build-id.
                                                 Module libxcb-randr.so.0 without build-id.
                                                 Module libxcb-xfixes.so.0 without build-id.
                                                 Module libgbm.so.1 without build-id.
                                                 Module libxcb-dri3.so.0 without build-id.
                                                 Module libxcb-present.so.0 without build-id.
                                                 Module libsensors.so.5 without build-id.
                                                 Module libxcb-sync.so.1 without build-id.
                                                 Module libxshmfence.so.1 without build-id.
                                                 Module libdrm_amdgpu.so.1 without build-id.
                                                 Module libdrm_intel.so.1 without build-id.
                                                 Module libpciaccess.so.0 without build-id.
                                                 Module libappstream.so.5 without build-id.
                                                 Module libxmlb.so.2 without build-id.
                                                 Module libfyaml.so.0 without build-id.
                                                 Module libnghttp3.so.9 without build-id.
                                                 Module libngtcp2_crypto_ossl.so.0 without build-id.
                                                 Module libngtcp2.so.16 without build-id.
                                                 Module libnghttp2.so.14 without build-id.
                                                 Module libssh2.so.1 without build-id.
                                                 Module libpsl.so.5 without build-id.
                                                 Module libdconfsettings.so without build-id.
                                                 Module libGLESv2.so.2 without build-id.

Oct 30 14:42:19 thxpod systemd-coredump[425441]: [🡕] Process 425408 (Pinta) of user 1000 dumped core.
Oct 30 14:42:19 thxpod systemd[1]: systemd-coredump@6-16385-425440_425441-0.service: Deactivated successfully.
Oct 30 14:42:19 thxpod systemd[1]: systemd-coredump@6-16385-425440_425441-0.service: Consumed 763ms CPU time over 832ms wall clock time, 321.5M memory peak, 6.3M read from disk, 11M written >
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.51, NixOS, 26.05 (Yarara), 26.05.20260914.c3eea5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.2`
 - nixpkgs: `/nix/store/zcqwwq108lzb92fggx0jaymdbb0b1lrb-source`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/581132
