From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ipu7: init
Date: Mon, 12 Jan 2026 08:57:45 +0000
Message-ID: <479283.c3737476502@nixpkgs.nixlore.dev>
In-Reply-To: <479283@nixpkgs.nixlore.dev>
References: <479283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479283#issuecomment-3737476502
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we really need to ship the out-of-tree kernel module for this, if 6.18 has it included, and we're about to bump our default kernel?

@K900 I tried the in-tree module, will core-dump on v4l2-relayd.service start.

coredump log
```
Jan 10 01:03:13 ziczac systemd-coredump[4573]: Process 4327 (v4l2-relayd) of user 0 dumped core.
                                               
                                               Module /nix/store/kxim96j6x1d5xyksjx4s4c3f3hfk5j1n-v4l2-relayd-0.1.3/bin/v4l2-relayd without build-id.
                                               Module libjsoncpp.so.26 without build-id.
                                               Module libexpat.so.1 without build-id.
                                               Module ipu7x.so without build-id.
                                               Module libpciaccess.so.0 without build-id.
                                               Module libgcc_s.so.1 without build-id.
                                               Module libstdc++.so.6 without build-id.
                                               Module libcamhal.so.0 without build-id.
                                               Module libdrm_intel.so.1 without build-id.
                                               Module libgsticamerainterface-1.0.so.1 without build-id.
                                               Module libgsticamerasrc.so without build-id.
                                               Module libgstimagefreeze.so without build-id.
                                               Module libpng16.so.16 without build-id.
                                               Module libgstpng.so without build-id.
                                               Module libjpeg.so.62 without build-id.
                                               Module libcap.so.2 without build-id.
                                               Module libv4lconvert.so.0 without build-id.
                                               Module libdrm.so.2 without build-id.
                                               Module libv4l2.so.0 without build-id.
                                               Module libgudev-1.0.so.0 without build-id.
                                               Module libgstvideo4linux2.so without build-id.
                                               Module libbz2.so.1 without build-id.
                                               Module libzstd.so.1 without build-id.
                                               Module liblzma.so.5 without build-id.
                                               Module libpcre2-8.so.0 without build-id.
                                               Module libffi.so.8 without build-id.
                                               Module libunwind.so.8 without build-id.
                                               Module liborc-0.4.so.0 without build-id.
                                               Module libselinux.so.1 without build-id.
                                               Module libz.so.1 without build-id.
                                               Stack trace of thread 4350:
                                               #0  0x00007fe4e03aa862 _ZN7icamera11PipeManager17bindExternalPortsERKSt6vectorIjSaIjEERKS1_ISt4pairIjjESaIS7_EE (ipu7x.so + 0xc1862)
                                               #1  0x00007fe4e03ab02b _ZN7icamera11PipeManager18analyzeConnectionsEv (ipu7x.so + 0xc202b)
                                               #2  0x00007fe4e03ac017 _ZN7icamera11PipeManager9configureERKSt3mapIjNS_8stream_tESt4lessIjESaISt4pairIKjS2_EEESB_NS_34camera_stream_configuration_mode_tENS_10TuningModeEPSA_ (ipu7x.so + 0xc3017)
                                               #3  0x00007fe4e0388568 _ZN7icamera14ProcessingUnit9configureERKSt3mapIjNS_8stream_tESt4lessIjESaISt4pairIKjS2_EEESB_NS_34camera_stream_configuration_mode_tE (ipu7x.so + 0x9f568)
                                               #4  0x00007fe4e0374a08 _ZN7icamera12CameraDevice9configureEPNS_15stream_config_tE (ipu7x.so + 0x8ba08)
                                               #5  0x00007fe4e03bf0ed _ZN7icamera9CameraHal19deviceConfigStreamsEiPNS_15stream_config_tE (ipu7x.so + 0xd60ed)
                                               #6  0x00007fe4e03bff7d camera_device_config_streams (ipu7x.so + 0xd6f7d)
                                               #7  0x00007fe4e055bb92 n/a (libgsticamerasrc.so + 0x14b92)
                                               #8  0x00007fe4e056ccc4 _Z25gst_cam_base_src_set_capsP14_GstCamBaseSrcP7_GstPadP8_GstCaps (libgsticamerasrc.so + 0x25cc4)
                                               #9  0x00007fe4e056d176 n/a (libgsticamerasrc.so + 0x26176)
                                               #10 0x00007fe4e05569fc n/a (libgsticamerasrc.so + 0xf9fc)
                                               #11 0x00007fe4e0564abc n/a (libgsticamerasrc.so + 0x1dabc)
                                               #12 0x00007fe4e056bc5f n/a (libgsticamerasrc.so + 0x24c5f)
                                               #13 0x00007fe4e25700bc gst_task_func (libgstreamer-1.0.so.0 + 0xdd0bc)
                                               #14 0x00007fe4e23670b2 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9a0b2)
                                               #15 0x00007fe4e236689d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                               #16 0x00007fe4e209a97a start_thread (libc.so.6 + 0x9a97a)
                                               #17 0x00007fe4e2122d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 4347:
                                               #0  0x00007fe4e21208bd syscall (libc.so.6 + 0x1208bd)
                                               #1  0x00007fe4e2366129 g_cond_wait (libglib-2.0.so.0 + 0x99129)
                                               #2  0x00007fe4e22f6cab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29cab)
                                               #3  0x00007fe4e2366b8f g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x99b8f)
                                               #4  0x00007fe4e236689d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                               #5  0x00007fe4e209a97a start_thread (libc.so.6 + 0x9a97a)
                                               #6  0x00007fe4e2122d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 4327:
                                               #0  0x00007fe4e2114a10 ppoll (libc.so.6 + 0x114a10)
                                               #1  0x00007fe4e2332f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                               #2  0x00007fe4e2333967 g_main_loop_run (libglib-2.0.so.0 + 0x66967)
                                               #3  0x00005653a35c7634 main (/nix/store/kxim96j6x1d5xyksjx4s4c3f3hfk5j1n-v4l2-relayd-0.1.3/bin/v4l2-relayd + 0x2634)
                                               #4  0x00007fe4e202a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                               #5  0x00007fe4e202a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                               #6  0x00005653a35c7895 _start (/nix/store/kxim96j6x1d5xyksjx4s4c3f3hfk5j1n-v4l2-relayd-0.1.3/bin/v4l2-relayd + 0x2895)
                                               
                                               Stack trace of thread 4348:
                                               #0  0x00007fe4e21208bd syscall (libc.so.6 + 0x1208bd)
                                               #1  0x00007fe4e2366129 g_cond_wait (libglib-2.0.so.0 + 0x99129)
                                               #2  0x00007fe4e299a58f gst_app_src_create (libgstapp-1.0.so.0 + 0x758f)
                                               #3  0x00007fe4e286e601 gst_base_src_get_range (libgstbase-1.0.so.0 + 0x48601)
                                               #4  0x00007fe4e2873c02 gst_base_src_loop (libgstbase-1.0.so.0 + 0x4dc02)
                                               #5  0x00007fe4e25700bc gst_task_func (libgstreamer-1.0.so.0 + 0xdd0bc)
                                               #6  0x00007fe4e23670b2 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9a0b2)
                                               #7  0x00007fe4e236689d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                               #8  0x00007fe4e209a97a start_thread (libc.so.6 + 0x9a97a)
                                               #9  0x00007fe4e2122d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 4571:
                                               #0  0x00007fe4e2097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                               #1  0x00007fe4e209a284 pthread_cond_clockwait@GLIBC_2.30 (libc.so.6 + 0x9a284)
                                               #2  0x00007fe4e038a059 _ZN7icamera13RequestThread10threadLoopEv (ipu7x.so + 0xa1059)
                                               #3  0x00007fe4e03c6755 _ZN7icamera6Thread11_threadLoopEPS0_ (ipu7x.so + 0xdd755)
                                               #4  0x00007fe4da2ed064 execute_native_thread_routine (libstdc++.so.6 + 0xed064)
                                               #5  0x00007fe4e209a97a start_thread (libc.so.6 + 0x9a97a)
                                               #6  0x00007fe4e2122d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 4349:
                                               #0  0x00007fe4e21208bd syscall (libc.so.6 + 0x1208bd)
                                               #1  0x00007fe4e2366610 g_cond_wait_until (libglib-2.0.so.0 + 0x99610)
                                               #2  0x00007fe4e22f6c6b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29c6b)
                                               #3  0x00007fe4e236710a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9a10a)
                                               #4  0x00007fe4e236689d g_thread_proxy (libglib-2.0.so.0 + 0x9989d)
                                               #5  0x00007fe4e209a97a start_thread (libc.so.6 + 0x9a97a)
                                               #6  0x00007fe4e2122d2c __clone3 (libc.so.6 + 0x122d2c)
                                               ELF object binary architecture: AMD x86-64
Jan 10 01:03:13 ziczac systemd-timesyncd[415]: Contacted time server 116.203.151.74:123 (2.nixos.pool.ntp.org).
```
