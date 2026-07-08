From: "thomas725" <thomas725@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: karere: need to manually set GST_PLUGIN_PATH_1_0 environment variable to make it not crash all the time and enable audio
Date: Wed, 08 Jul 2026 20:36:14 +0000
Message-ID: <539711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/539711
X-GitHub-Login: thomas725
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

I've upgraded my Plasma6 NixOS machine from 25.11 to 26.05 and had to replace "wasistlos" with something new, NixOS suggested karere. Sadly I found it crashed very frequently (reloading the window automtically but hanging for a bit and then display a notification that allows to show stack traces of the crash.

### Steps to reproduce

unsure, it seems it crashes whenever it tries to play a notification sound or media, scrolling a media message into view without playing seems to be enough to cause the crash.

### Expected behaviour

It shouldn't crash and not require manually modifying environment variables

### Screenshots

_No response_

### Relevant log output
```console
PID: 73519 (WebKitWebProces)
           UID: 1000 (user)
           GID: 100 (users)
        Signal: 6 (ABRT)
     Timestamp: Wed 2026-07-08 22:19:02 CEST (34s ago)
  Command Line: /nix/store/7lga4j8fqkfzkz94chw6gq80s83dkkpf-webkitgtk-2.52.4+abi=6.0/libexec/webkitgtk-6.0/WebKitWebProcess 5 76
    Executable: /nix/store/7lga4j8fqkfzkz94chw6gq80s83dkkpf-webkitgtk-2.52.4+abi=6.0/libexec/webkitgtk-6.0/WebKitWebProcess
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-wezterm\x2dsys@8d2d9216225c402eaaef9467a4d2cf3f.service
          Unit: user@1000.service
     User Unit: app-wezterm\x2dsys@8d2d9216225c402eaaef9467a4d2cf3f.service
         Slice: user-1000.slice
     Owner UID: 1000 (user)
       Boot ID: 28270e316f0b4474bfe189efd28be788
    Machine ID: 766f88fe93ca4452b11d0fa1d2ce3389
      Hostname: LenovoP16vnixos
       Storage: /var/lib/systemd/coredump/core.WebKitWebProces.1000.28270e316f0b4474bfe189efd28be788.73519.1783541942000000.zst (present)
  Size on Disk: 189.8M
       Message: Process 73519 (WebKitWebProces) of user 1000 dumped core.
                
                Module libgstmpg123.so without build-id.
                Module libgstid3demux.so without build-id.
                Module libgstdebugutilsbad.so without build-id.
                Module libgstpulseaudio.so without build-id.
                Module libgstdeinterlace.so without build-id.
                Module libgstvideofilter.so without build-id.
                Module libcjson.so.1 without build-id.
                Module libmbedcrypto.so.16 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libgomp.so.1 without build-id.
                Module libnuma.so.1 without build-id.
                Module libsoxr.so.0 without build-id.
                Module libva-drm.so.2 without build-id.
                Module libssh.so.4 without build-id.
                Module libsrt.so.1.5 without build-id.
                Module librist.so.4 without build-id.
                Module libbluray.so.2 without build-id.
                Module libopenmpt.so.0 without build-id.
                Module libOpenCL.so.1 without build-id.
                Module libzimg.so.2 without build-id.
                Module libvidstab.so.1.2 without build-id.
                Module libass.so.9 without build-id.
                Module libswscale.so.9 without build-id.
                Module libva.so.2 without build-id.
                Module libxvidcore.so.4 without build-id.
                Module libx265.so.215 without build-id.
                Module libx264.so.164 without build-id.
                Module libtheoradec.so.2 without build-id.
                Module libtheoraenc.so.2 without build-id.
                Module libSvtAv1Enc.so.3 without build-id.
                Module libspeex.so.1 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module liboapv.so.2 without build-id.
                Module libzvbi.so.0 without build-id.
                Module libvpx.so.12 without build-id.
                Module libswresample.so.6 without build-id.
                Module libvulkan.so without build-id.
                Module libavutil.so.60 without build-id.
                Module libavformat.so.62 without build-id.
                Module libavfilter.so.11 without build-id.
                Module libavcodec.so.62 without build-id.
                Module libgstlibav.so without build-id.
                Module libgstaudioparsers.so without build-id.
                Module libgstcodecparsers-1.0.so.0 without build-id.
                Module libgstvideoparsersbad.so without build-id.
                Module libgstisomp4.so without build-id.
                Module libgstaudiofx.so without build-id.
                Module libgstautodetect.so without build-id.
                Module libgiognutls.so without build-id.
                Module libGLESv2.so.2 without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libsensors.so.5 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libgmp.so.10 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libssp.so.0 without build-id.
                Module libidn2.so.0 without build-id.
                Module libunistring.so.5 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libavahi-client.so.3 without build-id.
                Module libavahi-common.so.3 without build-id.
                Module liblzo2.so.2 without build-id.
                Module libzstd.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libaspell.so.15 without build-id.
                Module libgudev-1.0.so.0 without build-id.
                Module libevdev.so.2 without build-id.
                Module libhidapi-hidraw.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libpsl.so.5 without build-id.
                Module libaom.so.3 without build-id.
                Module libdav1d.so.7 without build-id.
                Module libyuv.so without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libjxl_cms.so.0.11 without build-id.
                Module libpulse.so.0 without build-id.
                Module libpulse-simple.so.0 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libGLX.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module liborc-0.4.so.0 without build-id.
                Module libunwind.so.8 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libthai.so.0 without build-id.
                Module libcups.so.2 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXext.so.6 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libtiff.so.6 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libgstplay-1.0.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libharfbuzz-subset.so.0 without build-id.
                Module libselinux.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libhyphen.so.0 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libdrm.so.2 without build-id.
                Module libgbm.so.1 without build-id.
                Module libenchant-2.so.2 without build-id.
                Module libseccomp.so.2 without build-id.
                Module libmanette-0.2.so.0 without build-id.
                Module libX11.so.6 without build-id.
                Module libharfbuzz-icu.so.0 without build-id.
                Module libavif.so.16 without build-id.
                Module libjxl.so.0.11 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libflite_cmu_us_slt.so.1 without build-id.
                Module libflite_cmu_us_rms.so.1 without build-id.
                Module libflite_cmu_us_kal.so.1 without build-id.
                Module libflite_cmu_us_kal16.so.1 without build-id.
                Module libflite_cmu_us_awb.so.1 without build-id.
                Module libflite_cmu_time_awb.so.1 without build-id.
                Module libflite_cmulex.so.1 without build-id.
                Module libflite_cmu_indic_lex.so.1 without build-id.
                Module libflite_cmu_indic_lang.so.1 without build-id.
                Module libflite_cmu_grapheme_lex.so.1 without build-id.
                Module libflite_cmu_grapheme_lang.so.1 without build-id.
                Module libflite_usenglish.so.1 without build-id.
                Module libflite.so.1 without build-id.
                Module libgpg-error.so.0 without build-id.
                Module libgcrypt.so.20 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libxslt.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libbacktrace.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libatomic.so.1 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libicudata.so.76 without build-id.
                Module libgraphene-1.0.so.0 without build-id.
                Module libvulkan.so.1 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libpng16.so.16 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libwebp.so.7 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Stack trace of thread 2:
                #0  0x000076a5b169fdcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                #1  0x000076a5b164265e raise (libc.so.6 + 0x4265e)
                #2  0x000076a5b1629350 abort (libc.so.6 + 0x29350)
                #3  0x000076a5b162a3c8 __libc_message_impl.cold (libc.so.6 + 0x2a3c8)
                #4  0x000076a5b16aaa15 malloc_printerr (libc.so.6 + 0xaaa15)
                #5  0x000076a5b16ab46c unlink_chunk.isra.0 (libc.so.6 + 0xab46c)
                #6  0x000076a5b16ab633 malloc_consolidate (libc.so.6 + 0xab633)
                #7  0x000076a5b16ac7e0 _int_free_maybe_consolidate.part.0 (libc.so.6 + 0xac7e0)
                #8  0x000076a5b16acd81 _int_free_chunk (libc.so.6 + 0xacd81)
                #9  0x000076a521985735 n/a (libnvidia-gpucomp.so.595.71.05 + 0x3d85735)
                #10 0x000076a51e05ba3f n/a (libnvidia-gpucomp.so.595.71.05 + 0x45ba3f)
                #11 0x000076a521e4110d n/a (libnvidia-gpucomp.so.595.71.05 + 0x424110d)
                #12 0x000076a5be1d7c8d _dl_close_worker (ld-linux-x86-64.so.2 + 0x2c8d)
                #13 0x000076a5be1d85ca _dl_close (ld-linux-x86-64.so.2 + 0x35ca)
                #14 0x000076a5be1d7486 _dl_catch_exception (ld-linux-x86-64.so.2 + 0x2486)
                #15 0x000076a5be1d75d9 _dl_catch_error (ld-linux-x86-64.so.2 + 0x25d9)
                #16 0x000076a5b1699593 _dlerror_run (libc.so.6 + 0x99593)
                #17 0x000076a5b16992c3 dlclose@GLIBC_2.2.5 (libc.so.6 + 0x992c3)
                #18 0x000076a55c57be08 n/a (libEGL_nvidia.so.0 + 0xc6e08)
                #19 0x000076a55c4ebfd7 n/a (libEGL_nvidia.so.0 + 0x36fd7)
                #20 0x000076a55c4ebf02 n/a (libEGL_nvidia.so.0 + 0x36f02)
                #21 0x000076a55c4ebfb5 n/a (libEGL_nvidia.so.0 + 0x36fb5)
                #22 0x000076a55c55d8e1 n/a (libEGL_nvidia.so.0 + 0xa88e1)
                #23 0x000076a55c55d9ad n/a (libEGL_nvidia.so.0 + 0xa89ad)
                #24 0x000076a55c55dcfb n/a (libEGL_nvidia.so.0 + 0xa8cfb)
                #25 0x000076a5b16450d1 __run_exit_handlers (libc.so.6 + 0x450d1)
                #26 0x000076a5b16451ae exit (libc.so.6 + 0x451ae)
                #27 0x000076a5b162b28c __libc_start_call_main (libc.so.6 + 0x2b28c)
                #28 0x000076a5b162b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #29 0x00005c170711b075 _start (WebKitWebProcess + 0x1075)
                
                Stack trace of thread 3:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b659a206 scavenger_thread_main (libjavascriptcoregtk-6.0.so.1 + 0x1b9a206)
                #5  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 6:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 13:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 12:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b1717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000076a5b6c73308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000076a5b6c73d37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x000076a5b7d43a2e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x143a2e)
                #7  0x000076a5b6ca7c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 22:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 7:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 4:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 27:
                #0  0x000076a5b172320d syscall (libc.so.6 + 0x12320d)
                #1  0x000076a5a1b82946 futex_wait (libEGL_mesa.so.0 + 0x31946)
                #2  0x000076a5a1b658ef _eglLockDisplay (libEGL_mesa.so.0 + 0x148ef)
                #3  0x000076a5a1b66f85 eglDestroyContext (libEGL_mesa.so.0 + 0x15f85)
                #4  0x000076a5bb9803f3 _ZN7WebCore9GLContextD1Ev (libwebkitgtk-6.0.so.4 + 0x35803f3)
                #5  0x000076a5bba429af _ZNK3WTF29ThreadSafeWeakPtrControlBlock11strongDerefIN7WebCore13SkiaGLContextELNS_17DestructionThreadE0EEEvv (libwebkitgtk-6.0.so.4 + 0x36429af)
                #6  0x000076a5b1644cef __call_tls_dtors (libc.so.6 + 0x44cef)
                #7  0x000076a5b169dbf3 start_thread (libc.so.6 + 0x9dbf3)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 14:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 8:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 50:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 51:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 52:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 53:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 59:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 58:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1125:
                #0  0x000076a5b172320d syscall (libc.so.6 + 0x12320d)
                #1  0x000076a5b6ca797b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000076a5b6c3706d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000076a5b6ca8452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000076a5b6ca7c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 9:
                #0  0x000076a5b172320d syscall (libc.so.6 + 0x12320d)
                #1  0x000076a5b6ca7457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x000076a5b6c370ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x000076a5b6ca7ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                #4  0x000076a5b6ca7c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 54:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 26:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 61:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 55:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 60:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1198:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b6548044 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x1b48044)
                #5  0x000076a5b6464be2 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x1a64be2)
                #6  0x000076a5b6433a67 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEE3$_0vJEE4callEv (libjavascriptcoregtk-6.0.so.1 + 0x1a33a67)
                #7  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #8  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #9  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1120:
                #0  0x000076a5b172320d syscall (libc.so.6 + 0x12320d)
                #1  0x000076a5b6ca797b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000076a5b6c3706d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000076a5b6ca8452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000076a5b6ca7c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1204:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1122:
                #0  0x000076a5b172320d syscall (libc.so.6 + 0x12320d)
                #1  0x000076a5b6ca797b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000076a5b6c3706d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000076a5b6ca8452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000076a5b6ca7c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 141:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1197:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b6548044 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x1b48044)
                #5  0x000076a5b6464be2 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x1a64be2)
                #6  0x000076a5b6433a67 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEE3$_0vJEE4callEv (libjavascriptcoregtk-6.0.so.1 + 0x1a33a67)
                #7  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #8  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #9  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 95:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 130:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1123:
                #0  0x000076a5b172320d syscall (libc.so.6 + 0x12320d)
                #1  0x000076a5b6ca797b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000076a5b6c3706d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000076a5b6ca8452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000076a5b6ca7c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 110:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1199:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b6548044 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x1b48044)
                #5  0x000076a5b6464be2 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x1a64be2)
                #6  0x000076a5b6433a67 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEE3$_0vJEE4callEv (libjavascriptcoregtk-6.0.so.1 + 0x1a33a67)
                #7  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #8  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #9  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1202:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b6548044 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x1b48044)
                #5  0x000076a5b6464be2 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x1a64be2)
                #6  0x000076a5b6433a67 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEE3$_0vJEE4callEv (libjavascriptcoregtk-6.0.so.1 + 0x1a33a67)
                #7  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #8  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #9  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1124:
                #0  0x000076a5b172320d syscall (libc.so.6 + 0x12320d)
                #1  0x000076a5b6ca797b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000076a5b6c3706d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000076a5b6ca8452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000076a5b6ca7c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1203:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b6548044 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x1b48044)
                #5  0x000076a5b6464be2 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x1a64be2)
                #6  0x000076a5b6433a67 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEE3$_0vJEE4callEv (libjavascriptcoregtk-6.0.so.1 + 0x1a33a67)
                #7  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #8  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #9  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1201:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b6548044 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x1b48044)
                #5  0x000076a5b6464be2 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x1a64be2)
                #6  0x000076a5b6433a67 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEE3$_0vJEE4callEv (libjavascriptcoregtk-6.0.so.1 + 0x1a33a67)
                #7  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #8  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #9  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1205:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b6548044 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x1b48044)
                #5  0x000076a5b6464be2 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x1a64be2)
                #6  0x000076a5b6433a67 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEE3$_0vJEE4callEv (libjavascriptcoregtk-6.0.so.1 + 0x1a33a67)
                #7  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #8  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #9  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 63:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 56:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 109:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 10:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b1717d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000076a5b6c73308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000076a5b6c73adf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x000076a5b6c73b31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                #7  0x000076a5b6ca7c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 803:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 57:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1121:
                #0  0x000076a5b172320d syscall (libc.so.6 + 0x12320d)
                #1  0x000076a5b6ca797b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000076a5b6c3706d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000076a5b6ca8452 g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b452)
                #4  0x000076a5b6ca7c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 94:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1196:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b6548044 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x1b48044)
                #5  0x000076a5b6464be2 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x1a64be2)
                #6  0x000076a5b6433a67 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEE3$_0vJEE4callEv (libjavascriptcoregtk-6.0.so.1 + 0x1a33a67)
                #7  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #8  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #9  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 5:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000076a5b171778e __poll (libc.so.6 + 0x11778e)
                #4  0x000076a5b65418fd _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-6.0.so.1 + 0x1b418fd)
                #5  0x000076a5b6541caa _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-6.0.so.1 + 0x1b41caa)
                #6  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #7  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #8  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 62:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000076a534f47a49 cnd_wait (libgallium-26.1.4.so + 0x747a49)
                #5  0x000076a534efa71c util_queue_thread_func (libgallium-26.1.4.so + 0x6fa71c)
                #6  0x000076a534f47978 impl_thrd_routine (libgallium-26.1.4.so + 0x747978)
                #7  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                
                Stack trace of thread 1200:
                #0  0x000076a5b16a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000076a5b169a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000076a5b169a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000076a5b169d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000076a5b6548044 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-6.0.so.1 + 0x1b48044)
                #5  0x000076a5b6464be2 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-6.0.so.1 + 0x1a64be2)
                #6  0x000076a5b6433a67 _ZN3WTF6Detail15CallableWrapperIZNS_15AutomaticThread5startERKNS_14AbstractLockerEE3$_0vJEE4callEv (libjavascriptcoregtk-6.0.so.1 + 0x1a33a67)
                #7  0x000076a5b64cebee _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-6.0.so.1 + 0x1acebee)
                #8  0x000076a5b6547759 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-6.0.so.1 + 0x1b47759)
                #9  0x000076a5b169dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000076a5b1725404 __clone (libc.so.6 + 0x125404)
                ELF object binary architecture: AMD x86-64
```
### Additional context

I found I could workaround by setting this environment variable:
```
GST_PLUGIN_PATH_1_0=/nix/store/1dvjqj8amffkmp0a99ch7c93bfcf65hp-gst-plugins-base-1.26.11/lib/gstreamer-1.0:/nix/store/qzfha2p7r12gwkr605wb7z9nhc71nav0-gst-plugins-good-1.26.11/lib/gstreamer-1.0:/nix/store/7d32zxy1rw3wrqklxz86cs9fpxnncb5w-gst-plugins-bad-1.26.11/lib/gstreamer-1.0:/nix/store/30pqn288g0if3mzyz05zy0xxly23bmr9-gst-libav-1.26.11/lib/gstreamer-1.0
```
### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.37, NixOS, 26.05 (Yarara), 26.05.20260704.a50de1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/dglci4hwjqyasa8lkl7ppljmv5aw1viz-source`

### Notify maintainers

[Marcel](https://github.com/MarcelCoding) (@MarcelCoding) <[me@m4rc3l.de](mailto:me@m4rc3l.de)>
[Aleksana QwQ](https://github.com/Aleksanaa) (@Aleksanaa) <[me@aleksana.moe](mailto:me@aleksana.moe)>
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
GitHub: https://github.com/NixOS/nixpkgs/issues/539711
