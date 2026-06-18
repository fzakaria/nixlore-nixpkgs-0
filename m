From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: regreet: crashes on launch when using a background image
Date: Thu, 18 Jun 2026 00:27:04 +0000
Message-ID: <532825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/532825
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

It seems to hard crash on launch, only when a background image is specified

Possibly caused by #528056

  Output of `journalctl`
```
Jun 18 09:32:28 skellybones systemd-coredump[3017]: [🡕] Process 2920 (.regreet-wrappe) of user 997 dumped core.

                                                    Module /nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped without build-id.
                                                    Module libdrm_amdgpu.so.1 without build-id.
                                                    Module libdisplay-info.so.3 without build-id.
                                                    Module libxcb-keysyms.so.1 without build-id.
                                                    Module libxshmfence.so.1 without build-id.
                                                    Module libxcb-randr.so.0 without build-id.
                                                    Module libxcb-sync.so.1 without build-id.
                                                    Module libxcb-xfixes.so.0 without build-id.
                                                    Module libxcb-present.so.0 without build-id.
                                                    Module libxcb-dri3.so.0 without build-id.
                                                    Module libgmp.so.10 without build-id.
                                                    Module libnettle.so.8 without build-id.
                                                    Module libhogweed.so.6 without build-id.
                                                    Module libtasn1.so.6 without build-id.
                                                    Module libunistring.so.5 without build-id.
                                                    Module libidn2.so.0 without build-id.
                                                    Module libp11-kit.so.0 without build-id.
                                                    Module libssp.so.0 without build-id.
                                                    Module libstdc++.so.6 without build-id.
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
                                                    Module libgraphite2.so.3 without build-id.
                                                    Module libpcre2-8.so.0 without build-id.
                                                    Module libffi.so.8 without build-id.
                                                    Module libselinux.so.1 without build-id.
                                                    Module libxcb-shm.so.0 without build-id.
                                                    Module libxcb-render.so.0 without build-id.
                                                    Module libxcb.so.1 without build-id.
                                                    Module libXrender.so.1 without build-id.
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
                                                    Module libpangocairo-1.0.so.0 without build-id.
                                                    Module libgcc_s.so.1 without build-id.
                                                    Module libpango-1.0.so.0 without build-id.
                                                    Stack trace of thread 3015:
                                                    #0  0x00007e71d949fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                                                    #1  0x00007e71d944265e raise (libc.so.6 + 0x4265e)
                                                    #2  0x00007e71d9429350 abort (libc.so.6 + 0x29350)
                                                    #3  0x00007e71d98c20ee _g_log_abort.cold (libglib-2.0.so.0 + 0x240ee)
                                                    #4  0x00007e71d990dd7a g_log_default_handler (libglib-2.0.so.0 + 0x6fd7a)
                                                    #5  0x00007e71d990e026 g_logv (libglib-2.0.so.0 + 0x70026)
                                                    #6  0x00007e71d990e3bf g_log (libglib-2.0.so.0 + 0x703bf)
                                                    #7  0x00007e71d90ece15 gst_play_main (libgstplay-1.0.so.0 + 0x12e15)
                                                    #8  0x00007e71d9938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                    #9  0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #10 0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)

                                                    Stack trace of thread 2920:
                                                    #0  0x00007e71d952320d syscall (libc.so.6 + 0x12320d)
                                                    #1  0x00007e71d9938457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                                                    #2  0x00007e71d90e5ab3 gst_play_constructed (libgstplay-1.0.so.0 + 0xbab3)
                                                    #3  0x00007e71d9c5310a g_object_new_internal.part.0 (libgobject-2.0.so.0 + 0x2010a)
                                                    #4  0x00007e71d9c552bb g_object_new_valist (libgobject-2.0.so.0 + 0x222bb)
                                                    #5  0x00007e71d9c5566b g_object_new (libgobject-2.0.so.0 + 0x2266b)
                                                    #6  0x00007e71d90e69d7 gst_play_new (libgstplay-1.0.so.0 + 0xc9d7)
                                                    #7  0x00007e71da321a41 gtk_gst_media_file_open (libgtk-4.so.1 + 0x521a41)
                                                    #8  0x00007e71da01661a gtk_media_file_set_file (libgtk-4.so.1 + 0x21661a)
                                                    #9  0x00007e71d9c50568 object_set_property (libgobject-2.0.so.0 + 0x1d568)
                                                    #10 0x00007e71d9c52ff3 g_object_new_internal.part.0 (libgobject-2.0.so.0 + 0x1fff3)
                                                    #11 0x00007e71d9c552bb g_object_new_valist (libgobject-2.0.so.0 + 0x222bb)
                                                    #12 0x00007e71d9c5566b g_object_new (libgobject-2.0.so.0 + 0x2266b)
                                                    #13 0x00007e71da0162fe gtk_media_file_new_for_filename (libgtk-4.so.1 + 0x2162fe)
                                                    #14 0x00005f6b06b2d04f _ZN5relm49component5async7builder30AsyncComponentBuilder$LT$C$GT$25launch_with_input_channel28_$u7b$$u7b$closure$u7d$$u7d$17hc6d8af56b2a31e01E (/nix/store/yqyk>
                                                    #15 0x00005f6b06b27cee _ZN4glib20main_context_futures55_$LT$impl$u20$glib..auto..main_context..MainContext$GT$25spawn_local_with_priority28_$u7b$$u7b$closure$u7d$$u7d$17hcf0334c62178>
                                                    #16 0x00005f6b06de2f33 _ZN4glib12main_context55_$LT$impl$u20$glib..auto..main_context..MainContext$GT$19with_thread_default17hdb3faaa1fecffd25E (/nix/store/yqykl0vzs94aasn21nxsw0b1in>
                                                    #17 0x00005f6b06de3c48 _ZN4glib20main_context_futures10TaskSource8dispatch17h66aad92792b69ed1E.llvm.5764604532778100987 (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin>
                                                    #18 0x00007e71d9900c4b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c4b)
                                                    #19 0x00007e71d9904218 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66218)
                                                    #20 0x00007e71d9904adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                                                    #21 0x00007e71d9b00cd5 g_application_run (libgio-2.0.so.0 + 0x100cd5)
                                                    #22 0x00005f6b06bb4243 _ZN3gio11application20ApplicationExtManual13run_with_args17hb593b898cce71765E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped +>
                                                    #23 0x00005f6b06bf69b6 _ZN5relm43app16RelmApp$LT$M$GT$9run_async17ha720c6c8062438beE (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x14a9b6)
                                                    #24 0x00005f6b06bda91b _ZN7regreet4main17h01ad2c14f041e871E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x12e91b)
                                                    #25 0x00005f6b06b8c7e6 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h4f94571ef23a18a7E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0xe07>
                                                    #26 0x00005f6b06b8c3ec _ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17hc6d9bdac4258f937E.llvm.1359985933196698269 (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bi>
                                                    #27 0x00005f6b06e2d474 _RNvNtCsjk69aaednnH_3std2rt19lang_start_internal (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x381474)
                                                    #28 0x00005f6b06bdba7d main (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x12fa7d)
                                                    #29 0x00007e71d942b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                                                    #30 0x00007e71d942b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                                                                                        #30 0x00007e71d942b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                                                    #31 0x00005f6b06afcd05 _start (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x50d05)

                                                    Stack trace of thread 2988:
                                                    #0  0x00007e71d94a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                    #1  0x00007e71d949a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                    #2  0x00007e71d949a084 __syscall_cancel (libc.so.6 + 0x9a084)
                                                    #3  0x00007e71d9525935 epoll_wait (libc.so.6 + 0x125935)
                                                    #4  0x00005f6b06e0f6e0 _ZN3mio4poll4Poll4poll17h5b47380d6a817d47E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x3636e0)
                                                    #5  0x00005f6b06e0b5e2 _ZN5tokio7runtime2io6driver6Driver4turn17h7b5bbab2e8d544e9E.llvm.11713750697859226661 (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-w>
                                                    #6  0x00005f6b06df0882 _ZN5tokio7runtime4time6Driver13park_internal17hee3eb403c43dc03fE.llvm.11439230182689045404 (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regr>
                                                    #7  0x00005f6b06df9b9e _ZN5tokio7runtime9scheduler12multi_thread6worker7Context13park_internal17h4e771a21f8973dfbE (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.reg>
                                                    #8  0x00005f6b06dfae63 _ZN5tokio7runtime9scheduler12multi_thread6worker7Context3run17hd858b537b6956e65E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrappe>
                                                    #9  0x00005f6b06e0266b _ZN5tokio7runtime7context6scoped15Scoped$LT$T$GT$3set17h7a01bd7b6ec84360E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x3>
                                                    #10 0x00005f6b06dec5e1 _ZN5tokio7runtime7context7runtime13enter_runtime17ha6fa96b7895844a3E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x3405e1)
                                                    #11 0x00005f6b06df802c _ZN5tokio7runtime9scheduler12multi_thread6worker3run17h667354c7bd0cf5faE (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x34>
                                                    #12 0x00005f6b06e03344 _ZN102_$LT$tokio..runtime..blocking..task..BlockingTask$LT$T$GT$$u20$as$u20$core..future..future..Future$GT$4poll17h576db4b48b9553e3E (/nix/store/yqykl0vzs94aa>
                                                    #13 0x00005f6b06dfcc51 _ZN5tokio7runtime4task4core17Core$LT$T$C$S$GT$4poll17h7cfb233421fe5839E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x350>
                                                    #14 0x00005f6b06de9610 _ZN5tokio7runtime4task7harness20Harness$LT$T$C$S$GT$4poll17hd88d18fe15853899E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped +>
                                                    #15 0x00005f6b06e06799 _ZN5tokio7runtime8blocking4pool5Inner3run17h553a904c399218b2E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x35a799)
                                                    #16 0x00005f6b06df5321 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0cab24f3722d5e44E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x349>
                                                    #17 0x00005f6b06df3842 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h86d09e6801d6d2fdE (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regr>
                                                    #18 0x00005f6b06e35c24 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrappe>
                                                    #19 0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #20 0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)

                                                    Stack trace of thread 2922:
                                                    #0  0x00007e71d952320d syscall (libc.so.6 + 0x12320d)
                                                    #1  0x00007e71d9938457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                                                    #2  0x00007e71d98c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                                                    #3  0x00007e71d9938ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                                                    #4  0x00007e71d9938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                    #5  0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #6  0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)

                                                    Stack trace of thread 2992:
                                                    #0  0x00007e71d952320d syscall (libc.so.6 + 0x12320d)
                                                    #1  0x00007e71d993897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                    #2  0x00007e71d98c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                    #3  0x00007e71d9939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                    #4  0x00007e71d9938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                    #5  0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #6  0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)

                                                    Stack trace of thread 3008:
                                                    #0  0x00007e71d952320d syscall (libc.so.6 + 0x12320d)
                                                    #1  0x00007e71d993897b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                                                    #2  0x00007e71d98c806d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                                                    #3  0x00007e71d9939452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                                                    #4  0x00007e71d9938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                    #5  0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #6  0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)

                                                    Stack trace of thread 2924:
                                                    #0  0x00007e71d94a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                    #1  0x00007e71d949a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                    #2  0x00007e71d949a084 __syscall_cancel (libc.so.6 + 0x9a084)
                                                    #3  0x00007e71d9517d36 ppoll (libc.so.6 + 0x117d36)
                                                    #4  0x00007e71d9904308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                                                    #5  0x00007e71d9904d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                                                    #6  0x00007e71d9b43a2e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x143a2e)
                                                    #7  0x00007e71d9938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                    #8  0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #9  0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)

                                                    Stack trace of thread 2921:
                                                    #0  0x00007e71d952320d syscall (libc.so.6 + 0x12320d)
                                                    #1  0x00005f6b06e35157 _RNvNtNtCsjk69aaednnH_3std6thread9functions4park (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x389157)
                                                    #2  0x00005f6b06b8b732 _ZN17crossbeam_channel7flavors5array16Channel$LT$T$GT$4recv28_$u7b$$u7b$closure$u7d$$u7d$17h61cdc7015bd8df1eE (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regr>
                                                    #3  0x00005f6b06b8b17f _ZN17crossbeam_channel7flavors5array16Channel$LT$T$GT$4recv17h79ab786f5f453a91E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped>
                                                    #4  0x00005f6b06bfebed _ZN17crossbeam_channel7channel17Receiver$LT$T$GT$4recv17h5dc10dc1ec2e5673E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x>
                                                                                                        #5  0x00005f6b06b8c880 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h91002adfba0f40ddE (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0xe08>
                                                    #6  0x00005f6b06b8d83d _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17hf6d769a963ec812fE (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regr>
                                                    #7  0x00005f6b06e35c24 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrappe>
                                                    #8  0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #9  0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)

                                                    Stack trace of thread 2923:
                                                    #0  0x00007e71d94a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                                                    #1  0x00007e71d949a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                                                    #2  0x00007e71d949a084 __syscall_cancel (libc.so.6 + 0x9a084)
                                                    #3  0x00007e71d9517d36 ppoll (libc.so.6 + 0x117d36)
                                                    #4  0x00007e71d9904308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                                                    #5  0x00007e71d9904adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                                                    #6  0x00007e71d9904b31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                                                    #7  0x00007e71d9938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                    #8  0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #9  0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)

                                                    Stack trace of thread 3005:
                                                    #0  0x00007e71d952320d syscall (libc.so.6 + 0x12320d)
                                                    #1  0x00005f6b06e49c6b _RNvMNtNtNtNtCsjk69aaednnH_3std3sys4sync7condvar5futexNtB2_7Condvar12wait_timeout (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapp>
                                                    #2  0x00005f6b06e0669e _ZN5tokio7runtime8blocking4pool5Inner3run17h553a904c399218b2E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x35a69e)
                                                    #3  0x00005f6b06df5321 _ZN3std3sys9backtrace28__rust_begin_short_backtrace17h0cab24f3722d5e44E (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrapped + 0x349>
                                                    #4  0x00005f6b06df3842 _ZN4core3ops8function6FnOnce40call_once$u7b$$u7b$vtable.shim$u7d$$u7d$17h86d09e6801d6d2fdE (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regr>
                                                    #5  0x00005f6b06e35c24 _RNvNvMs0_NtNtNtCsjk69aaednnH_3std3sys6thread4unixNtB7_6Thread3new12thread_start (/nix/store/yqykl0vzs94aasn21nxsw0b1in6b3nxd-regreet-0.4.0/bin/.regreet-wrappe>
                                                    #6  0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #7  0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)

                                                    Stack trace of thread 2925:
                                                    #0  0x00007e71d952320d syscall (libc.so.6 + 0x12320d)
                                                    #1  0x00007e71d9938457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                                                    #2  0x00007e71d98c80ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                                                    #3  0x00007e71d98c85a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                                                    #4  0x00007e71d8c5e9c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                                                    #5  0x00007e71d9938c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                                                    #6  0x00007e71d949dd53 start_thread (libc.so.6 + 0x9dd53)
                                                    #7  0x00007e71d952563c __clone3 (libc.so.6 + 0x12563c)
                                                    ELF object binary architecture: AMD x86-64
Jun 18 09:32:28 skellybones systemd[1]: systemd-coredump@0-1-3016_28854-0.service: Deactivated successfully.
Jun 18 09:32:28 skellybones systemd[1]: systemd-coredump@0-1-3016_28854-0.service: Consumed 184ms CPU time over 210ms wall clock time, 91.7M memory peak, 4.3M read from disk, 5.6M written to disk.
Jun 18 09:32:28 skellybones greetd[2749]: pam_unix(greetd:session): session closed for user greeter
Jun 18 09:32:28 skellybones greetd[2671]: error: check_children: greeter exited without creating a session
Jun 18 09:32:28 skellybones systemd[1]: run-user-997-gvfs.mount: Deactivated successfully.
Jun 18 09:32:28 skellybones systemd[1]: run-user-997-doc.mount: Deactivated successfully.
Jun 18 09:32:28 skellybones systemd[1]: greetd.service: Deactivated successfully.
Jun 18 09:32:28 skellybones systemd[1]: greetd.service: Consumed 21ms CPU time over 2.551s wall clock time, 8.4M memory peak, 9.4M read from disk.
Jun 18 09:32:28 skellybones systemd-logind[1505]: Session 1 logged out. Waiting for processes to exit.
```
### Steps to reproduce
```nix
{
  pkgs,
  user,
  ...
}:

{
  programs.regreet = {
    enable = true;
    settings = {
      background = {
        path = "/etc/wallpapers/lock.jpg";
      };
    };
  };
}
```
### Expected behaviour

Not that

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.11, NixOS, 26.11 (Zokor), 26.11.20260616.567a49d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wz6pw7bm0qmj0j6n8i2craddlhj662l5-source`

### Notify maintainers

@fufexan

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
GitHub: https://github.com/NixOS/nixpkgs/issues/532825
