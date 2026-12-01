From: "mads256h" <mads256h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix: Invalid free with hardened memory allocator
Date: Tue, 01 Dec 2026 10:37:37 +0000
Message-ID: <596050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596050
X-GitHub-Login: mads256h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Describe the bug

nix crashes when downloading stuff with curl with graphene hardened memory allocator.

I can bypass the error by disabling the hardened memory allocator:
```bash
sudo mv /etc/ld-nix.so.preload{,.disabled}
```

### Steps to reproduce

Set
```nix
environment.memoryAllocator.provider = "graphene-hardened";
```

Run `nix flake update`

### Minimal reproducer

```nix
I will provide one later.
```

### Expected behaviour

It does not crash

### Screenshots

_No response_

### Relevant log output

```console
ec 01 11:22:18 server-mads nix-daemon[1556]: accepted connection from pid 86898, user mads
dec 01 11:22:18 server-mads systemd-coredump[86917]: Process 86898 (nix) of user 1000 terminated abnormally with signal 6/ABRT, processing...
dec 01 11:22:18 server-mads systemd[1]: Created slice Slice /system/systemd-coredump.
dec 01 11:22:18 server-mads systemd[1]: Started Process Core Dump (PID 86917/UID 0).
dec 01 11:22:22 server-mads systemd-coredump[86918]: [🡕] Process 86898 (nix) of user 1000 dumped core.

                                                     Module libtbbmalloc.so.2 without build-id.
                                                     Module libkeyutils.so.1 without build-id.
                                                     Module libkrb5support.so.0 without build-id.
                                                     Module libcom_err.so.3 without build-id.
                                                     Module libk5crypto.so.3 without build-id.
                                                     Module libkrb5.so.3 without build-id.
                                                     Module libunistring.so.5 without build-id.
                                                     Module libpcre2-8.so.0 without build-id.
                                                     Module libllhttp.so.9.4 without build-id.
                                                     Module libgssapi_krb5.so.2 without build-id.
                                                     Module libpsl.so.5 without build-id.
                                                     Module libssh2.so.1 without build-id.
                                                     Module libidn2.so.0 without build-id.
                                                     Module libnghttp2.so.14 without build-id.
                                                     Module libngtcp2.so.16 without build-id.
                                                     Module libngtcp2_crypto_ossl.so.0 without build-id.
                                                     Module libnghttp3.so.9 without build-id.
                                                     Module libicuuc.so.78 without build-id.
                                                     Module libicui18n.so.78 without build-id.
                                                     Module libicudata.so.78 without build-id.
                                                     Module libboost_random.so.1.89.0 without build-id.
                                                     Module libboost_regex.so.1.89.0 without build-id.
                                                     Module libbrotlicommon.so.1 without build-id.
                                                     Module libtbb.so.12 without build-id.
                                                     Module libxml2.so.16 without build-id.
                                                     Module liblzma.so.5 without build-id.
                                                     Module libz.so.1 without build-id.
                                                     Module libbz2.so.1 without build-id.
                                                     Module libacl.so.1 without build-id.
                                                     Module libatomic.so.1 without build-id.
                                                     Module libeditline.so.1 without build-id.
                                                     Module liblowdown.so.3 without build-id.
                                                     Module libgit2.so.1.9 without build-id.
                                                     Module libseccomp.so.2 without build-id.
                                                     Module libboost_url.so.1.89.0 without build-id.
                                                     Module libboost_iostreams.so.1.89.0 without build-id.
                                                     Module libboost_context.so.1.89.0 without build-id.
                                                     Module libcpuid.so.17 without build-id.
                                                     Module libzstd.so.1 without build-id.
                                                     Module libbrotlienc.so.1 without build-id.
                                                     Module libbrotlidec.so.1 without build-id.
                                                     Module libblake3.so.0 without build-id.
                                                     Module libarchive.so.13 without build-id.
                                                     Module libgcc_s.so.1 without build-id.
                                                     Module libstdc++.so.6 without build-id.
                                                     Module libmimalloc.so.3 without build-id.

                                                     Stack trace of thread 86914:
                                                     #0  0x0000798c530a18ac __pthread_kill_implementation (libc.so.6 + 0xa18ac)
                                                     #1  0x0000798c530428be raise (libc.so.6 + 0x428be)
                                                     #2  0x0000798c5302943f abort (libc.so.6 + 0x2943f)
                                                     #3  0x0000798c5476311b fatal_error (libhardened_malloc.so + 0x211b)
                                                     #4  0x0000798c547638e4 deallocate_large.cold (libhardened_malloc.so + 0x28e4)
                                                     #5  0x0000798c54767432 free (libhardened_malloc.so + 0x6432)
                                                     #6  0x0000798c5266f218 free_urlhandle (libcurl.so.4 + 0xa5218)
                                                     #7  0x0000798c52671816 curl_url_cleanup (libcurl.so.4 + 0xa7816)
                                                     #8  0x0000798c52615b46 Curl_getinfo (libcurl.so.4 + 0x4bb46)
                                                     #9  0x0000798c52608268 curl_easy_getinfo (libcurl.so.4 + 0x3e268)
                                                     #10 0x0000798c54283386 _ZN3nix16curlFileTransfer12TransferItem14headerCallbackEPvmm (libnixstore.so.2.35.6 + 0x283386)
                                                     #11 0x0000798c52605071 cw_out_cb_write (libcurl.so.4 + 0x3b071)
                                                     #12 0x0000798c5260548a cw_out_ptr_flush (libcurl.so.4 + 0x3b48a)
                                                     #13 0x0000798c52605be2 cw_out_do_write (libcurl.so.4 + 0x3bbe2)
                                                     #14 0x0000798c5265322d cw_download_write (libcurl.so.4 + 0x8922d)
                                                     #15 0x0000798c52653f52 Curl_client_write (libcurl.so.4 + 0x89f52)
                                                     #16 0x0000798c5261e0ab http_rw_hd (libcurl.so.4 + 0x540ab)
                                                     #17 0x0000798c52620094 Curl_http_write_resp_hd (libcurl.so.4 + 0x56094)
                                                     #18 0x0000798c52623b82 h2_xfer_write_resp_hd.part.0 (libcurl.so.4 + 0x59b82)
                                                     #19 0x0000798c526272e2 on_header (libcurl.so.4 + 0x5d2e2)
                                                     #20 0x0000798c51fd4962 nghttp2_session_mem_recv2 (libnghttp2.so.14 + 0x13962)
                                                     #21 0x0000798c52621dea h2_process_pending_input (libcurl.so.4 + 0x57dea)
                                                     #22 0x0000798c52624c07 h2_progress_ingress (libcurl.so.4 + 0x5ac07)
                                                     #23 0x0000798c52625071 cf_h2_recv (libcurl.so.4 + 0x5b071)
                                                     #24 0x0000798c52669507 Curl_sendrecv (libcurl.so.4 + 0x9f507)
                                                     #25 0x0000798c526406b5 multi_runsingle (libcurl.so.4 + 0x766b5)
                                                     #26 0x0000798c5264264a multi_perform (libcurl.so.4 + 0x7864a)
                                                     #27 0x0000798c5264294b curl_multi_perform (libcurl.so.4 + 0x7894b)
                                                     #28 0x0000798c54287874 _ZN3nix16curlFileTransfer16workerThreadMainEv (libnixstore.so.2.35.6 + 0x287874)
                                                     #29 0x0000798c54290b18 _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN3nix16curlFileTransferC4ERKNS3_20FileTransferSettingsEEUlvE0_EEEEE6_M_runEv (libnixstore.so.2.35.6 + 0x290b18)
                                                     #30 0x0000798c534f94c6 execute_native_thread_routine (libstdc++.so.6 + 0xf94c6)
                                                     #31 0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #32 0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86909:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86910:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)
                                                     Stack trace of thread 86901:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86904:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86908:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86898:
                                                     #0  0x0000798c531295ed syscall (libc.so.6 + 0x1295ed)
                                                     #1  0x0000798c534f3ceb _ZNSt28__atomic_futex_unsigned_base19_M_futex_wait_untilEPjjbNSt6chrono8durationIlSt5ratioILl1ELl1EEEENS2_IlS3_ILl1ELl1000000000EEEE (libstdc++.so.6 + 0xf3ceb)
                                                     #2  0x0000798c541873da _ZNKSt14__basic_futureISt10shared_ptrIKN3nix13ValidPathInfoEEE13_M_get_resultEv (libnixstore.so.2.35.6 + 0x1873da)
                                                     #3  0x0000798c5428d51b _ZN3nix12FileTransfer8downloadERKNS_19FileTransferRequestE (libnixstore.so.2.35.6 + 0x28d51b)
                                                     #4  0x0000798c53bc2379 _ZN3nix8fetchers12downloadFileERNS_5StoreERKNS0_8SettingsERKNS_11VerbatimURLERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKSt6vectorISt4pairISE_SE_ESaISJ_EE (libnixfetchers.so.2.35.6 + 0x106379)
                                                     #5  0x0000798c53bbc96f _ZN3nix8fetchers13getRegistriesERKNS0_8SettingsERNS_5StoreE (libnixfetchers.so.2.35.6 + 0x10096f)
                                                     #6  0x0000798c53bbd2d8 _ZN3nix8fetchers18lookupInRegistriesB5cxx11ERKNS0_8SettingsERNS_5StoreERKNS0_5InputENS0_13UseRegistriesE (libnixfetchers.so.2.35.6 + 0x1012d8)
                                                     #7  0x0000798c53bac6ac _ZN3nix8fetchers10InputCache11getAccessorERKNS0_8SettingsERNS_5StoreERKNS0_5InputENS0_13UseRegistriesE (libnixfetchers.so.2.35.6 + 0xf06ac)
                                                     #8  0x0000798c53f908a1 _ZN3nix5flakeL8getFlakeERNS_9EvalStateERKNS_8FlakeRefENS_8fetchers13UseRegistriesERKSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaISE_EE.lto_priv.0 (libnixflake.so.2.35.6 + 0x568a1)
                                                     #9  0x0000798c53f9f66e _ZN3nix5flake9lockFlakeERKNS0_8SettingsERNS_9EvalStateERKNS_8FlakeRefERKNS0_9LockFlagsE (libnixflake.so.2.35.6 + 0x6566e)
                                                     #10 0x0000798c53921d23 _ZNK3nix16InstallableFlake14getLockedFlakeEv (libnixcmd.so.2.35.6 + 0x7fd23)
                                                     #11 0x0000798c53922231 _ZN3nix16InstallableFlake10getCursorsERNS_9EvalStateE (libnixcmd.so.2.35.6 + 0x80231)
                                                     #12 0x0000798c5392058e _ZN3nix16InstallableValue9getCursorERNS_9EvalStateE (libnixcmd.so.2.35.6 + 0x7e58e)
                                                     #13 0x0000798c5391dec5 _ZN3nix16InstallableFlake14toDerivedPathsEv (libnixcmd.so.2.35.6 + 0x7bec5)
                                                     #14 0x0000798c5392f257 _ZN3nix11Installable6build2ENS_3refINS_5StoreEEES3_NS_7RealiseERKSt6vectorINS1_IS0_EESaIS6_EENS_9BuildModeE (libnixcmd.so.2.35.6 + 0x8d257)
                                                     #15 0x0000798c5392c1df _ZN3nix11Installable5buildENS_3refINS_5StoreEEES3_NS_7RealiseERKSt6vectorINS1_IS0_EESaIS6_EENS_9BuildModeE (libnixcmd.so.2.35.6 + 0x8a1df)
                                                     #16 0x0000798c5393382a _ZN3nix11Installable12toBuiltPathsENS_3refINS_5StoreEEES3_NS_7RealiseENS_9OperateOnERKSt6vectorINS1_IS0_EESaIS7_EE (libnixcmd.so.2.35.6 + 0x9182a)
                                                     #17 0x0000798c539343de _ZN3nix11Installable14toStorePathSetENS_3refINS_5StoreEEES3_NS_7RealiseENS_9OperateOnERKSt6vectorINS1_IS0_EESaIS7_EE (libnixcmd.so.2.35.6 + 0x923de)
                                                     #18 0x0000798c5393484b _ZN3nix11Installable11toStorePathENS_3refINS_5StoreEEES3_NS_7RealiseENS_9OperateOnENS1_IS0_EE (libnixcmd.so.2.35.6 + 0x9284b)
                                                     #19 0x00005e4bc8c13ba4 _ZN3nix13CmdWhyDepends3runENS_3refINS_5StoreEEE (nix + 0x258ba4)
                                                     #20 0x0000798c538f5fe5 _ZN3nix12StoreCommand3runENS_3refINS_11StoreConfigEEE (libnixcmd.so.2.35.6 + 0x53fe5)
                                                     #21 0x0000798c538f6104 _ZTv0_n40_N3nix18StoreConfigCommand3runEv (libnixcmd.so.2.35.6 + 0x54104)
                                                     #22 0x00005e4bc8ba2e2e _ZN3nix11mainWrappedEiPPc (nix + 0x1e7e2e)
                                                     #23 0x0000798c546784e1 _ZN3nix16handleExceptionsERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEENS_3funIFvvEEE (libnixutil.so.2.35.6 + 0x10c4e1)
                                                     #24 0x00005e4bc8ad713f main (nix + 0x11c13f)
                                                     #25 0x0000798c5302b391 __libc_start_call_main (libc.so.6 + 0x2b391)
                                                     #26 0x0000798c5302b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                                                     #27 0x00005e4bc8adc5a5 _start (nix + 0x1215a5)

                                                     Stack trace of thread 86902:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86900:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86916:
                                                     #0  0x0000798c530a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                                     #1  0x0000798c5309bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                                     #2  0x0000798c5309edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                                                     #3  0x0000798c526035e7 Curl_cond_timedwait (libcurl.so.4 + 0x395e7)
                                                     #4  0x0000798c52667013 thrdslot_run (libcurl.so.4 + 0x9d013)
                                                     #5  0x0000798c526033dc curl_thread_create_thunk (libcurl.so.4 + 0x393dc)
                                                     #6  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #7  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86899:
                                                     #0  0x0000798c530a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                                     #1  0x0000798c5304388d __sigtimedwait (libc.so.6 + 0x4388d)
                                                     #2  0x0000798c53042e30 sigwait (libc.so.6 + 0x42e30)
                                                     #3  0x0000798c546f9484 _ZN3nixL19signalHandlerThreadE10__sigset_t (libnixutil.so.2.35.6 + 0x18d484)
                                                     #4  0x0000798c546f753d _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFv10__sigset_tES3_EEEEE6_M_runEv (libnixutil.so.2.35.6 + 0x18b53d)
                                                     #5  0x0000798c534f94c6 execute_native_thread_routine (libstdc++.so.6 + 0xf94c6)
                                                     #6  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #7  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86903:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86911:
                                                     #0  0x0000798c530a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                                     #1  0x0000798c5309bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                                     #2  0x0000798c5309f064 pthread_cond_clockwait@GLIBC_2.30 (libc.so.6 + 0x9f064)
                                                     #3  0x0000798c5455257e _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZN3nix12_GLOBAL__N_111ProgressBarC4EbEUlvE0_EEEEE6_M_runEv (libnixmain.so.2.35.6 + 0x3357e)
                                                     #4  0x0000798c534f94c6 execute_native_thread_routine (libstdc++.so.6 + 0xf94c6)
                                                     #5  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #6  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86905:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86915:
                                                     #0  0x0000798c530a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                                                     #1  0x0000798c5309bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                                                     #2  0x0000798c5309edf2 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9edf2)
                                                     #3  0x0000798c526035e7 Curl_cond_timedwait (libcurl.so.4 + 0x395e7)
                                                     #4  0x0000798c52667013 thrdslot_run (libcurl.so.4 + 0x9d013)
                                                     #5  0x0000798c526033dc curl_thread_create_thunk (libcurl.so.4 + 0x393dc)
                                                     #6  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #7  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86907:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)

                                                     Stack trace of thread 86906:
                                                     #0  0x0000798c5309bec5 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bec5)
                                                     #1  0x0000798c5309ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                                                     #2  0x0000798c53986af0 GC_help_marker (libgc.so.1 + 0x11af0)
                                                     #3  0x0000798c53986c6f GC_mark_thread (libgc.so.1 + 0x11c6f)
                                                     #4  0x0000798c5309f751 start_thread (libc.so.6 + 0x9f751)
                                                     #5  0x0000798c5312ba4c __clone3 (libc.so.6 + 0x12ba4c)
                                                     ELF object binary architecture: AMD x86-64
```

### Additional context

_No response_

### System metadata

[mads@server-mads lib]$ nix-shell -p nix-info --run "nix-info -m"
these 11 paths will be fetched (1.8 MiB download, 16.9 MiB unpacked):
  /nix/store/xp6bgs9fzbdy5xxqp6dfxnpv89rgald7-binutils-wrapper-2.46
  /nix/store/ym81ma4pixl0kjn4msp9691djr7x63py-diffutils-3.12
  /nix/store/171f4icwmdmzyya46vkxyvy5h7grvy4j-expand-response-params
  /nix/store/y10gkgd3bbwd94891v3786zl476jw466-file-5.48
  /nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0
  /nix/store/0q1sb7djn1ch3npi5lqihi0y512q47vq-gnu-config-2024-01-01
  /nix/store/mplc4ilvbcpfcmg8z01v4jxbcyri7ipv-gnumake-4.4.1
  /nix/store/6xafji89ryqvxiv7p1ld5a5c0hqyyhcn-gnutar-1.35
  /nix/store/v8rvs8a53pimhkhr4x6k8mqdnr2l171r-patchelf-0.15.2
  /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux
  /nix/store/kkzsczf0024wkqp1xvn0ma4bcqqacvsg-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/mplc4ilvbcpfcmg8z01v4jxbcyri7ipv-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/y10gkgd3bbwd94891v3786zl476jw466-file-5.48' from 'https://cache.nixos.org'...
copying path '/nix/store/v8rvs8a53pimhkhr4x6k8mqdnr2l171r-patchelf-0.15.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ym81ma4pixl0kjn4msp9691djr7x63py-diffutils-3.12' from 'https://cache.nixos.org'...
copying path '/nix/store/6xafji89ryqvxiv7p1ld5a5c0hqyyhcn-gnutar-1.35' from 'https://cache.nixos.org'...
copying path '/nix/store/0q1sb7djn1ch3npi5lqihi0y512q47vq-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/171f4icwmdmzyya46vkxyvy5h7grvy4j-expand-response-params' from 'https://cache.nixos.org'...
error: Nix daemon disconnected unexpectedly (maybe it crashed?)

### Notify maintainers

@Artturin @Ericson2314 @lovesegfault @Mic92 @philiptaron @roberth @tomberek @xokdvium @balsoft @andir @pyrox0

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
GitHub: https://github.com/NixOS/nixpkgs/issues/596050
