From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Evolution crashes when opening a PDF attachment on nixos-unstable
Date: Mon, 29 Sep 2025 12:22:51 +0000
Message-ID: <447162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447162
X-GitHub-Login: roosemberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

When opening a PDF attachment, the evolution window will freeze and after a few seconds crash.

(Unfortunately, I cannot provide the .eml.)

### Steps to reproduce

Update from nixpkgs d7600c775f877cd87b4f5a831c28aa94137377aa (2025-08-30) to nixpkgs e643668fd71b949c53f8626614b21ff71a07379d (2025-09-24)

### Expected behaviour

Not to crash

### Screenshots

https://github.com/user-attachments/assets/09a287a0-7bee-4db9-81f2-41d32b9aa809

When opening an email, clicking here specifically triggers the issue.

### Relevant log output

Coredump
```console
Sep 29 14:00:39 janus systemd-coredump[164407]: [🡕] Process 163830 (.evolution-wrap) of user 1000 dumped core.
  [modules removed for brevity]
  Stack trace of thread 163830:
  #0  0x00007fedf94f1d20 g_str_hash (libglib-2.0.so.0 + 0x50d20)
  #1  0x00007fedf94f03d9 g_hash_table_lookup (libglib-2.0.so.0 + 0x4f3d9)
  #2  0x00007fedf1814d00 e_web_view_element_clicked_cb (libevolution-util.so + 0x214d00)
  #3  0x00007fedf988c48a g_closure_invoke (libgobject-2.0.so.0 + 0x1848a)
  #4  0x00007fedf98a14fb signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2d4fb)
  #5  0x00007fedf98a303a signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2f03a)
  #6  0x00007fedf98a8e6d g_signal_emit_valist (libgobject-2.0.so.0 + 0x34e6d)
  #7  0x00007fedf98a8f3f g_signal_emit (libgobject-2.0.so.0 + 0x34f3f)
  #8  0x00007fedf48a09c3 _ZN22ScriptMessageClientGtk14didPostMessageERN6WebKit12WebPageProxyEONS0_13FrameInfoDataERN3API12ContentWorldEONS0_26JavaScriptEvaluationResultE (libwebkit2gtk-4.1.so.0 + 0xea09c3)
  #9  0x00007fedf4948f34 _ZN6WebKit29WebUserContentControllerProxy14didPostMessageEN3WTF23ObjectIdentifierGenericINS_26WebPageProxyIdentifierTypeENS1_38ObjectIdentifierMainThreadAccessTraitsImEEmEEONS_13FrameInfoDataENS2_INS_34ScriptMessageHandlerIdentifierTypeES5_mEEONS_26JavaScriptEvaluationResultEONS1_17CompletionHandlerIFvONSt12experimental15fundamentals_v38expectedISB_NS1_6StringEEEEEE (libwebkit2gtk-4.1.so.0 + 0xf48f34)
  #10 0x00007fedf42722d4 _ZN3IPC18handleMessageAsyncIN8Messages29WebUserContentControllerProxy14DidPostMessageENS_10ConnectionEN6WebKit29WebUserContentControllerProxyES6_FvN3WTF23ObjectIdentifierGenericINS5_26WebPageProxyIdentifierTypeENS7_38ObjectIdentifierMainThreadAccessTraitsImEEmEEONS5_13FrameInfoDataENS8_INS5_34ScriptMessageHandlerIdentifierTypeESB_mEEONS5_26JavaScriptEvaluationResultEONS7_17CompletionHandlerIFvONSt12experimental15fundamentals_v38expectedISH_NS7_6StringEEEEEEEEEvRT0_RNS_7DecoderEPT1_MT2_T3_ (libwebkit2gtk-4.1.so.0 + 0x8722d4)
  #11 0x00007fedf42720bf _ZN6WebKit29WebUserContentControllerProxy17didReceiveMessageERN3IPC10ConnectionERNS1_7DecoderE (libwebkit2gtk-4.1.so.0 + 0x8720bf)
  #12 0x00007fedf46e77c8 _ZN3IPC18MessageReceiverMap15dispatchMessageERNS_10ConnectionERNS_7DecoderE (libwebkit2gtk-4.1.so.0 + 0xce77c8)
  #13 0x00007fedf482515c _ZN6WebKit15WebProcessProxy15dispatchMessageERN3IPC10ConnectionERNS1_7DecoderE (libwebkit2gtk-4.1.so.0 + 0xe2515c)
  #14 0x00007fedf425b2f4 _ZN6WebKit15WebProcessProxy17didReceiveMessageERN3IPC10ConnectionERNS1_7DecoderE (libwebkit2gtk-4.1.so.0 + 0x85b2f4)
  #15 0x00007fedf46dfd64 _ZN3IPC10Connection15dispatchMessageERNS_7DecoderE (libwebkit2gtk-4.1.so.0 + 0xcdfd64)
  #16 0x00007fedf46dffdf _ZN3IPC10Connection15dispatchMessageEN3WTF9UniqueRefINS_7DecoderEEE (libwebkit2gtk-4.1.so.0 + 0xcdffdf)
  #17 0x00007fedf46e04a0 _ZN3IPC10Connection24dispatchIncomingMessagesEv (libwebkit2gtk-4.1.so.0 + 0xce04a0)
  #18 0x00007fedf33b0879 _ZN3WTF7RunLoop11performWorkEv (libjavascriptcoregtk-4.1.so.0 + 0x19b0879)
  #19 0x00007fedf3479499 _ZZN3WTF7RunLoopC1EvEN3$_08__invokeEPv (libjavascriptcoregtk-4.1.so.0 + 0x1a79499)
  #20 0x00007fedf347860d _ZN3WTF7RunLoop3$_08__invokeEP8_GSourcePFiPvES4_ (libjavascriptcoregtk-4.1.so.0 + 0x1a7860d)
  #21 0x00007fedf9503f2d g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62f2d)
  #22 0x00007fedf9506278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65278)
  #23 0x00007fedf9506b0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
  #24 0x00007fedf96fccd5 g_application_run (libgio-2.0.so.0 + 0xfccd5)
  #25 0x00000000004048c5 main (/nix/store/pgqf3lch0y4l4jvx28p21c0p1d2085ay-evolution-3.56.2/bin/.evolution-wrapped + 0x48c5)
  #26 0x00007fedf122a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
  #27 0x00007fedf122a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
  #28 0x00000000004049f5 _start (/nix/store/pgqf3lch0y4l4jvx28p21c0p1d2085ay-evolution-3.56.2/bin/.evolution-wrapped + 0x49f5)

  Stack trace of thread 164219:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedf9539579 g_cond_wait (libglib-2.0.so.0 + 0x98579)
  #2  0x00007fedf94cab7b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b7b)
  #3  0x00007fedf94cb058 g_async_queue_pop (libglib-2.0.so.0 + 0x2a058)
  #4  0x00007fedf141f515 fc_thread_func (libpangoft2-1.0.so.0 + 0xe515)
  #5  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164237:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164196:
  #0  0x00007fedf1314a10 ppoll (libc.so.6 + 0x114a10)
  #1  0x00007fedf9506368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
  #2  0x00007fedf9506b0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
  #3  0x00007feddcf8d36d dconf_gdbus_worker_thread (libdconfsettings.so + 0xd36d)
  #4  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164236:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164195:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedf9539579 g_cond_wait (libglib-2.0.so.0 + 0x98579)
  #2  0x00007fedf94cab7b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b7b)
  #3  0x00007fedf9539fdf g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x98fdf)
  #4  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164193:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf129a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
  #2  0x00007fedf34cfbc6 scavenger_thread_main (libjavascriptcoregtk-4.1.so.0 + 0x1acfbc6)
  #3  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #4  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164232:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedf9539a60 g_cond_wait_until (libglib-2.0.so.0 + 0x98a60)
  #2  0x00007fedf94cab3b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b3b)
  #3  0x00007fedf94cb1f2 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a1f2)
  #4  0x00007fedf953a38f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9938f)
  #5  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164194:
  #0  0x00007fedf1314a10 ppoll (libc.so.6 + 0x114a10)
  #1  0x00007fedf9506368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
  #2  0x00007fedf9506b0f g_main_context_iteration (libglib-2.0.so.0 + 0x65b0f)
  #3  0x00007fedf9506b61 glib_worker_main (libglib-2.0.so.0 + 0x65b61)
  #4  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164235:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164198:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedf9539a60 g_cond_wait_until (libglib-2.0.so.0 + 0x98a60)
  #2  0x00007fedf94cab3b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b3b)
  #3  0x00007fedf94cb1f2 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a1f2)
  #4  0x00007fedf953a38f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9938f)
  #5  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164197:
  #0  0x00007fedf1314a10 ppoll (libc.so.6 + 0x114a10)
  #1  0x00007fedf9506368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
  #2  0x00007fedf9506d67 g_main_loop_run (libglib-2.0.so.0 + 0x65d67)
  #3  0x00007fedf973f6ce gdbus_shared_thread_func (libgio-2.0.so.0 + 0x13f6ce)
  #4  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164200:
  #0  0x00007fedf1314a10 ppoll (libc.so.6 + 0x114a10)
  #1  0x00007fedf9506368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
  #2  0x00007fedf9506d67 g_main_loop_run (libglib-2.0.so.0 + 0x65d67)
  #3  0x00007fedfaa841a2 source_registry_object_manager_thread (libedataserver-1.2.so.27 + 0x7c1a2)
  #4  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164238:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164264:
  #0  0x00007fedf1314a10 ppoll (libc.so.6 + 0x114a10)
  #1  0x00007fedf9506368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
  #2  0x00007fedf9506d67 g_main_loop_run (libglib-2.0.so.0 + 0x65d67)
  #3  0x00007fedf9c98e54 cal_client_dbus_thread (libecal-2.0.so.3 + 0x21e54)
  #4  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164209:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedf9539a60 g_cond_wait_until (libglib-2.0.so.0 + 0x98a60)
  #2  0x00007fedf94cab3b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b3b)
  #3  0x00007fedf953a55a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9955a)
  #4  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164278:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164283:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164247:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164282:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164246:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164290:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164291:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164289:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164284:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164276:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164279:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164251:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf129a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
  #2  0x00007fedf347db26 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.1.so.0 + 0x1a7db26)
  #3  0x00007fedf33aac12 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.1.so.0 + 0x19aac12)
  #4  0x00007fedf2609170 _ZN3WTF9Condition18waitUntilUncheckedINS_4LockEEEbRT_RKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.1.so.0 + 0xc09170)
  #5  0x00007fedf3408ea7 _ZN3WTF5sleepENS_7SecondsE (libjavascriptcoregtk-4.1.so.0 + 0x1a08ea7)
  #6  0x00007fedf4990390 _ZN3WTF6Detail15CallableWrapperIZN6WebKit21MemoryPressureMonitor5startEvE3$_0vJEE4callEv (libwebkit2gtk-4.1.so.0 + 0xf90390)
  #7  0x00007fedf340cd0d _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1a0cd0d)
  #8  0x00007fedf347d289 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1a7d289)
  #9  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #10 0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164303:
  #0  0x00007fedf1314a10 ppoll (libc.so.6 + 0x114a10)
  #1  0x00007fedf9506368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
  #2  0x00007fedf9506d67 g_main_loop_run (libglib-2.0.so.0 + 0x65d67)
  #3  0x00007fedf3478b94 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.1.so.0 + 0x1a78b94)
  #4  0x00007fedf340cd0d _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1a0cd0d)
  #5  0x00007fedf347d289 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1a7d289)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164252:
  #0  0x00007fedf1314a10 ppoll (libc.so.6 + 0x114a10)
  #1  0x00007fedf9506368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
  #2  0x00007fedf9506d67 g_main_loop_run (libglib-2.0.so.0 + 0x65d67)
  #3  0x00007fedf3478b94 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.1.so.0 + 0x1a78b94)
  #4  0x00007fedf340cd0d _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1a0cd0d)
  #5  0x00007fedf347d289 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1a7d289)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164302:
  #0  0x00007fedf1314a10 ppoll (libc.so.6 + 0x114a10)
  #1  0x00007fedf9506368 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65368)
  #2  0x00007fedf9506d67 g_main_loop_run (libglib-2.0.so.0 + 0x65d67)
  #3  0x00007fedf3478b94 _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.1.so.0 + 0x1a78b94)
  #4  0x00007fedf340cd0d _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1a0cd0d)
  #5  0x00007fedf347d289 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1a7d289)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164310:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedf9539a60 g_cond_wait_until (libglib-2.0.so.0 + 0x98a60)
  #2  0x00007fedf94cab3b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b3b)
  #3  0x00007fedf94cb1f2 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a1f2)
  #4  0x00007fedf953a38f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9938f)
  #5  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164287:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164288:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164280:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164389:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedf9539a60 g_cond_wait_until (libglib-2.0.so.0 + 0x98a60)
  #2  0x00007fedf94cab3b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b3b)
  #3  0x00007fedf94cb1f2 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a1f2)
  #4  0x00007fedf953a38f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9938f)
  #5  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164281:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164241:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164286:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164345:
  #0  0x00007fedf131443d __poll (libc.so.6 + 0x11443d)
  #1  0x00007fede9e3b5d2 poll_func (libpulse.so.0 + 0x385d2)
  #2  0x00007fede9e2c0a4 pa_mainloop_poll (libpulse.so.0 + 0x290a4)
  #3  0x00007fede9e2c793 pa_mainloop_iterate (libpulse.so.0 + 0x29793)
  #4  0x00007fede9e2c870 pa_mainloop_run (libpulse.so.0 + 0x29870)
  #5  0x00007fede9e3b6bb thread (libpulse.so.0 + 0x386bb)
  #6  0x00007fede8f36b87 internal_thread_func (libpulsecommon-17.0.so + 0x61b87)
  #7  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #8  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164339:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fedf347dadb _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.1.so.0 + 0x1a7dadb)
  #3  0x00007fedf33aac12 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.1.so.0 + 0x19aac12)
  #4  0x00007fedf496e1e8 _ZN3WTF6Detail15CallableWrapperIZN6WebKit28DisplayVBlankMonitorThreaded19startThreadIfNeededEvE3$_0vJEE4callEv (libwebkit2gtk-4.1.so.0 + 0xf6e1e8)
  #5  0x00007fedf340cd0d _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1a0cd0d)
  #6  0x00007fedf347d289 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1a7d289)
  #7  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #8  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164382:
  #0  0x00007fedf131443d __poll (libc.so.6 + 0x11443d)
  #1  0x00007fedf96b7e0e g_socket_condition_timed_wait (libgio-2.0.so.0 + 0xb7e0e)
  #2  0x00007fedf96b8fba g_socket_receive_with_timeout (libgio-2.0.so.0 + 0xb8fba)
  #3  0x00007fedf9690bbd g_input_stream_read (libgio-2.0.so.0 + 0x90bbd)
  #4  0x00007fedd4c4c2c5 g_tls_connection_gnutls_pull_func (libgiognutls.so + 0xd2c5)
  #5  0x00007fedb444ca85 _gnutls_io_read_buffered (libgnutls.so.30 + 0x4ca85)
  #6  0x00007fedb4441419 _gnutls_recv_in_buffers (libgnutls.so.30 + 0x41419)
  #7  0x00007fedb4443e8d _gnutls_recv_int (libgnutls.so.30 + 0x43e8d)
  #8  0x00007fedd4c4d360 g_tls_connection_gnutls_read (libgiognutls.so + 0xe360)
  #9  0x00007fedd4c55850 g_tls_connection_base_read (libgiognutls.so + 0x16850)
  #10 0x00007fedd4c569c9 g_tls_input_stream_read (libgiognutls.so + 0x179c9)
  #11 0x00007fedf9690bbd g_input_stream_read (libgio-2.0.so.0 + 0x90bbd)
  #12 0x00007fedf9661b3b fill_input_buffer (libgio-2.0.so.0 + 0x61b3b)
  #13 0x00007fedf966205c read_internal (libgio-2.0.so.0 + 0x6205c)
  #14 0x00007fedf9690bbd g_input_stream_read (libgio-2.0.so.0 + 0x90bbd)
  #15 0x00007feddc4cdbf0 imapx_input_stream_fill (libcamelimapx.so + 0x28bf0)
  #16 0x00007feddc4ce0f7 camel_imapx_input_stream_token (libcamelimapx.so + 0x290f7)
  #17 0x00007feddc4df956 camel_imapx_server_process_command_sync (libcamelimapx.so + 0x3a956)
  #18 0x00007feddc4eb4fb imapx_server_idle_thread (libcamelimapx.so + 0x464fb)
  #19 0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #20 0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #21 0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164367:
  #0  0x00007fedf131443d __poll (libc.so.6 + 0x11443d)
  #1  0x00007fedf96b7e0e g_socket_condition_timed_wait (libgio-2.0.so.0 + 0xb7e0e)
  #2  0x00007fedf96b8fba g_socket_receive_with_timeout (libgio-2.0.so.0 + 0xb8fba)
  #3  0x00007fedf9690bbd g_input_stream_read (libgio-2.0.so.0 + 0x90bbd)
  #4  0x00007fedd4c4c2c5 g_tls_connection_gnutls_pull_func (libgiognutls.so + 0xd2c5)
  #5  0x00007fedb444ca85 _gnutls_io_read_buffered (libgnutls.so.30 + 0x4ca85)
  #6  0x00007fedb4441419 _gnutls_recv_in_buffers (libgnutls.so.30 + 0x41419)
  #7  0x00007fedb4443e8d _gnutls_recv_int (libgnutls.so.30 + 0x43e8d)
  #8  0x00007fedd4c4d360 g_tls_connection_gnutls_read (libgiognutls.so + 0xe360)
  #9  0x00007fedd4c55850 g_tls_connection_base_read (libgiognutls.so + 0x16850)
  #10 0x00007fedd4c569c9 g_tls_input_stream_read (libgiognutls.so + 0x179c9)
  #11 0x00007fedf9690bbd g_input_stream_read (libgio-2.0.so.0 + 0x90bbd)
  #12 0x00007fedf9661b3b fill_input_buffer (libgio-2.0.so.0 + 0x61b3b)
  #13 0x00007fedf966205c read_internal (libgio-2.0.so.0 + 0x6205c)
  #14 0x00007fedf9690bbd g_input_stream_read (libgio-2.0.so.0 + 0x90bbd)
  #15 0x00007feddc4cdbf0 imapx_input_stream_fill (libcamelimapx.so + 0x28bf0)
  #16 0x00007feddc4ce0f7 camel_imapx_input_stream_token (libcamelimapx.so + 0x290f7)
  #17 0x00007feddc4df956 camel_imapx_server_process_command_sync (libcamelimapx.so + 0x3a956)
  #18 0x00007feddc4eb4fb imapx_server_idle_thread (libcamelimapx.so + 0x464fb)
  #19 0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #20 0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #21 0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164277:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164390:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedf9539a60 g_cond_wait_until (libglib-2.0.so.0 + 0x98a60)
  #2  0x00007fedf94cab3b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b3b)
  #3  0x00007fedf94cb1f2 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a1f2)
  #4  0x00007fedf953a38f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9938f)
  #5  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164239:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164245:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164240:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fed37241c09 cnd_wait (libgallium-25.2.3.so + 0x641c09)
  #3  0x00007fed37209d4b util_queue_thread_func (libgallium-25.2.3.so + 0x609d4b)
  #4  0x00007fed37241b38 impl_thrd_routine (libgallium-25.2.3.so + 0x641b38)
  #5  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #6  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164285:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedd49c0c15 _ZN3std3sys4sync7condvar5futex7Condvar4wait17h25892743730d19a1E (librsvg-2.so.2 + 0x3c0c15)
  #2  0x00007fedd46c0ce9 _ZN10rayon_core5sleep5Sleep5sleep17hc8cdc3e297f00168E (librsvg-2.so.2 + 0xc0ce9)
  #3  0x00007fedd46c05e4 _ZN10rayon_core8registry12WorkerThread15wait_until_cold17hd75f5fb101728718E (librsvg-2.so.2 + 0xc05e4)
  #4  0x00007fedd489be2b _ZN10rayon_core8registry13ThreadBuilder3run17h226fd96f8f19e402E (librsvg-2.so.2 + 0x29be2b)
  #5  0x00007fedd489e899 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17hebf087e7fa03722eE (librsvg-2.so.2 + 0x29e899)
  #6  0x00007fedd489f6ed _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h3ff461f89e6b0e0cE (librsvg-2.so.2 + 0x29f6ed)
  #7  0x00007fedd49dcca7 _ZN3std3sys3pal4unix6thread6Thread3new12thread_start17h7afb2fc4e6f2f483E (librsvg-2.so.2 + 0x3dcca7)
  #8  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #9  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164344:
  #0  0x00007fedf1297389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
  #1  0x00007fedf1299e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
  #2  0x00007fedf347dadb _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.1.so.0 + 0x1a7dadb)
  #3  0x00007fedf33aac12 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.1.so.0 + 0x19aac12)
  #4  0x00007fedf496e1e8 _ZN3WTF6Detail15CallableWrapperIZN6WebKit28DisplayVBlankMonitorThreaded19startThreadIfNeededEvE3$_0vJEE4callEv (libwebkit2gtk-4.1.so.0 + 0xf6e1e8)
  #5  0x00007fedf340cd0d _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1a0cd0d)
  #6  0x00007fedf347d289 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1a7d289)
  #7  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #8  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164374:
  #0  0x00007fedf131443d __poll (libc.so.6 + 0x11443d)
  #1  0x00007fedf96b7e0e g_socket_condition_timed_wait (libgio-2.0.so.0 + 0xb7e0e)
  #2  0x00007fedf96b8fba g_socket_receive_with_timeout (libgio-2.0.so.0 + 0xb8fba)
  #3  0x00007fedf9690bbd g_input_stream_read (libgio-2.0.so.0 + 0x90bbd)
  #4  0x00007fedd4c4c2c5 g_tls_connection_gnutls_pull_func (libgiognutls.so + 0xd2c5)
  #5  0x00007fedb444ca85 _gnutls_io_read_buffered (libgnutls.so.30 + 0x4ca85)
  #6  0x00007fedb4441419 _gnutls_recv_in_buffers (libgnutls.so.30 + 0x41419)
  #7  0x00007fedb4443e8d _gnutls_recv_int (libgnutls.so.30 + 0x43e8d)
  #8  0x00007fedd4c4d360 g_tls_connection_gnutls_read (libgiognutls.so + 0xe360)
  #9  0x00007fedd4c55850 g_tls_connection_base_read (libgiognutls.so + 0x16850)
  #10 0x00007fedd4c569c9 g_tls_input_stream_read (libgiognutls.so + 0x179c9)
  #11 0x00007fedf9690bbd g_input_stream_read (libgio-2.0.so.0 + 0x90bbd)
  #12 0x00007fedf9661b3b fill_input_buffer (libgio-2.0.so.0 + 0x61b3b)
  #13 0x00007fedf966205c read_internal (libgio-2.0.so.0 + 0x6205c)
  #14 0x00007fedf9690bbd g_input_stream_read (libgio-2.0.so.0 + 0x90bbd)
  #15 0x00007feddc4cdbf0 imapx_input_stream_fill (libcamelimapx.so + 0x28bf0)
  #16 0x00007feddc4ce0f7 camel_imapx_input_stream_token (libcamelimapx.so + 0x290f7)
  #17 0x00007feddc4df956 camel_imapx_server_process_command_sync (libcamelimapx.so + 0x3a956)
  #18 0x00007feddc4eb4fb imapx_server_idle_thread (libcamelimapx.so + 0x464fb)
  #19 0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #20 0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #21 0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)

  Stack trace of thread 164381:
  #0  0x00007fedf13208bd syscall (libc.so.6 + 0x1208bd)
  #1  0x00007fedf9539a60 g_cond_wait_until (libglib-2.0.so.0 + 0x98a60)
  #2  0x00007fedf94cab3b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29b3b)
  #3  0x00007fedf94cb1f2 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a1f2)
  #4  0x00007fedf953a38f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9938f)
  #5  0x00007fedf9539ced g_thread_proxy (libglib-2.0.so.0 + 0x98ced)
  #6  0x00007fedf129a97a start_thread (libc.so.6 + 0x9a97a)
  #7  0x00007fedf1322d2c __clone3 (libc.so.6 + 0x122d2c)
  ELF object binary architecture: AMD x86-64
Sep 29 14:00:41 janus systemd[1]: systemd-coredump@28-164406-0.service: Deactivated successfully.
Sep 29 14:00:41 janus systemd[1]: systemd-coredump@28-164406-0.service: Consumed 10.874s CPU time, 5.7G memory peak, 166.3M written to disk.
```
### Additional context

- The issue is still present on e32a9b67fecd596df13cbd1c1e5ac1f601989d91 (github:NixOS/nixpkgs).
- I'm running COSMIC.
- The issue is not present on b134951a4c9f3c995fd7be05f3243f8ecd65d798. (github:NixOS/nixpkgs/nixos-24.05).

Here's my system derivation ([flake](https://gitlab.com/roosemberth/dotfiles/-/blob/5f0aad5d14a32b881563beb19b4c03a320fde498/flake.nix#L64)), evolution broke after the update in [this commit](https://gitlab.com/roosemberth/dotfiles/-/commit/5f0aad5d14a32b881563beb19b4c03a320fde498).

### System metadata
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.8, NixOS, 25.11 (Xantusia), 25.11.20250924.e643668`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - nixpkgs: `/nix/store/ns30sqxb36k8jrds8z18rv96bpnwc60d-source`
```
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
GitHub: https://github.com/NixOS/nixpkgs/issues/447162
