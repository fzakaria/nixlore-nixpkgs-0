From: "AbyssalNewt" <AbyssalNewt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: orca-slicer: Crashes and No preview
Date: Tue, 09 Jun 2026 00:59:55 +0000
Message-ID: <513195.c4654986840@nixpkgs.nixlore.dev>
In-Reply-To: <513195@nixpkgs.nixlore.dev>
References: <513195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4654986840
X-GitHub-Login: AbyssalNewt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also have a similar issue on `nixos-unstable` with an AMD GPU. I installed the package yesterday (6/07), and it worked fine until after I did a system upgrade. The last time I can recall a system upgrade prior was Thursday (6/04).

Similar to https://github.com/NixOS/nixpkgs/issues/513195#issuecomment-4651139965, the preview does not show up, but the left pane is visible.

When run through the console or as a desktop application, I can interact with all menus, add models, slice, and export the G-Code without crashing.

Here is the output of `orca-slicer`:
```bash
$ orca-slicer
Inconsistent value (1) for DRI_PRIME. Should be < 1 (GPU devices count). Using: 0
Inconsistent value (1) for DRI_PRIME. Should be < 1 (GPU devices count). Using: 0
```
When the application is opened by double clicking a `{$model}.stl` in Dolphin from KDE-Plasma, the menus work fine, but attempting to slice will cause the application to freeze and then crash.

 Default-app stack-trace
```
           PID: 24375 (orcaslicer_main)
           UID: 1000 (USER)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2026-06-08 19:55:21 EDT (23s ago)
  Command Line: /run/current-system/sw/bin/orca-slicer /home/USER/Downloads/3DBenchy.stl
    Executable: /nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-OrcaSlicer@1a2f8cca576643d1a8190ebf9b673e41.service
          Unit: user@1000.service
     User Unit: app-OrcaSlicer@1a2f8cca576643d1a8190ebf9b673e41.service
         Slice: user-1000.slice
     Owner UID: 1000 (USER)
       Boot ID: 0d861319af4146ca8cdbf970ae619419
    Machine ID: 98dfc798598e46e59e4851ef98aecd58
      Hostname: nixos
       Storage: /var/lib/systemd/coredump/core.orcaslicer_main.1000.0d861319af4146ca8cdbf970ae619419.24375.1780962921000000.zst (present)
  Size on Disk: 44.2M
       Message: Process 24375 (orcaslicer_main) of user 1000 dumped core.
                
                Module libXv.so.1 without build-id.
                Module libgstautodetect.so without build-id.
                Module libxcb-glx.so.0 without build-id.
                Module librsvg-2.so.2 without build-id.
                Module libpixbufloader_svg.so without build-id.
                Module libpciaccess.so.0 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libaspell.so.15 without build-id.
                Module libgudev-1.0.so.0 without build-id.
                Module libevdev.so.2 without build-id.
                Module libhidapi-hidraw.so.0 without build-id.
                Module libaom.so.3 without build-id.
                Module libdav1d.so.7 without build-id.
                Module libyuv.so without build-id.
                Module libbrotlienc.so.1 without build-id.
                Module libjxl_cms.so.0.11 without build-id.
                Module libpulse.so.0 without build-id.
                Module libpulse-simple.so.0 without build-id.
                Module libdatrie.so.1 without build-id.
                Module libjson-glib-1.0.so.0 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libunistring.so.5 without build-id.
                Module liborc-0.4.so.0 without build-id.
                Module liblz4.so.1 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libgfortran.so.5 without build-id.
                Module libImath-3_2.so.30 without build-id.
                Module libIex-3_4.so.33 without build-id.
                Module libOpenEXRCore-3_4.so.33 without build-id.
                Module libIlmThread-3_4.so.33 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libhyphen.so.0 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libdrm.so.2 without build-id.
                Module libgbm.so.1 without build-id.
                Module libenchant-2.so.2 without build-id.
                Module libseccomp.so.2 without build-id.
                Module libmanette-0.2.so.0 without build-id.
                Module libharfbuzz-icu.so.0 without build-id.
                Module libavif.so.16 without build-id.
                Module libjxl.so.0.11 without build-id.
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
                Module liblcms2.so.2 without build-id.
                Module libxslt.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libbacktrace.so.0 without build-id.
                Module libatomic.so.1 without build-id.
                Module libunwind.so.8 without build-id.
                Module libgcrypt.so.20 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libselinux.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libthai.so.0 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libtinysparql-3.0.so.0 without build-id.
                Module libepoxy.so.0 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libffi.so.8 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libidn2.so.0 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libXi.so.6 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libXrender.so.1 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libXinerama.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libGLU.so.1 without build-id.
                Module libXtst.so.6 without build-id.
                Module libXxf86vm.so.1 without build-id.
                Module libICE.so.6 without build-id.
                Module libSM.so.6 without build-id.
                Module libzstd.so.1 without build-id.
                Module liblzma.so.5 without build-id.
                Module libboost_regex.so.1.89.0 without build-id.
                Module libboost_random.so.1.89.0 without build-id.
                Module libboost_iostreams.so.1.89.0 without build-id.
                Module libblosc.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libicudata.so.76 without build-id.
                Module libxcb.so.1 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libXext.so.6 without build-id.
                Module libGLX.so.0 without build-id.
                Module libgomp.so.1 without build-id.
                Module libopenblas.so.0 without build-id.
                Module libOpenCL.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenEXR-3_4.so.33 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module libtiff.so.6 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libwebp.so.7 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libpango-1.0.so.0 without build-id.
                Module libpangocairo-1.0.so.0 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module libglfw.so.3 without build-id.
                Module libexpat.so.1 without build-id.
                Module libz.so.1 without build-id.
                Module libwx_gtk3u_webview-3.1.so.7 without build-id.
                Module libwx_gtk3u_media-3.1.so.7 without build-id.
                Module libwx_baseu_net-3.1.so.7 without build-id.
                Module libwx_gtk3u_aui-3.1.so.7 without build-id.
                Module libwx_gtk3u_gl-3.1.so.7 without build-id.
                Module libwx_gtk3u_html-3.1.so.7 without build-id.
                Module libwx_gtk3u_core-3.1.so.7 without build-id.
                Module libwx_baseu-3.1.so.7 without build-id.
                Module libGLEW.so.2.3 without build-id.
                Module libnlopt.so.1 without build-id.
                Module libtbb.so.12 without build-id.
                Module libboost_iostreams.so.1.86.0 without build-id.
                Module libboost_system.so.1.86.0 without build-id.
                Module libopenvdb.so.12.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libtbbmalloc.so.2 without build-id.
                Module libpng16.so.16 without build-id.
                Module libgmp.so.10 without build-id.
                Module libmpfr.so.6 without build-id.
                Module libgmpxx.so.4 without build-id.
                Module libboost_nowide.so.1.86.0 without build-id.
                Module libboost_program_options.so.1.86.0 without build-id.
                Module libboost_date_time.so.1.86.0 without build-id.
                Module libboost_atomic.so.1.86.0 without build-id.
                Module libboost_chrono.so.1.86.0 without build-id.
                Module libboost_regex.so.1.86.0 without build-id.
                Module libboost_thread.so.1.86.0 without build-id.
                Module libboost_locale.so.1.86.0 without build-id.
                Module libboost_filesystem.so.1.86.0 without build-id.
                Module libboost_log.so.1.86.0 without build-id.
                Module libboost_log_setup.so.1.86.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libdraco.so.9 without build-id.
                Module libTKernel.so.7 without build-id.
                Module libTKMath.so.7 without build-id.
                Module libTKG2d.so.7 without build-id.
                Module libTKG3d.so.7 without build-id.
                Module libTKGeomBase.so.7 without build-id.
                Module libTKBRep.so.7 without build-id.
                Module libTKGeomAlgo.so.7 without build-id.
                Module libTKTopAlgo.so.7 without build-id.
                Module libTKShHealing.so.7 without build-id.
                Module libTKHLR.so.7 without build-id.
                Module libTKPrim.so.7 without build-id.
                Module libTKBO.so.7 without build-id.
                Module libTKMesh.so.7 without build-id.
                Module libX11.so.6 without build-id.
                Module libTKService.so.7 without build-id.
                Module libGL.so.1 without build-id.
                Module libTKV3d.so.7 without build-id.
                Module libTKCDF.so.7 without build-id.
                Module libTKLCAF.so.7 without build-id.
                Module libTKCAF.so.7 without build-id.
                Module libTKVCAF.so.7 without build-id.
                Module libTKXSBase.so.7 without build-id.
                Module libTKXCAF.so.7 without build-id.
                Module libTKSTEPBase.so.7 without build-id.
                Module libTKSTEPAttr.so.7 without build-id.
                Module libTKSTEP209.so.7 without build-id.
                Module libTKSTEP.so.7 without build-id.
                Module libTKXDESTEP.so.7 without build-id.
                Module libopencv_core.so.413 without build-id.
                Module libopencv_imgproc.so.413 without build-id.
                Module libopencv_imgcodecs.so.413 without build-id.
                Module libpangoft2-1.0.so.0 without build-id.
                Stack trace of thread 24375:
                #0  0x0000613f329344ff _ZNK6ImFont13CalcTextSizeAEfffPKcS1_PS1_ (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x2fba4ff)
                #1  0x0000613f328e49c9 _ZN5ImGui12CalcTextSizeEPKcS1_bf (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x2f6a9c9)
                #2  0x0000613f31370a24 _ZN6Slic3r3GUI19NotificationManager15PopNotification12count_spacesEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x19f6a24)
                #3  0x0000613f313706a7 _ZN6Slic3r3GUI19NotificationManager15PopNotification4initEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x19f66a7)
                #4  0x0000613f31384964 _ZN6Slic3r3GUI19NotificationManager22push_notification_dataESt10unique_ptrINS1_15PopNotificationESt14default_deleteIS3_EEi (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x1a0a964)
                #5  0x0000613f31387e4d _ZN6Slic3r3GUI19NotificationManager22push_notification_dataERKNS1_16NotificationDataEi (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x1a0de4d)
                #6  0x0000613f313881ca _ZN6Slic3r3GUI19NotificationManager17push_notificationENS0_16NotificationTypeENS1_17NotificationLevelERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESB_St8functionIFbP12wxEvtHandlerEEi (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x1a0e1ca)
                #7  0x0000613f31464078 _ZNK6Slic3r3GUI6Plater4priv26process_validation_warningERKNS_21StringObjectExceptionE (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x1aea078)
                #8  0x0000613f314aa081 _ZN6Slic3r3GUI6Plater4priv25update_background_processEbbb (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x1b30081)
                #9  0x0000613f314c1ed8 _ZN6Slic3r3GUI6Plater7resliceEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x1b47ed8)
                #10 0x0000613f314c56c2 _ZN6Slic3r3GUI6Plater4priv21on_action_slice_plateERNS0_11SimpleEventE (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x1b4b6c2)
                #11 0x000077c729be1271 _ZN12wxEvtHandler23ProcessEventIfMatchesIdERK21wxEventTableEntryBasePS_R7wxEvent (libwx_baseu-3.1.so.7 + 0x1e1271)
                #12 0x000077c729be1671 _ZN12wxEvtHandler23SearchDynamicEventTableER7wxEvent (libwx_baseu-3.1.so.7 + 0x1e1671)
                #13 0x000077c729be1809 _ZN12wxEvtHandler11TryHereOnlyER7wxEvent (libwx_baseu-3.1.so.7 + 0x1e1809)
                #14 0x000077c729be18bb _ZN12wxEvtHandler19ProcessEventLocallyER7wxEvent (libwx_baseu-3.1.so.7 + 0x1e18bb)
                #15 0x000077c729be197a _ZN12wxEvtHandler12ProcessEventER7wxEvent (libwx_baseu-3.1.so.7 + 0x1e197a)
                #16 0x000077c729be10eb _ZN12wxEvtHandler20ProcessPendingEventsEv (libwx_baseu-3.1.so.7 + 0x1e10eb)
                #17 0x000077c729aae0ab _ZN16wxAppConsoleBase20ProcessPendingEventsEv (libwx_baseu-3.1.so.7 + 0xae0ab)
                #18 0x000077c729362cdf _ZN5wxApp6DoIdleEv (libwx_gtk3u_core-3.1.so.7 + 0x362cdf)
                #19 0x000077c729362dd3 wxapp_idle_callback (libwx_gtk3u_core-3.1.so.7 + 0x362dd3)
                #20 0x000077c727899be9 g_idle_dispatch (libglib-2.0.so.0 + 0x60be9)
                #21 0x000077c72789bc4b g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62c4b)
                #22 0x000077c72789f218 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66218)
                #23 0x000077c72789fd37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #24 0x000077c728228b35 gtk_main (libgtk-3.so.0 + 0x228b35)
                #25 0x000077c7293746f5 _ZN14wxGUIEventLoop5DoRunEv (libwx_gtk3u_core-3.1.so.7 + 0x3746f5)
                #26 0x000077c729adf816 _ZN15wxEventLoopBase3RunEv (libwx_baseu-3.1.so.7 + 0xdf816)
                #27 0x000077c729aae9ac _ZN16wxAppConsoleBase8MainLoopEv (libwx_baseu-3.1.so.7 + 0xae9ac)
                #28 0x000077c729b274e8 _Z7wxEntryRiPPw (libwx_baseu-3.1.so.7 + 0x1274e8)
                #29 0x0000613f31227ae9 _ZN6Slic3r3GUI7GUI_RunERNS0_14GUI_InitParamsE (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x18adae9)
                #30 0x0000613f303c72df _ZN6Slic3r3CLI3runEiPPc (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0xa4d2df)
                #31 0x0000613f302196e7 main (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x89f6e7)
                #32 0x000077c72122b285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #33 0x000077c72122b338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #34 0x0000613f303924d5 _start (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0xa184d5)
                
                Stack trace of thread 24379:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000077c721317d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000077c72789f308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000077c72789fadf g_main_context_iteration (libglib-2.0.so.0 + 0x66adf)
                #6  0x000077c72789fb31 glib_worker_main (libglib-2.0.so.0 + 0x66b31)
                #7  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24382:
                #0  0x000077c72132320d syscall (libc.so.6 + 0x12320d)
                #1  0x000077c7278d397b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000077c72786306d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000077c727863739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x000077c7278d429f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24456:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000077c72131778e __poll (libc.so.6 + 0x11778e)
                #4  0x000077c71bd4191d _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-4.1.so.0 + 0x1b4191d)
                #5  0x000077c71bd41cca _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.1.so.0 + 0x1b41cca)
                #6  0x000077c71bccec0e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1acec0e)
                #7  0x000077c71bd47779 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1b47779)
                #8  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24381:
                #0  0x000077c72132320d syscall (libc.so.6 + 0x12320d)
                #1  0x000077c7278d3457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x000077c7278630ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x000077c7278635a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a5a8)
                #4  0x000077c732f5e9c5 fc_thread_func (libpangoft2-1.0.so.0 + 0xe9c5)
                #5  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24459:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000077c72131778e __poll (libc.so.6 + 0x11778e)
                #4  0x000077c71bd4191d _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-4.1.so.0 + 0x1b4191d)
                #5  0x000077c71bd41cca _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.1.so.0 + 0x1b41cca)
                #6  0x000077c71bccec0e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1acec0e)
                #7  0x000077c71bd47779 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1b47779)
                #8  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24415:
                #0  0x000077c72132320d syscall (libc.so.6 + 0x12320d)
                #1  0x000077c7278d397b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000077c72786306d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000077c727863739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x000077c7278d429f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24405:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24380:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000077c721317d36 ppoll (libc.so.6 + 0x117d36)
                #4  0x000077c72789f308 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66308)
                #5  0x000077c72789fd37 g_main_loop_run (libglib-2.0.so.0 + 0x66d37)
                #6  0x000077c727b43a2e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x143a2e)
                #7  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #8  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24420:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24393:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000077c72131778e __poll (libc.so.6 + 0x11778e)
                #4  0x000077c71bd4191d _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-4.1.so.0 + 0x1b4191d)
                #5  0x000077c71bd41cca _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.1.so.0 + 0x1b41cca)
                #6  0x000077c71bccec0e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1acec0e)
                #7  0x000077c71bd47779 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1b47779)
                #8  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24416:
                #0  0x000077c72132320d syscall (libc.so.6 + 0x12320d)
                #1  0x000077c7278d397b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000077c72786306d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000077c727863739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x000077c7278d429f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24392:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000077c71bd48064 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.1.so.0 + 0x1b48064)
                #5  0x000077c71bc64c02 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.1.so.0 + 0x1a64c02)
                #6  0x000077c71ae572d0 _ZN3WTF9Condition18waitUntilUncheckedINS_4LockEEEbRT_RKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.1.so.0 + 0xc572d0)
                #7  0x000077c71bccaa97 _ZN3WTF5sleepENS_7SecondsE (libjavascriptcoregtk-4.1.so.0 + 0x1acaa97)
                #8  0x000077c7226cc862 _ZN3WTF6Detail15CallableWrapperIZN6WebKit21MemoryPressureMonitor5startEvE3$_0vJEE4callEv (libwebkit2gtk-4.1.so.0 + 0x10cc862)
                #9  0x000077c71bccec0e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1acec0e)
                #10 0x000077c71bd47779 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1b47779)
                #11 0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24428:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24417:
                #0  0x000077c72132320d syscall (libc.so.6 + 0x12320d)
                #1  0x000077c7278d397b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000077c72786306d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000077c727863739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x000077c7278d429f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24408:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24409:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24429:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24499:
                #0  0x000077c72132320d syscall (libc.so.6 + 0x12320d)
                #1  0x000077c7278d397b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000077c72786306d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000077c727863739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x000077c7278d429f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24414:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x0000613f31f73f04 _ZN6Slic3r3GUI17BoostThreadWorker3runEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x25f9f04)
                #5  0x000077c731feccf7 thread_proxy (libboost_thread.so.1.86.0 + 0xccf7)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24453:
                #0  0x0000613f3247819b tdefl_compress (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x2afe19b)
                #1  0x0000613f324791fd tdefl_compress_buffer (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x2aff1fd)
                #2  0x0000613f32481cb9 mz_zip_writer_add_staged_data (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x2b07cb9)
                #3  0x0000613f305f5066 _ZZNK6Slic3r17_BBS_3MF_Exporter27_add_object_to_model_streamER28mz_zip_writer_staged_contextRKNS0_10ObjectDataEENKUlRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEbE_clESC_b (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0xc7b066)
                #4  0x0000613f305ff0b6 _ZNK6Slic3r17_BBS_3MF_Exporter26_add_mesh_to_object_streamERKSt8functionIFbRNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEbEERKNS0_10ObjectDataE (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0xc850b6)
                #5  0x0000613f305ffb7a _ZNK6Slic3r17_BBS_3MF_Exporter27_add_object_to_model_streamER28mz_zip_writer_staged_contextRKNS0_10ObjectDataE (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0xc85b7a)
                #6  0x0000613f30602a29 _ZNK6Slic3r17_BBS_3MF_Exporter26_add_model_file_to_archiveERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEER14mz_zip_archiveRKNS_5ModelERSt3mapIPKNS_11ModelObjectENS0_10ObjectDataESt4lessISH_ESaISt4pairIKSH_SI_EEESt8functionIFviiiRbEEPNS_10BBLProjectE (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0xc88a29)
                #7  0x0000613f30605786 _ZN6Slic3r17_BBS_3MF_Exporter16save_object_meshERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEERKNS_11ModelObjectEi (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0xc8b786)
                #8  0x0000613f306470a7 _ZN6Slic3r19_BBS_Backup_Manager12process_taskERNS0_4TaskE (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0xccd0a7)
                #9  0x0000613f30659290 _ZN6Slic3r19_BBS_Backup_ManagerclEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0xcdf290)
                #10 0x000077c731feccf7 thread_proxy (libboost_thread.so.1.86.0 + 0xccf7)
                #11 0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24433:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c7212ecbe2 clock_nanosleep@GLIBC_2.2.5 (libc.so.6 + 0xecbe2)
                #3  0x000077c7212f9307 __nanosleep (libc.so.6 + 0xf9307)
                #4  0x000077c7278d5440 g_usleep (libglib-2.0.so.0 + 0x9c440)
                #5  0x000077c6c2ff5c8a gst_xv_image_sink_event_thread (libgstxvimagesink.so + 0xfc8a)
                #6  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24419:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24430:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d64a pthread_cond_clockwait@GLIBC_2.30 (libc.so.6 + 0x9d64a)
                #4  0x0000613f31332cf9 _ZN6Slic3r3GUI17Mouse3DController14connect_deviceEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x19b8cf9)
                #5  0x0000613f31335520 _ZN6Slic3r3GUI17Mouse3DController3runEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x19bb520)
                #6  0x0000613f32488644 execute_native_thread_routine (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x2b0e644)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24431:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d64a pthread_cond_clockwait@GLIBC_2.30 (libc.so.6 + 0x9d64a)
                #4  0x0000613f3162327e _ZN6Slic3r3GUI21RemovableDriveManager11thread_procEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x1ca927e)
                #5  0x000077c731feccf7 thread_proxy (libboost_thread.so.1.86.0 + 0xccf7)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24407:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24418:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24432:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d64a pthread_cond_clockwait@GLIBC_2.30 (libc.so.6 + 0x9d64a)
                #4  0x0000613f312d7acc _ZN6Slic3r3GUI27OtherInstanceMessageHandler6listenEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x195dacc)
                #5  0x000077c731feccf7 thread_proxy (libboost_thread.so.1.86.0 + 0xccf7)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24378:
                #0  0x000077c72132320d syscall (libc.so.6 + 0x12320d)
                #1  0x000077c7278d3457 g_cond_wait (libglib-2.0.so.0 + 0x9a457)
                #2  0x000077c7278630ac g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a0ac)
                #3  0x000077c7278d3ee4 g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x9aee4)
                #4  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #5  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24455:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000077c72131778e __poll (libc.so.6 + 0x11778e)
                #4  0x000077c71bd4191d _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-4.1.so.0 + 0x1b4191d)
                #5  0x000077c71bd41cca _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.1.so.0 + 0x1b41cca)
                #6  0x000077c71bccec0e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1acec0e)
                #7  0x000077c71bd47779 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1b47779)
                #8  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24421:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24435:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x0000613f31fdcd6b _ZN6Slic3r3GUI13MediaPlayCtrl10media_procEv (/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/bin/.orca-slicer-wrapped + 0x2662d6b)
                #5  0x000077c731feccf7 thread_proxy (libboost_thread.so.1.86.0 + 0xccf7)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24500:
                #0  0x000077c72132320d syscall (libc.so.6 + 0x12320d)
                #1  0x000077c7278d397b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000077c72786306d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000077c727863739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x000077c7278d429f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24376:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d400 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9d400)
                #4  0x000077c71bd9a226 scavenger_thread_main (libjavascriptcoregtk-4.1.so.0 + 0x1b9a226)
                #5  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24422:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24502:
                #0  0x000077c72132320d syscall (libc.so.6 + 0x12320d)
                #1  0x000077c7278d397b g_cond_wait_until (libglib-2.0.so.0 + 0x9a97b)
                #2  0x000077c72786306d g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x2a06d)
                #3  0x000077c727863739 g_async_queue_timeout_pop (libglib-2.0.so.0 + 0x2a739)
                #4  0x000077c7278d429f g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9b29f)
                #5  0x000077c7278d3c2e g_thread_proxy (libglib-2.0.so.0 + 0x9ac2e)
                #6  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #7  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24423:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24531:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c71bd48010 _ZN3WTF15ThreadCondition9timedWaitERNS_5MutexENS_8WallTimeE (libjavascriptcoregtk-4.1.so.0 + 0x1b48010)
                #5  0x000077c71bc64c02 _ZN3WTF10ParkingLot21parkConditionallyImplEPKvRKNS_12ScopedLambdaIFbvEEERKNS3_IFvvEEERKNS_24TimeWithDynamicClockTypeE (libjavascriptcoregtk-4.1.so.0 + 0x1a64c02)
                #6  0x000077c7226a8988 _ZN3WTF6Detail15CallableWrapperIZN6WebKit28DisplayVBlankMonitorThreaded19startThreadIfNeededEvE3$_0vJEE4callEv (libwebkit2gtk-4.1.so.0 + 0x10a8988)
                #7  0x000077c71bccec0e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1acec0e)
                #8  0x000077c71bd47779 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1b47779)
                #9  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24411:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24427:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24412:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24413:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a78c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x000077c72129d1ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x000077c65cf46809 cnd_wait (libgallium-26.1.2.so + 0x746809)
                #5  0x000077c65cef951c util_queue_thread_func (libgallium-26.1.2.so + 0x6f951c)
                #6  0x000077c65cf46738 impl_thrd_routine (libgallium-26.1.2.so + 0x746738)
                #7  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24463:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000077c72131778e __poll (libc.so.6 + 0x11778e)
                #4  0x000077c71bd4191d _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-4.1.so.0 + 0x1b4191d)
                #5  0x000077c71bd41cca _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.1.so.0 + 0x1b41cca)
                #6  0x000077c71bccec0e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1acec0e)
                #7  0x000077c71bd47779 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1b47779)
                #8  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                
                Stack trace of thread 24457:
                #0  0x000077c7212a6922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x000077c72129a00c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x000077c72129a084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x000077c72131778e __poll (libc.so.6 + 0x11778e)
                #4  0x000077c71bd4191d _ZN3WTF7RunLoop24runGLibMainLoopIterationENS0_8MayBlockE (libjavascriptcoregtk-4.1.so.0 + 0x1b4191d)
                #5  0x000077c71bd41cca _ZN3WTF7RunLoop3runEv (libjavascriptcoregtk-4.1.so.0 + 0x1b41cca)
                #6  0x000077c71bccec0e _ZN3WTF6Thread10entryPointEPNS0_16NewThreadContextE (libjavascriptcoregtk-4.1.so.0 + 0x1acec0e)
                #7  0x000077c71bd47779 _ZN3WTFL19wtfThreadEntryPointEPv (libjavascriptcoregtk-4.1.so.0 + 0x1b47779)
                #8  0x000077c72129dd53 start_thread (libc.so.6 + 0x9dd53)
                #9  0x000077c72132563c __clone3 (libc.so.6 + 0x12563c)
                ELF object binary architecture: AMD x86-64
```
None of the log files in `~/.config/OrcaSlicer/log/` are meaningfully different, so I will include the one generated by the run where a crash occurred.

 Crash-log
```
[info]	2026-06-08 20:31:50.272565[Thread 0x000071743b4cbac0]:gui mode, Current OrcaSlicer Version 2.3.2 build 0000000
[warning]	2026-06-08 20:31:52.010633[Thread 0x000071743b4cbac0]:get_version, get_version not supported, return 00.00.00.00!
[error]	2026-06-08 20:31:52.379071[Thread 0x000071743b4cbac0]:calc_exclude_triangles:Unable to create exclude triangles
[warning]	2026-06-08 20:31:52.481096[Thread 0x000071743b4cbac0]:08:31:52 PM: Error: can't open file '/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/share/OrcaSlicer/images/printer_preview_Creality_Ender_3_V2.png' (error 2: No such file or directory)
[warning]	2026-06-08 20:31:52.481136[Thread 0x000071743b4cbac0]:08:31:52 PM: Error: Failed to load image from file "/nix/store/xzlx78f2bk876gjb95ax0fj40vb9sxns-orca-slicer-2.3.2/share/OrcaSlicer/images/printer_preview_Creality_Ender_3_V2.png".
[error]	2026-06-08 20:31:52.481141[Thread 0x000071743b4cbac0]:create_scaled_bitmapCould not load bitmap: printer_preview_Creality_Ender_3_V2
[warning]	2026-06-08 20:31:52.887529[Thread 0x000071743b4cbac0]:get_version, get_version not supported, return 00.00.00.00!
[error]	2026-06-08 20:31:52.915624[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:52.933300[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:52.960706[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.082931[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.100732[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.120002[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.156950[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.158097[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.181862[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.182844[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.204245[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.205255[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.226306[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.227344[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.577573[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.623123[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.700841[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:53.701808[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[warning]	2026-06-08 20:31:53.732908[Thread 0x000071743b4cbac0]:get_version, get_version not supported, return 00.00.00.00!
[warning]	2026-06-08 20:31:54.876271[Thread 0x000071743b4cbac0]:get_version, get_version not supported, return 00.00.00.00!
[warning]	2026-06-08 20:31:56.876541[Thread 0x000071743b4cbac0]:get_version, get_version not supported, return 00.00.00.00!
[warning]	2026-06-08 20:31:58.876894[Thread 0x000071743b4cbac0]:get_version, get_version not supported, return 00.00.00.00!
[error]	2026-06-08 20:31:59.181950[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:59.237130[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:59.257750[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
[error]	2026-06-08 20:31:59.268762[Thread 0x000071743b4cbac0]:Unable to init glew library, Error: Missing GL version
```
My system metadata:
```bash
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.34, NixOS, 26.11 (Zokor), 26.11pre1011622.a799d3e3886d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/86qajb7wx25jji6mcmm7h26s7lsn0frl-nixos/nixos`
```
