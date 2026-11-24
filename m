From: "WillemToorenburgh" <WillemToorenburgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p4v, qt6.qtwebengine: fatal `Error loading V8 startup snapshot file` or SIGTRAP in `ui::ResourceBundle::GetLocalizedStringImpl` when launching P4V
Date: Tue, 24 Nov 2026 17:08:55 +0000
Message-ID: <589682.c7138757714@nixpkgs.nixlore.dev>
In-Reply-To: <589682@nixpkgs.nixlore.dev>
References: <589682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/589682#issuecomment-7138757714
X-GitHub-Login: WillemToorenburgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regrettably, even with the merge of the full release of 6.140.0 in #587672 (b513612), P4V is crashing in the same manners as described, with both `2026.1/2933292` and `2026.3/3115448`.

It's VERY late in the cycle, and I'm sure I'm a niche use-case, but is this worth bringing up in #567960?

Crash dump
```
           PID: 7072 (p4v.bin)
           UID: 1000 (willem)
           GID: 100 (users)
        Signal: 5 (TRAP)
     Timestamp: Tue 2026-11-24 09:56:43 MST (8s ago)
  Command Line: /nix/store/mngawdik83v7wqs19chwim0li9a966gn-p4v-unwrapped-2026.3-3115448/bin/p4v.bin
    Executable: /nix/store/mngawdik83v7wqs19chwim0li9a966gn-p4v-unwrapped-2026.3-3115448/bin/p4v.bin
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.yakuake-2908.scope/tab(6725).scope
          Unit: user@1000.service
     User Unit: app-org.kde.yakuake-2908.scope
         Slice: user-1000.slice
     Owner UID: 1000 (willem)
       Boot ID: 57f42124865e4dbabe054631a2fe6ced
    Machine ID: c1a78e9944f14c9b91ab12ed5d264ca7
      Hostname: rh-desktop-willem-linux
       Storage: /var/lib/systemd/coredump/core.p4v\x2ebin.1000.57f42124865e4dbabe054631a2fe6ced.7072.1795539403000000.zst (present)
  Size on Disk: 7M
       Message: Process 7072 (p4v.bin) of user 1000 dumped core.
                
                Module libpci.so.3 without build-id.
                Module libdisplay-info.so.3 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-glx.so.0 without build-id.
                Module libICE.so.6 without build-id.
                Module libSM.so.6 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libxcb-xkb.so.1 without build-id.
                Module libxcb-shape.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-render-util.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libxcb-image.so.0 without build-id.
                Module libxcb-util.so.1 without build-id.
                Module libxcb-icccm.so.4 without build-id.
                Module libxcb-cursor.so.0 without build-id.
                Module libxkbcommon-x11.so.0 without build-id.
                Module libpsl.so.5 without build-id.
                Module libssh2.so.1 without build-id.
                Module libnghttp2.so.14 without build-id.
                Module libngtcp2.so.16 without build-id.
                Module libngtcp2_crypto_ossl.so.0 without build-id.
                Module libnghttp3.so.9 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libduktape.so.207 without build-id.
                Module libcjson.so.1 without build-id.
                Module libmbedcrypto.so.16 without build-id.
                Module libnettle.so.8 without build-id.
                Module libhogweed.so.6 without build-id.
                Module libtasn1.so.6 without build-id.
                Module libunistring.so.5 without build-id.
                Module libidn2.so.0 without build-id.
                Module libp11-kit.so.0 without build-id.
                Module libvorbisfile.so.3 without build-id.
                Module libdvdcss.so.2 without build-id.
                Module libnuma.so.1 without build-id.
                Module libogg.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libvmaf.so.3 without build-id.
                Module libsoxr.so.0 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libgomp.so.1 without build-id.
                Module libpxbackend-1.0.so without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libLerc.so.4 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libsharpyuv.so.0 without build-id.
                Module libXi.so.6 without build-id.
                Module libXrender.so.1 without build-id.
                Module libOpenCL.so.1 without build-id.
                Module libvdpau.so.1 without build-id.
                Module libva-drm.so.2 without build-id.
                Module libssh.so.4 without build-id.
                Module libsrt.so.1.5 without build-id.
                Module librist.so.4 without build-id.
                Module libgnutls.so.30 without build-id.
                Module libgmp.so.10 without build-id.
                Module libbluray.so.3 without build-id.
                Module libopenmpt.so.0 without build-id.
                Module libdvdread.so.8 without build-id.
                Module libdvdnav.so.4 without build-id.
                Module libbz2.so.1 without build-id.
                Module libva.so.2 without build-id.
                Module libxvidcore.so.4 without build-id.
                Module libx265.so.217 without build-id.
                Module libx264.so.165 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libtheoradec.so.2 without build-id.
                Module libtheoraenc.so.2 without build-id.
                Module libSvtAv1Enc.so.4 without build-id.
                Module libspeex.so.1 without build-id.
                Module libopenjp2.so.7 without build-id.
                Module liboapv.so.1 without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libaom.so.3 without build-id.
                Module libzvbi.so.0 without build-id.
                Module libdav1d.so.7 without build-id.
                Module liblzma.so.5 without build-id.
                Module libvpx.so.12 without build-id.
                Module libswresample.so.7 without build-id.
                Module libdrm.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libselinux.so.1 without build-id.
                Module libplc4.so without build-id.
                Module libplds4.so without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libb2.so.1 without build-id.
                Module libdouble-conversion.so.3 without build-id.
                Module libicudata.so.78 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libmd4c.so.0 without build-id.
                Module libvulkan.so without build-id.
                Module libproxy.so.1 without build-id.
                Module libzstd.so.1 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libxkbfile.so.1 without build-id.
                Module libtiff.so.6 without build-id.
                Module liblcms2.so.2 without build-id.
                Module libxslt.so.1 without build-id.
                Module libminizip.so.1 without build-id.
                Module libxml2.so.16 without build-id.
                Module libasound.so.2 without build-id.
                Module libxcb.so.1 without build-id.
                Module libharfbuzz-subset.so.0 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libwebpmux.so.3 without build-id.
                Module libwebpdemux.so.2 without build-id.
                Module libwebp.so.7 without build-id.
                Module libpng16.so.16 without build-id.
                Module libexpat.so.1 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libXtst.so.6 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXext.so.6 without build-id.
                Module libXdamage.so.1 without build-id.
                Module libXcomposite.so.1 without build-id.
                Module libX11.so.6 without build-id.
                Module libavutil.so.61 without build-id.
                Module libavformat.so.63 without build-id.
                Module libavcodec.so.63 without build-id.
                Module libopus.so.0 without build-id.
                Module libjpeg.so.62 without build-id.
                Module libsnappy.so.1 without build-id.
                Module libgbm.so.1 without build-id.
                Module libsmime3.so without build-id.
                Module libnssutil3.so without build-id.
                Module libnss3.so without build-id.
                Module libnspr4.so without build-id.
                Module libicuuc.so.78 without build-id.
                Module libicui18n.so.78 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libz.so.1 without build-id.
                Module libpulse.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libOpenGL.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libQt6WebEngineWidgets.so.6 without build-id.
                Stack trace of thread 7072:
                #0  0x00007ead60fe3257 _ZNK2ui14ResourceBundle22GetLocalizedStringImplB5cxx11Ei (libQt6WebEngineCore.so.6 + 0x75e3257)
                #1  0x00007ead60fe33f1 _ZN2ui14ResourceBundle18GetLocalizedStringB5cxx11Ei (libQt6WebEngineCore.so.6 + 0x75e33f1)
                #2  0x00007ead60fe5410 _ZN9l10n_util14GetStringUTF16B5cxx11Ei (libQt6WebEngineCore.so.6 + 0x75e5410)
                #3  0x00007ead5f56765c _ZN18pdf_extension_util10AddStringsENS_16PdfViewerContextEPN4base9DictValueE (libQt6WebEngineCore.so.6 + 0x5b6765c)
                #4  0x00007ead5a6f8371 _ZN10extensions35ComponentExtensionResourceManagerQtC1Ev (libQt6WebEngineCore.so.6 + 0xcf8371)
                #5  0x00007ead5a752b1c _ZN10extensions25ExtensionsBrowserClientQt4InitEv (libQt6WebEngineCore.so.6 + 0xd52b1c)
                #6  0x00007ead5a6e88d2 _ZN15QtWebEngineCore18BrowserMainPartsQt21PreMainMessageLoopRunEv (libQt6WebEngineCore.so.6 + 0xce88d2)
                #7  0x00007ead5db97293 _ZN7content15BrowserMainLoop21PreMainMessageLoopRunEv (libQt6WebEngineCore.so.6 + 0x4197293)
                #8  0x00007ead5e61bef2 _ZN7content17StartupTaskRunner14RunAllTasksNowEv (libQt6WebEngineCore.so.6 + 0x4c1bef2)
                #9  0x00007ead5db9782b _ZN7content15BrowserMainLoop18CreateStartupTasksEv (libQt6WebEngineCore.so.6 + 0x419782b)
                #10 0x00007ead5db9b03a _ZN7content21BrowserMainRunnerImpl10InitializeENS_18MainFunctionParamsE (libQt6WebEngineCore.so.6 + 0x419b03a)
                #11 0x00007ead5a84d02c _ZN15QtWebEngineCore16WebEngineContextC1Ev (libQt6WebEngineCore.so.6 + 0xe4d02c)
                #12 0x00007ead5a84de8e _ZN15QtWebEngineCore16WebEngineContext7currentEv (libQt6WebEngineCore.so.6 + 0xe4de8e)
                #13 0x00007ead5a7b883d _ZN15QtWebEngineCore14ProfileAdapter17globalQObjectRootEv (libQt6WebEngineCore.so.6 + 0xdb883d)
                #14 0x00007ead5fabff2e _ZN17QWebEngineProfile14defaultProfileEv (libQt6WebEngineCore.so.6 + 0x60bff2e)
                #15 0x00000000006fa602 _Z7mainP4viPPc (p4v.bin + 0x2fb602)
                #16 0x000000000065d3f2 main (p4v.bin + 0x25e3f2)
                #17 0x00007ead5562b391 __libc_start_call_main (libc.so.6 + 0x2b391)
                #18 0x00007ead5562b4a8 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b4a8)
                #19 0x00000000006e17ae _start (p4v.bin + 0x2e27ae)
                
                Stack trace of thread 7139:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5569bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007ead5569ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007ead5fbcf72a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x61cf72a)
                #4  0x00007ead5fbfd421 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x61fd421)
                #5  0x00007ead5fb6a08f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x616a08f)
                #6  0x00007ead5fba9921 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x61a9921)
                #7  0x00007ead5fbaa1dd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x61aa1dd)
                #8  0x00007ead5fbaa3cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61aa3cb)
                #9  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #10 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7090:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5571c067 ppoll (libc.so.6 + 0x11c067)
                #2  0x00007ead550fc156 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x6a156)
                #3  0x00007ead550fc99f g_main_context_iteration (libglib-2.0.so.0 + 0x6a99f)
                #4  0x00007ead5636375d _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x56375d)
                #5  0x00007ead55fded6b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1ded6b)
                #6  0x00007ead5611cce3 _ZN7QThread4execEv (libQt6Core.so.6 + 0x31cce3)
                #7  0x00007ead55d57fd4 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x47fd4)
                #8  0x00007ead561ddd40 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3ddd40)
                #9  0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #10 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7091:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5571b885 __poll (libc.so.6 + 0x11b885)
                #2  0x00007ead54c2aff6 _xcb_conn_wait (libxcb.so.1 + 0xdff6)
                #3  0x00007ead54c2d24a xcb_wait_for_event (libxcb.so.1 + 0x1024a)
                #4  0x00007ead4aceea88 _ZN14QXcbEventQueue3runEv (libQt6XcbQpa.so.6 + 0x68a88)
                #5  0x00007ead561ddd40 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3ddd40)
                #6  0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7138:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5572bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x00007ead5fc00b47 _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6200b47)
                #3  0x00007ead5fc00e60 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x6200e60)
                #4  0x00007ead5fb92196 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6192196)
                #5  0x00007ead5fb48ae9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x6148ae9)
                #6  0x00007ead5fbb1ec4 _ZN4base6Thread3RunEPNS_7RunLoopE (libQt6WebEngineCore.so.6 + 0x61b1ec4)
                #7  0x00007ead5fba422d _ZN4base8internal13ServiceThread3RunEPNS_7RunLoopE (libQt6WebEngineCore.so.6 + 0x61a422d)
                #8  0x00007ead5fbb2548 _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61b2548)
                #9  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #10 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7141:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5569bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007ead5569ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007ead5fbcf72a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x61cf72a)
                #4  0x00007ead5fbfd421 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x61fd421)
                #5  0x00007ead5fb6a08f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x616a08f)
                #6  0x00007ead5fba9921 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x61a9921)
                #7  0x00007ead5fbaa23d _ZN4base8internal12WorkerThread15RunSharedWorkerEv (libQt6WebEngineCore.so.6 + 0x61aa23d)
                #8  0x00007ead5fbaa458 _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61aa458)
                #9  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #10 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7137:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5570f45b wait4 (libc.so.6 + 0x10f45b)
                #2  0x00007ead5fbeed58 _ZNK4base7Process26WaitForExitWithTimeoutImplEiPiNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x61eed58)
                #3  0x00007ead5fbef131 _ZN4base12_GLOBAL__N_116BackgroundReaper10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61ef131)
                #4  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #5  0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #6  0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7149:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5569bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007ead5569ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007ead5fbcf72a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x61cf72a)
                #4  0x00007ead5fbfd421 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x61fd421)
                #5  0x00007ead5fb6a08f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x616a08f)
                #6  0x00007ead5fba9921 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x61a9921)
                #7  0x00007ead5fbaa1dd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x61aa1dd)
                #8  0x00007ead5fbaa3cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61aa3cb)
                #9  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #10 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7140:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5572bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x00007ead5fc00b47 _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6200b47)
                #3  0x00007ead5fc00e60 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x6200e60)
                #4  0x00007ead5fb92196 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6192196)
                #5  0x00007ead5fb48ae9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x6148ae9)
                #6  0x00007ead5fbb239d _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61b239d)
                #7  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #8  0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #9  0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7151:
                #0  0x00007ead675cb8e3 _dl_close_worker (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x28e3)
                #1  0x00007ead675cc66a _dl_close (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x366a)
                #2  0x00007ead675cb489 _dl_catch_exception (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x2489)
                #3  0x00007ead675cb5e9 _dl_catch_error (/nix/store/754mnxiiif3q5jm5qvczm0a0d50bp9zf-glibc-2.44-57/lib/ld-linux-x86-64.so.2 + 0x25e9)
                #4  0x00007ead5569b123 _dlerror_run (libc.so.6 + 0x9b123)
                #5  0x00007ead5569ae43 dlclose@GLIBC_2.2.5 (libc.so.6 + 0x9ae43)
                #6  0x00007ead6136aa07 _ZN5angle23GetPCIDevicesWithLibPCIEPSt6vectorINS_13GPUDeviceInfoESaIS1_EE (libQt6WebEngineCore.so.6 + 0x796aa07)
                #7  0x00007ead613699b4 _ZN5angle13GetSystemInfoEPNS_10SystemInfoE (libQt6WebEngineCore.so.6 + 0x79699b4)
                #8  0x00007ead613ab354 _ZN3gpu24CollectBasicGraphicsInfoEPNS_7GPUInfoE (libQt6WebEngineCore.so.6 + 0x79ab354)
                #9  0x00007ead613adc96 _ZN3gpu24CollectBasicGraphicsInfoEPKN4base11CommandLineEPNS_7GPUInfoE (libQt6WebEngineCore.so.6 + 0x79adc96)
                #10 0x00007ead61e3183e _ZN3gpu7GpuInit19InitializeInProcessEPN4base11CommandLineERKNS_14GpuPreferencesE (libQt6WebEngineCore.so.6 + 0x843183e)
                #11 0x00007ead6204d695 _ZN7content18InProcessGpuThread4InitEv (libQt6WebEngineCore.so.6 + 0x864d695)
                #12 0x00007ead5fbb2555 _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61b2555)
                #13 0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #14 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #15 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7143:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5569bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007ead5569ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007ead5fbcf72a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x61cf72a)
                #4  0x00007ead5fbfd421 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x61fd421)
                #5  0x00007ead5fb6a08f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x616a08f)
                #6  0x00007ead5fba9921 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x61a9921)
                #7  0x00007ead5fbaa1dd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x61aa1dd)
                #8  0x00007ead5fbaa3cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61aa3cb)
                #9  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #10 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7144:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5569bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007ead5569ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007ead5fbcf72a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x61cf72a)
                #4  0x00007ead5fbfd421 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x61fd421)
                #5  0x00007ead5fb6a08f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x616a08f)
                #6  0x00007ead5fb0a8f5 _ZN4base18MessagePumpDefault3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x610a8f5)
                #7  0x00007ead5fb92196 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6192196)
                #8  0x00007ead5fb48ae9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x6148ae9)
                #9  0x00007ead5fbb239d _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61b239d)
                #10 0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #11 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7147:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5569bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007ead5569ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007ead5fbcf72a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x61cf72a)
                #4  0x00007ead5fbfd421 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x61fd421)
                #5  0x00007ead5fb6a08f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x616a08f)
                #6  0x00007ead5fba9921 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x61a9921)
                #7  0x00007ead5fbaa1dd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x61aa1dd)
                #8  0x00007ead5fbaa3cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61aa3cb)
                #9  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #10 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7154:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5569bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007ead5569ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007ead5fbcf72a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x61cf72a)
                #4  0x00007ead5fbfd421 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x61fd421)
                #5  0x00007ead5fb6a08f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x616a08f)
                #6  0x00007ead5fb0a8f5 _ZN4base18MessagePumpDefault3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x610a8f5)
                #7  0x00007ead5fb92196 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6192196)
                #8  0x00007ead5fb48ae9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x6148ae9)
                #9  0x00007ead5fbb239d _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61b239d)
                #10 0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #11 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #12 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7150:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5569bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007ead5569ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007ead5fbcf72a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x61cf72a)
                #4  0x00007ead5fbfd421 _ZN4base13WaitableEvent13TimedWaitImplENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x61fd421)
                #5  0x00007ead5fb6a08f _ZN4base13WaitableEvent9TimedWaitENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x616a08f)
                #6  0x00007ead5fba9921 _ZN4base8internal12WorkerThread9RunWorkerEv (libQt6WebEngineCore.so.6 + 0x61a9921)
                #7  0x00007ead5fbaa1dd _ZN4base8internal12WorkerThread15RunPooledWorkerEv (libQt6WebEngineCore.so.6 + 0x61aa1dd)
                #8  0x00007ead5fbaa3cb _ZN4base8internal12WorkerThread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61aa3cb)
                #9  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #10 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7142:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5572bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x00007ead5fc00b47 _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6200b47)
                #3  0x00007ead5fc00e60 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x6200e60)
                #4  0x00007ead5fb92196 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6192196)
                #5  0x00007ead5fb48ae9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x6148ae9)
                #6  0x00007ead5fbb1ec4 _ZN4base6Thread3RunEPNS_7RunLoopE (libQt6WebEngineCore.so.6 + 0x61b1ec4)
                #7  0x00007ead5db9e6be _ZN7content22BrowserProcessIOThread11IOThreadRunEPN4base7RunLoopE (libQt6WebEngineCore.so.6 + 0x419e6be)
                #8  0x00007ead5fbb2548 _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61b2548)
                #9  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #10 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7152:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5572bfbb epoll_wait (libc.so.6 + 0x12bfbb)
                #2  0x00007ead5fc00b47 _ZN4base16MessagePumpEpoll18WaitForEpollEventsENS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6200b47)
                #3  0x00007ead5fc00e60 _ZN4base16MessagePumpEpoll3RunEPNS_11MessagePump8DelegateE (libQt6WebEngineCore.so.6 + 0x6200e60)
                #4  0x00007ead5fb92196 _ZN4base16sequence_manager8internal35ThreadControllerWithMessagePumpImpl3RunEbNS_9TimeDeltaE (libQt6WebEngineCore.so.6 + 0x6192196)
                #5  0x00007ead5fb48ae9 _ZN4base7RunLoop3RunERKNS_8LocationE (libQt6WebEngineCore.so.6 + 0x6148ae9)
                #6  0x00007ead5fbb1ec4 _ZN4base6Thread3RunEPNS_7RunLoopE (libQt6WebEngineCore.so.6 + 0x61b1ec4)
                #7  0x00007ead61f3b2dc _ZN7content12_GLOBAL__N_113ChildIOThread3RunEPN4base7RunLoopE (libQt6WebEngineCore.so.6 + 0x853b2dc)
                #8  0x00007ead5fbb2548 _ZN4base6Thread10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61b2548)
                #9  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #10 0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #11 0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7128:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5571b885 __poll (libc.so.6 + 0x11b885)
                #2  0x00007ead5e7d90b6 _ZN7content17SandboxIPCHandler3RunEv (libQt6WebEngineCore.so.6 + 0x4dd90b6)
                #3  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #4  0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7148:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5571b885 __poll (libc.so.6 + 0x11b885)
                #2  0x00007ead5fbd5ce4 _ZN4base12_GLOBAL__N_127InotifyReaderThreadDelegate10ThreadMainEv (libQt6WebEngineCore.so.6 + 0x61d5ce4)
                #3  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #4  0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #5  0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                
                Stack trace of thread 7153:
                #0  0x00007ead556a8472 __syscall_cancel_arch (libc.so.6 + 0xa8472)
                #1  0x00007ead5569bf69 __GI___futex_abstimed_wait_cancelable64 (libc.so.6 + 0x9bf69)
                #2  0x00007ead5569ebd4 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9ebd4)
                #3  0x00007ead5fbcf72a _ZN4base17ConditionVariable4WaitEv (libQt6WebEngineCore.so.6 + 0x61cf72a)
                #4  0x00007ead612344ac _ZN2cc27SingleThreadTaskGraphRunner3RunEv (libQt6WebEngineCore.so.6 + 0x78344ac)
                #5  0x00007ead5fbcff19 _ZN4base12_GLOBAL__N_1L10ThreadFuncEPv (libQt6WebEngineCore.so.6 + 0x61cff19)
                #6  0x00007ead5569f751 start_thread (libc.so.6 + 0x9f751)
                #7  0x00007ead5572ba4c __clone3 (libc.so.6 + 0x12ba4c)
                ELF object binary architecture: AMD x86-64

```
