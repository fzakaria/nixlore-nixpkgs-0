From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sddm: Failed to initialize graphics backend for OpenGL radeonsi renoir
Date: Wed, 30 Jul 2025 14:17:39 +0000
Message-ID: <429618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429618
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

unable to start sddm-greeter-qt6 with graphics acceleration. executing startplasma-wayland starts wayland session with software acceleration

### Steps to reproduce

Subscribe to unstable channel
Declare to use unstable mesa and rusticl driver:
```nix
hardware.graphics = {
    enable = true;
    package = unstable.mesa;
    extraPackages = with pkgs; [
    	unstable.mesa.opencl
    	rocmPackages.clr.icd 
      ];
  };

  services.xserver.enable = true;

  services.displayManager.sddm.enable = true;
  services.displayManager.sddm.wayland.enable = true;
  services.desktopManager.plasma6.enable = true;
```


call nixos-rebuild boot --upgrade-all

### Expected behaviour

Fix the package

### Screenshots

_No response_

### Relevant log output

```console
Jul 30 07:34:36 nix sddm-greeter-qt6[1311]: failed to acquire GL context to resolve capabilities, using defaults..
Jul 30 07:34:36 nix sddm-greeter-qt6[1311]: Adding view for "eDP-1" QRect(0,0 1920x1200)
Jul 30 07:34:36 nix sddm-greeter-qt6[1311]: Message received from daemon: Capabilities
Jul 30 07:34:36 nix sddm-greeter-qt6[1311]: Message received from daemon: HostName
Jul 30 07:34:36 nix sddm-greeter-qt6[1311]: QRhiGles2: Failed to create temporary context
Jul 30 07:34:36 nix sddm-greeter-qt6[1311]: QRhiGles2: Failed to create context
Jul 30 07:34:36 nix sddm-greeter-qt6[1311]: Failed to create RHI (backend 2)
Jul 30 07:34:36 nix sddm-greeter-qt6[1311]: Failed to initialize graphics backend for OpenGL.
Jul 30 07:34:36 nix systemd-coredump[1365]: Process 1311 (sddm-greeter-qt) of user 175 terminated abnormally with signal 6/ABRT, processing...
Jul 30 07:34:36 nix systemd[1]: Created slice Slice /system/drkonqi-coredump-processor.
Jul 30 07:34:36 nix systemd[1]: Created slice Slice /system/systemd-coredump.
Jul 30 07:34:36 nix systemd[1]: Started Process Core Dump (PID 1365/UID 0).
Jul 30 07:34:36 nix systemd[1]: Started Pass systemd-coredump journal entries to relevant user for potential DrKonqi handling.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd[1]: Started Pass systemd-coredump journal entries to relevant user for potential DrKonqi handling.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:36 nix systemd-timesyncd[766]: Network configuration changed, trying to establish connection.
Jul 30 07:34:37 nix systemd-coredump[1367]: [🡕] Process 1311 (sddm-greeter-qt) of user 175 dumped core.
                                            
                                            Module /nix/store/8bk2kzrky5nmyb4nb4kj43pvbkr8dhqg-sddm-unwrapped-0.21.0/bin/sddm-greeter-qt6 without build-id.
                                            Module libwebpmux.so.3 without build-id.
                                            Module libwebpdemux.so.2 without build-id.
                                            Module libwebp.so.7 without build-id.
                                            Module libLerc.so.4 without build-id.
                                            Module libtiff.so.6 without build-id.
                                            Module libmng.so.2 without build-id.
                                            Module libjasper.so.7 without build-id.
                                            Module libraw.so.23 without build-id.
                                            Module liblcms2.so.2 without build-id.
                                            Module libbrotlienc.so.1 without build-id.
                                            Module libjxl_cms.so.0.11 without build-id.
                                            Module libjxl_threads.so.0.11 without build-id.
                                            Module libjxl.so.0.11 without build-id.
                                            Module libatomic.so.1 without build-id.
                                            Module libnuma.so.1 without build-id.
                                            Module libde265.so without build-id.
                                            Module libx265.so.215 without build-id.
                                            Module libheif.so.1 without build-id.
                                            Module libdeflate.so.0 without build-id.
                                            Module libImath-3_1.so.29 without build-id.
                                            Module libOpenEXRCore-3_2.so.31 without build-id.
                                            Module libIex-3_2.so.31 without build-id.
                                            Module libIlmThread-3_2.so.31 without build-id.
                                            Module libOpenEXR-3_2.so.31 without build-id.
                                            Module libvmaf.so.3 without build-id.
                                            Module libaom.so.3 without build-id.
                                            Module libdav1d.so.7 without build-id.
                                            Module libsharpyuv.so.0 without build-id.
                                            Module libyuv.so without build-id.
                                            Module libavif.so.16 without build-id.
                                            Module libjpeg.so.62 without build-id.
                                            Module libxcb-randr.so.0 without build-id.
                                            Module libogg.so.0 without build-id.
                                            Module libvorbis.so.0 without build-id.
                                            Module libimobiledevice-glue-1.0.so.0 without build-id.
                                            Module libusbmuxd-2.0.so.7 without build-id.
                                            Module libltdl.so.7 without build-id.
                                            Module libvorbisfile.so.3 without build-id.
                                            Module libplist-2.0.so.4 without build-id.
                                            Module libimobiledevice-1.0.so.6 without build-id.
                                            Module libcanberra.so.0 without build-id.
                                            Module libattr.so.1 without build-id.
                                            Module libacl.so.1 without build-id.
                                            Module libxcb-keysyms.so.1 without build-id.
                                            Module libXfixes.so.3 without build-id.
                                            Module libxcb-res.so.0 without build-id.
                                            Module libxcb-shape.so.0 without build-id.
                                            Module libxcb-render.so.0 without build-id.
                                            Module libxcb-xfixes.so.0 without build-id.
                                            Module libxcb-composite.so.0 without build-id.
                                            Module libxcb-damage.so.0 without build-id.
                                            Module liblzma.so.5 without build-id.
                                            Module libunistring.so.5 without build-id.
                                            Module libselinux.so.1 without build-id.
                                            Module libpsl.so.5 without build-id.
                                            Module libssh2.so.1 without build-id.
                                            Module libidn2.so.0 without build-id.
                                            Module libnghttp2.so.14 without build-id.
                                            Module libduktape.so.207 without build-id.
                                            Module libgomp.so.1 without build-id.
                                            Module libffi.so.8 without build-id.
                                            Module libpxbackend-1.0.so without build-id.
                                            Module libbrotlicommon.so.1 without build-id.
                                            Module libkeyutils.so.1 without build-id.
                                            Module libkrb5support.so.0 without build-id.
                                            Module libcom_err.so.3 without build-id.
                                            Module libk5crypto.so.3 without build-id.
                                            Module libkrb5.so.3 without build-id.
                                            Module libgraphite2.so.3 without build-id.
                                            Module libpcre2-8.so.0 without build-id.
                                            Module libexpat.so.1 without build-id.
                                            Module libbz2.so.1 without build-id.
                                            Module libpcre2-16.so.0 without build-id.
                                            Module libb2.so.1 without build-id.
                                            Module libdouble-conversion.so.3 without build-id.
                                            Module libicudata.so.76 without build-id.
                                            Module libicuuc.so.76 without build-id.
                                            Module libicui18n.so.76 without build-id.
                                            Module libproxy.so.1 without build-id.
                                            Module libzstd.so.1 without build-id.
                                            Module libbrotlidec.so.1 without build-id.
                                            Module libgssapi_krb5.so.2 without build-id.
                                            Module libGLdispatch.so.0 without build-id.
                                            Module libXext.so.6 without build-id.
                                            Module libz.so.1 without build-id.
                                            Module libfreetype.so.6 without build-id.
                                            Module libmd4c.so.0 without build-id.
                                            Module libharfbuzz.so.0 without build-id.
                                            Module libpng16.so.16 without build-id.
                                            Module libX11.so.6 without build-id.
                                            Module libfontconfig.so.1 without build-id.
                                            Module libEGL.so.1 without build-id.
                                            Module libvulkan.so without build-id.
                                            Module libcap.so.2 without build-id.
                                            Module libXdmcp.so.6 without build-id.
                                            Module libXau.so.6 without build-id.
                                            Module libxkbcommon.so.0 without build-id.
                                            Module libgcc_s.so.1 without build-id.
                                            Module libstdc++.so.6 without build-id.
                                            Module libOpenGL.so.0 without build-id.
                                            Module libGLX.so.0 without build-id.
                                            Module libxcb-xkb.so.1 without build-id.
                                            Module libxcb.so.1 without build-id.
                                            Stack trace of thread 1311:
                                            #0  0x00007fb849099d1c __pthread_kill_implementation (libc.so.6 + 0x99d1c)
                                            #1  0x00007fb849041406 raise (libc.so.6 + 0x41406)
                                            #2  0x00007fb84902893a abort (libc.so.6 + 0x2893a)
                                            #3  0x00007fb8498d43c1 _Z6qAbortv (libQt6Core.so.6 + 0xd43c1)
                                            #4  0x00007fb84992a0f9 _ZL10qt_message9QtMsgTypeRK18QMessageLogContextPKcP13__va_list_tag (libQt6Core.so.6 + 0x12a0f9)
                                            #5  0x00007fb8498d5996 _ZNK14QMessageLogger5fatalEPKcz (libQt6Core.so.6 + 0xd5996)
                                            #6  0x00007fb84bbc5c38 _ZN13QSGRenderLoop28handleContextCreationFailureEP12QQuickWindow.cold (libQt6Quick.so.6 + 0x1c5c38)
                                            #7  0x00007fb84bda6472 _ZN22QSGGuiThreadRenderLoop9ensureRhiEP12QQuickWindowRNS_10WindowDataE (libQt6Quick.so.6 + 0x3a6472)
                                            #8  0x00007fb84bda6ae7 _ZN22QSGGuiThreadRenderLoop12renderWindowEP12QQuickWindow (libQt6Quick.so.6 + 0x3a6ae7)
                                            #9  0x00007fb84a66d898 _ZN7QWindow5eventEP6QEvent (libQt6Gui.so.6 + 0x26d898)
                                            #10 0x00007fb8499b63a8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1b63a8)
                                            #11 0x00007fb84a605a45 _ZN22QGuiApplicationPrivate18processExposeEventEPN29QWindowSystemInterfacePrivate11ExposeEventE (libQt6Gui.so.6 + 0x205a45)
                                            #12 0x00007fb84a671d84 _ZN22QWindowSystemInterface22sendWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Gui.so.6 + 0x271d84)
                                            #13 0x00007fb84a671faf _ZN22QWindowSystemInterface23flushWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Gui.so.6 + 0x271faf)
                                            #14 0x00007fb849a2209e _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22209e)
                                            #15 0x00007fb849cd2f9b _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4d2f9b)
                                            #16 0x00007fb8499c4d4b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c4d4b)
                                            #17 0x00007fb8499c001e _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1c001e)
                                            #18 0x0000000000412d3c main (/nix/store/8bk2kzrky5nmyb4nb4kj43pvbkr8dhqg-sddm-unwrapped-0.21.0/bin/sddm-greeter-qt6 + 0x12d3c)
                                            #19 0x00007fb84902a47e __libc_start_call_main (libc.so.6 + 0x2a47e)
                                            #20 0x00007fb84902a539 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a539)
                                            #21 0x00000000004131d5 _start (/nix/store/8bk2kzrky5nmyb4nb4kj43pvbkr8dhqg-sddm-unwrapped-0.21.0/bin/sddm-greeter-qt6 + 0x131d5)
                                            
                                            Stack trace of thread 1345:
                                            #0  0x00007fb84910de4e ppoll (libc.so.6 + 0x10de4e)
                                            #1  0x00007fb849303c4b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63c4b)
                                            #2  0x00007fb84930437c g_main_context_iteration (libglib-2.0.so.0 + 0x6437c)
                                            #3  0x00007fb849cd2f63 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4d2f63)
                                            #4  0x00007fb8499c4d4b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c4d4b)
                                            #5  0x00007fb849ae7a60 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e7a60)
                                            #6  0x00007fb849f648ee _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x428ee)
                                            #7  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #8  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #9  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1357:
                                            #0  0x00007fb8490943ce __futex_abstimed_wait_common (libc.so.6 + 0x943ce)
                                            #1  0x00007fb849097375 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97375)
                                            #2  0x00007fb849b98e15 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x398e15)
                                            #3  0x00007fb849b9593b _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x39593b)
                                            #4  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #5  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #6  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1364:
                                            #0  0x00007fb8490943ce __futex_abstimed_wait_common (libc.so.6 + 0x943ce)
                                            #1  0x00007fb849097375 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97375)
                                            #2  0x00007fb849b98e15 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x398e15)
                                            #3  0x00007fb849b9593b _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x39593b)
                                            #4  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #5  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #6  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1341:
                                            #0  0x00007fb8490943ce __futex_abstimed_wait_common (libc.so.6 + 0x943ce)
                                            #1  0x00007fb849097050 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x97050)
                                            #2  0x00007fb849b98e9b _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x398e9b)
                                            #3  0x00007fb845170919 _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x8f919)
                                            #4  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #5  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #6  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1360:
                                            #0  0x00007fb8490943ce __futex_abstimed_wait_common (libc.so.6 + 0x943ce)
                                            #1  0x00007fb849097375 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97375)
                                            #2  0x00007fb849b98e15 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x398e15)
                                            #3  0x00007fb849b9593b _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x39593b)
                                            #4  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #5  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #6  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1347:
                                            #0  0x00007fb84910de4e ppoll (libc.so.6 + 0x10de4e)
                                            #1  0x00007fb849303c4b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63c4b)
                                            #2  0x00007fb84930437c g_main_context_iteration (libglib-2.0.so.0 + 0x6437c)
                                            #3  0x00007fb849cd2f63 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4d2f63)
                                            #4  0x00007fb8499c4d4b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c4d4b)
                                            #5  0x00007fb849ae7a60 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e7a60)
                                            #6  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #7  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #8  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1363:
                                            #0  0x00007fb8490943ce __futex_abstimed_wait_common (libc.so.6 + 0x943ce)
                                            #1  0x00007fb849097375 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97375)
                                            #2  0x00007fb849b98e15 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x398e15)
                                            #3  0x00007fb849b9593b _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x39593b)
                                            #4  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #5  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #6  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1362:
                                            #0  0x00007fb8490943ce __futex_abstimed_wait_common (libc.so.6 + 0x943ce)
                                            #1  0x00007fb849097375 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97375)
                                            #2  0x00007fb849b98e15 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x398e15)
                                            #3  0x00007fb849b9593b _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x39593b)
                                            #4  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #5  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #6  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1342:
                                            #0  0x00007fb84910d84f __poll (libc.so.6 + 0x10d84f)
                                            #1  0x00007fb84517096b _ZN15QtWaylandClient11EventThread3runEv (libQt6WaylandClient.so.6 + 0x8f96b)
                                            #2  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #3  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #4  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1361:
                                            #0  0x00007fb8490943ce __futex_abstimed_wait_common (libc.so.6 + 0x943ce)
                                            #1  0x00007fb849097375 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97375)
                                            #2  0x00007fb849b98e15 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x398e15)
                                            #3  0x00007fb849b9593b _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x39593b)
                                            #4  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #5  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #6  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1358:
                                            #0  0x00007fb8490943ce __futex_abstimed_wait_common (libc.so.6 + 0x943ce)
                                            #1  0x00007fb849097375 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97375)
                                            #2  0x00007fb849b98e15 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x398e15)
                                            #3  0x00007fb849b9593b _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x39593b)
                                            #4  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #5  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #6  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1356:
                                            #0  0x00007fb84910de4e ppoll (libc.so.6 + 0x10de4e)
                                            #1  0x00007fb849303c4b g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x63c4b)
                                            #2  0x00007fb84930437c g_main_context_iteration (libglib-2.0.so.0 + 0x6437c)
                                            #3  0x00007fb849cd2f63 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4d2f63)
                                            #4  0x00007fb8499c4d4b _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1c4d4b)
                                            #5  0x00007fb849ae7a60 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2e7a60)
                                            #6  0x00007fb84be4fbea _ZN18QQuickPixmapReader3runEv (libQt6Quick.so.6 + 0x44fbea)
                                            #7  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #8  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #9  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            
                                            Stack trace of thread 1359:
                                            #0  0x00007fb8490943ce __futex_abstimed_wait_common (libc.so.6 + 0x943ce)
                                            #1  0x00007fb849097375 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x97375)
                                            #2  0x00007fb849b98e15 _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x398e15)
                                            #3  0x00007fb849b9593b _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x39593b)
                                            #4  0x00007fb849b8abf3 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x38abf3)
                                            #5  0x00007fb849097ea3 start_thread (libc.so.6 + 0x97ea3)
                                            #6  0x00007fb84911bdfc __clone3 (libc.so.6 + 0x11bdfc)
                                            ELF object binary architecture: AMD x86-64
Jul 30 07:34:37 nix systemd[1]: systemd-coredump@0-1365-0.service: Deactivated successfully.
Jul 30 07:34:37 nix systemd[1]: systemd-coredump@0-1365-0.service: Consumed 468ms CPU time, 168.4M memory peak, 2.5M read from disk, 12.8M written to disk.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.7-zen1, NixOS, 25.05 (Warbler), 25.05.807209.1f08a4df998e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixos-25.05, unstable"`
 - nixpkgs: `/nix/store/cgfhd6dvaml5h4863wybi63ryp6mwy2f-nixos-25.05/nixos`

### Notify maintainers

@abbradar @ttuegel @K900
@K900 @vcunat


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
GitHub: https://github.com/NixOS/nixpkgs/issues/429618
