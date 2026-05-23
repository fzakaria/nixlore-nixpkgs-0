From: "behrangsa" <behrangsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox: Core Dump
Date: Sat, 23 May 2026 21:12:17 +0000
Message-ID: <523466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523466
X-GitHub-Login: behrangsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Describe the bug

Just installed VirtualBox:

```
  virtualisation.virtualbox = {
    host = {
      enable = true;
      enableExtensionPack = true;
    };

    guest = {
      enable = true;
    };
  };
```

It crashes when I want to choose an ISO file.

Might be related to https://github.com/NixOS/nixpkgs/issues/77460, but I am using Gnome/Wayland.

### Steps to reproduce

1. Install VirtualBox with the given settings (for some reason on my system `sudo nixos-rebuild switch --upgrade-all` compiled it locally)
2. Try to select an ISO file

### Expected behaviour

The ability to choose an ISO file

### Screenshots

_No response_

### Relevant log output

```console
May 23 22:04:10 nixos systemd[1016]: Started Application launched by gnome-shell.
May 23 22:04:10 nixos virtualbox.desktop[6945]: Qt WARNING: QObject::disconnect: wildcard call disconnects from destroyed signal of UIInvisibleWindow::unnamed
May 23 22:04:17 nixos org.gnome.Characters[6720]: JS LOG: Characters Application exiting
May 23 22:04:25 nixos VirtualBox[6945]: Settings schema 'org.gtk.Settings.FileChooser' is not installed
May 23 22:04:25 nixos kernel: traps: .VirtualBox-wra[6945] trap int3 ip:7db2e2d0e16f sp:7ffc7ecec4c0 error:0 in libglib-2.0.so.0.8600.3[6f16f,7db2e2cc2000+aa000]
May 23 22:04:25 nixos systemd-coredump[7029]: Process 6945 (.VirtualBox-wra) of user 1000 terminated abnormally with signal 5/TRAP, processing...
May 23 22:04:25 nixos systemd[1]: Started Process Core Dump (PID 7029/UID 0).
May 23 22:04:25 nixos systemd-timesyncd[523]: Contacted time server 139.162.242.115:123 (2.nixos.pool.ntp.org).
May 23 22:04:25 nixos systemd-timesyncd[523]: Contacted time server 139.162.242.115:123 (2.nixos.pool.ntp.org).
May 23 22:04:26 nixos systemd-coredump[7030]: [🡕] Process 6945 (.VirtualBox-wra) of user 1000 dumped core.

                                              Module /nix/store/fykc1rj6hi1nkgk73yh3qznb67dj4n68-virtualbox-7.2.4/libexec/virtualbox/VirtualBox without build-id.
                                              Module libibus-1.0.so.5 without build-id.
                                              Module im-ibus.so without build-id.
                                              Module libdav1d.so.7 without build-id.
                                              Module librsvg-2.so.2 without build-id.
                                              Module libpixbufloader_svg.so without build-id.
                                              Module VBoxSVCM.so without build-id.
                                              Module libvpx.so.12 without build-id.
                                              Module VBoxC.so without build-id.
                                              Module VBoxXPCOMIPCC.so without build-id.
                                              Module VBoxVMM.so without build-id.
                                              Module VBoxDDU.so without build-id.
                                              Module libdatrie.so.1 without build-id.
                                              Module libjson-glib-1.0.so.0 without build-id.
                                              Module libffi.so.8 without build-id.
                                              Module libselinux.so.1 without build-id.
                                              Module libjpeg.so.62 without build-id.
                                              Module libXrender.so.1 without build-id.
                                              Module libthai.so.0 without build-id.
                                              Module libXinerama.so.1 without build-id.
                                              Module libXrandr.so.2 without build-id.
                                              Module libXcomposite.so.1 without build-id.
                                              Module libXdamage.so.1 without build-id.
                                              Module libXcursor.so.1 without build-id.
                                              Module libXfixes.so.3 without build-id.
                                              Module libtinysparql-3.0.so.0 without build-id.
                                              Module libXi.so.6 without build-id.
                                              Module libepoxy.so.0 without build-id.
                                              Module libfribidi.so.0 without build-id.
                                              Module libpangoft2-1.0.so.0 without build-id.
                                              Module libpango-1.0.so.0 without build-id.
                                              Module libpangocairo-1.0.so.0 without build-id.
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
                                              Module libkeyutils.so.1 without build-id.
                                              Module libkrb5support.so.0 without build-id.
                                              Module libcom_err.so.3 without build-id.
                                              Module libk5crypto.so.3 without build-id.
                                              Module libkrb5.so.3 without build-id.
                                              Module libunistring.so.5 without build-id.
                                              Module libXdmcp.so.6 without build-id.
                                              Module libXau.so.6 without build-id.
                                              Module libbrotlicommon.so.1 without build-id.
                                              Module libgssapi_krb5.so.2 without build-id.
                                              Module libpsl.so.5 without build-id.
                                              Module libssh2.so.1 without build-id.
                                              Module libidn2.so.0 without build-id.
                                              Module libnghttp2.so.14 without build-id.
                                              Module libngtcp2.so.16 without build-id.
                                              Module libngtcp2_crypto_ossl.so.0 without build-id.
                                              Module libnghttp3.so.9 without build-id.
                                              Module libgraphite2.so.3 without build-id.
                                              Module libXext.so.6 without build-id.
                                              Module libexpat.so.1 without build-id.
                                              Module libbrotlidec.so.1 without build-id.
                                              Module libbz2.so.1 without build-id.
                                              Module libGLdispatch.so.0 without build-id.
                                              Module libgomp.so.1 without build-id.
                                              Module libcap.so.2 without build-id.
                                              Module libpcre2-8.so.0 without build-id.
                                              Module libxcb.so.1 without build-id.
                                              Module liblzma.so.5 without build-id.
                                              Module libxml2.so.16 without build-id.
                                              Module libfreetype.so.6 without build-id.
                                              Module libmd4c.so.0 without build-id.
                                              Module libharfbuzz.so.0 without build-id.
                                              Module libpng16.so.16 without build-id.
                                              Module libOpenGL.so.0 without build-id.
                                              Module libGLX.so.0 without build-id.
                                              Module libxkbcommon.so.0 without build-id.
                                              Module libfontconfig.so.1 without build-id.
                                              Module libEGL.so.1 without build-id.
                                              Module libvulkan.so without build-id.
                                              Module libzstd.so.1 without build-id.
                                              Module libpcre2-16.so.0 without build-id.
                                              Module libb2.so.1 without build-id.
                                              Module libdouble-conversion.so.3 without build-id.
                                              Module libz.so.1 without build-id.
                                              Module libicudata.so.76 without build-id.
                                              Module libicuuc.so.76 without build-id.
                                              Module libicui18n.so.76 without build-id.
                                              Module libgcc_s.so.1 without build-id.
                                              Module VBoxKeyboard.so without build-id.
                                              Module libstdc++.so.6 without build-id.
                                              Module VBoxXPCOM.so without build-id.
                                              Module libX11.so.6 without build-id.
                                              Module VBoxRT.so without build-id.
                                              Module UICommon.so without build-id.
                                              Stack trace of thread 6945:
                                              #0  0x00007db2e2d0e16f g_log_structured_array (libglib-2.0.so.0 + 0x6f16f)
                                              #1  0x00007db2e2d0e657 g_log_default_handler (libglib-2.0.so.0 + 0x6f657)
                                              #2  0x00007db2e2d0e8fc g_logv (libglib-2.0.so.0 + 0x6f8fc)
                                              #3  0x00007db2e2d0ec6f g_log (libglib-2.0.so.0 + 0x6fc6f)
                                              #4  0x00007db2cad18155 g_settings_set_property (libgio-2.0.so.0 + 0x118155)
                                              #5  0x00007db2d02335b9 object_set_property (libgobject-2.0.so.0 + 0x1d5b9)
                                              #6  0x00007db2d0235f48 g_object_new_internal.part.0 (libgobject-2.0.so.0 + 0x1ff48)
                                              #7  0x00007db2d02380fb g_object_new_valist (libgobject-2.0.so.0 + 0x220fb)
                                              #8  0x00007db2d023847b g_object_new (libgobject-2.0.so.0 + 0x2247b)
                                              #9  0x00007db2cb32fb54 _gtk_file_chooser_get_settings_for_widget (libgtk-3.so.0 + 0x32fb54)
                                              #10 0x00007db2cb331810 gtk_file_chooser_widget_get_default_size (libgtk-3.so.0 + 0x331810)
                                              #11 0x00007db2cb32a9f9 file_chooser_widget_default_size_changed (libgtk-3.so.0 + 0x32a9f9)
                                              #12 0x00007db2d022e49e g_closure_invoke (libgobject-2.0.so.0 + 0x1849e)
                                              #13 0x00007db2d0243e1b signal_emit_unlocked_R.isra.0 (libgobject-2.0.so.0 + 0x2de1b)
                                              #14 0x00007db2d024595a signal_emit_valist_unlocked (libgobject-2.0.so.0 + 0x2f95a)
                                              #15 0x00007db2d024baf7 g_signal_emit_by_name (libgobject-2.0.so.0 + 0x35af7)
                                              #16 0x00007db2d02335b9 object_set_property (libgobject-2.0.so.0 + 0x1d5b9)
                                              #17 0x00007db2d0238602 g_object_setv (libgobject-2.0.so.0 + 0x22602)
                                              #18 0x00007db2d02398fd g_object_set_property (libgobject-2.0.so.0 + 0x238fd)
                                              #19 0x00007db2d02335b9 object_set_property (libgobject-2.0.so.0 + 0x1d5b9)
                                              #20 0x00007db2d0238a75 g_object_set_valist (libgobject-2.0.so.0 + 0x22a75)
                                              #21 0x00007db2d0239777 g_object_set (libgobject-2.0.so.0 + 0x23777)
                                              #22 0x00007db2d05dc28e _ZNK10QGtk3Theme26createPlatformDialogHelperEN14QPlatformTheme10DialogTypeE (libqgtk3.so + 0x1728e)
                                              #23 0x00007db2debae8f8 _ZNK22QXdgDesktopPortalTheme26createPlatformDialogHelperEN14QPlatformTheme10DialogTypeE (libqxdgdesktopportal.so + 0x188f8)
                                              #24 0x00007db2e3a65ee5 _ZNK14QDialogPrivate14platformHelperEv (libQt6Widgets.so.6 + 0x465ee5)
                                              #25 0x00007db2e3a81c17 _ZN18QFileDialogPrivate4initERK15QFileDialogArgs (libQt6Widgets.so.6 + 0x481c17)
                                              #26 0x00007db2e3a82801 _ZN11QFileDialogC1ERK15QFileDialogArgs (libQt6Widgets.so.6 + 0x482801)
                                              #27 0x00007db2e3a828fc _ZN11QFileDialog14getOpenFileUrlEP7QWidgetRK7QStringRK4QUrlS4_PS2_6QFlagsINS_6OptionEERK5QListIS2_E (libQt6Widgets.so.6 + 0x4828fc)
                                              #28 0x00007db2e3a82d0c _ZN11QFileDialog15getOpenFileNameEP7QWidgetRK7QStringS4_S4_PS2_6QFlagsINS_6OptionEE (libQt6Widgets.so.6 + 0x482d0c)
                                              #29 0x00007db2e56bc0d1 _ZN12QIFileDialog16getOpenFileNamesERK7QStringS2_P7QWidgetS2_PS0_bb (UICommon.so + 0x2bc0d1)
                                              #30 0x00007db2e56bc2c4 _ZN12QIFileDialog15getOpenFileNameERK7QStringS2_P7QWidgetS2_PS0_b (UICommon.so + 0x2bc2c4)
                                              #31 0x00007db2e59e147b _ZN18UIFilePathSelector10selectPathEv (UICommon.so + 0x5e147b)
                                              #32 0x00007db2e59e17b5 _ZN18UIFilePathSelector11onActivatedEi (UICommon.so + 0x5e17b5)
                                              #33 0x00007db2e4e2cad1 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22cad1)
                                              #34 0x00007db2e39127d3 _ZN9QComboBox9activatedEi (libQt6Widgets.so.6 + 0x3127d3)
                                              #35 0x00007db2e391622b _ZN16QComboBoxPrivate13emitActivatedERK11QModelIndex (libQt6Widgets.so.6 + 0x31622b)
                                              #36 0x00007db2e391ec26 _ZN16QComboBoxPrivate12itemSelectedERK11QModelIndex (libQt6Widgets.so.6 + 0x31ec26)
                                              #37 0x00007db2e4e2cad1 _Z10doActivateILb0EEvP7QObjectiPPv (libQt6Core.so.6 + 0x22cad1)
                                              #38 0x00007db2e3912979 _ZN25QComboBoxPrivateContainer12itemSelectedERK11QModelIndex (libQt6Widgets.so.6 + 0x312979)
                                              #39 0x00007db2e3913d11 _ZN25QComboBoxPrivateContainer11eventFilterEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x313d11)
                                              #40 0x00007db2e4dbdf4e _ZN23QCoreApplicationPrivate29sendThroughObjectEventFiltersEP7QObjectP6QEvent (libQt6Core.so.6 + 0x1bdf4e)
                                              #41 0x00007db2e37a4c8d _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a4c8d)
                                              #42 0x00007db2e37af9b0 _ZN12QApplication6notifyEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1af9b0)
                                              #43 0x00007db2e4dbe208 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1be208)
                                              #44 0x00007db2e37ae2b9 _ZN19QApplicationPrivate14sendMouseEventEP7QWidgetP11QMouseEventS1_S1_PS1_R8QPointerIS0_Ebb (libQt6Widgets.so.6 + 0x1ae2b9)
                                              #45 0x00007db2e3828da2 _ZN13QWidgetWindow16handleMouseEventEP11QMouseEvent (libQt6Widgets.so.6 + 0x228da2)
                                              #46 0x00007db2e382b750 _ZN13QWidgetWindow5eventEP6QEvent (libQt6Widgets.so.6 + 0x22b750)
                                              #47 0x00007db2e37a4c9d _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a4c9d)
                                              #48 0x00007db2e4dbe208 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1be208)
                                              #49 0x00007db2e420cc4b _ZN22QGuiApplicationPrivate17processMouseEventEPN29QWindowSystemInterfacePrivate10MouseEventE (libQt6Gui.so.6 + 0x20cc4b)
                                              #50 0x00007db2e427cda4 _ZN22QWindowSystemInterface22sendWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Gui.so.6 + 0x27cda4)
                                              #51 0x00007db2decf3d16 _ZL17xcbSourceDispatchP8_GSourcePFiPvES1_ (libQt6XcbQpa.so.6 + 0x65d16)
                                              #52 0x00007db2e2d01a2d g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62a2d)
                                              #53 0x00007db2e2d04eb8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65eb8)
                                              #54 0x00007db2e2d0574f g_main_context_iteration (libglib-2.0.so.0 + 0x6674f)
                                              #55 0x00007db2e50fc293 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4fc293)
                                              #56 0x00007db2e4dcc3b3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cc3b3)
                                              #57 0x00007db2e4dc7421 _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1c7421)
                                              #58 0x000056787a28efa2 TrustedMain (/nix/store/fykc1rj6hi1nkgk73yh3qznb67dj4n68-virtualbox-7.2.4/libexec/virtualbox/VirtualBox + 0xc0fa2)
                                              #59 0x000056787a289971 main (/nix/store/fykc1rj6hi1nkgk73yh3qznb67dj4n68-virtualbox-7.2.4/libexec/virtualbox/VirtualBox + 0xbb971)
                                              #60 0x00007db2e2a2a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                              #61 0x00007db2e2a2a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                              #62 0x000056787a28e1c5 _start (/nix/store/fykc1rj6hi1nkgk73yh3qznb67dj4n68-virtualbox-7.2.4/libexec/virtualbox/VirtualBox + 0xc01c5)

                                              Stack trace of thread 6989:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                              #2  0x00007db2e3482ff8 _ZL24rtSemEventPosixWaitTimedP18RTSEMEVENTINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x282ff8)
                                              #3  0x00007db2bb30c886 _ZN14ListenerRecord7dequeueEPP6IEventiRN4util12AutoLockBaseE (VBoxC.so + 0x10c886)
                                              #4  0x00007db2bb30cadc _ZN11EventSource8getEventERK6ComPtrI14IEventListenerEiRS0_I6IEventE (VBoxC.so + 0x10cadc)
                                              #5  0x00007db2bb49ef2d _ZN15EventSourceWrap8GetEventEP14IEventListeneriPP6IEvent (VBoxC.so + 0x29ef2d)
                                              #6  0x00007db2e5aaefc8 _ZN12CEventSource8GetEventERK14CEventListeneri (UICommon.so + 0x6aefc8)
                                              #7  0x00007db2e57b63fe _ZN26UIMainEventListeningThread3runEv (UICommon.so + 0x3b63fe)
                                              #8  0x00007db2e4fa96d8 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a96d8)
                                              #9  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #10 0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6991:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                              #2  0x00007db2e724fb6c VBoxNsprPR_Wait (VBoxXPCOM.so + 0x83b6c)
                                              #3  0x00007db2c82ae64c _ZL10WaitTargetRK4nsIDjPP6IPCMSGPFjPvP13ipcTargetDataPKS2_ES5_ (VBoxXPCOMIPCC.so + 0xc64c)
                                              #4  0x00007db2c82afe88 _Z15IPC_WaitMessagejRK4nsIDP19ipcIMessageObserverS3_j (VBoxXPCOMIPCC.so + 0xde88)
                                              #5  0x00007db2c82b7cf1 _ZN12DConnectStub10CallMethodEtPK15nsXPTMethodInfoP17nsXPTCMiniVariant (VBoxXPCOMIPCC.so + 0x15cf1)
                                              #6  0x00007db2e724bb29 PrepareAndDispatch (VBoxXPCOM.so + 0x7fb29)
                                              #7  0x00007db2e724b01b SharedStub (VBoxXPCOM.so + 0x7f01b)
                                              #8  0x00007db2e5aaefc8 _ZN12CEventSource8GetEventERK14CEventListeneri (UICommon.so + 0x6aefc8)
                                              #9  0x00007db2e57b63fe _ZN26UIMainEventListeningThread3runEv (UICommon.so + 0x3b63fe)
                                              #10 0x00007db2e4fa96d8 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a96d8)
                                              #11 0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #12 0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6950:
                                              #0  0x00007db2e2b208bd syscall (libc.so.6 + 0x1208bd)
                                              #1  0x00007db2e2d38169 g_cond_wait (libglib-2.0.so.0 + 0x99169)
                                              #2  0x00007db2e2cc8cab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29cab)
                                              #3  0x00007db2e2cc91a8 g_async_queue_pop (libglib-2.0.so.0 + 0x2a1a8)
                                              #4  0x00007db2d0201935 fc_thread_func (libpangoft2-1.0.so.0 + 0xe935)
                                              #5  0x00007db2e2d388dd g_thread_proxy (libglib-2.0.so.0 + 0x998dd)
                                              #6  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #7  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6993:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                              #2  0x00007db2e4fb214e _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b214e)
                                              #3  0x00007db2e4efc56d _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2fc56d)
                                              #4  0x00007db2e4fa96d8 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a96d8)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6996:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                              #2  0x00007db2e34839b8 _ZL29rtSemEventMultiPosixWaitTimedP23RTSEMEVENTMULTIINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x2839b8)
                                              #3  0x00007db2e33c0d43 RTThreadUserWait (VBoxRT.so + 0x1c0d43)
                                              #4  0x00007db2e33bba3b _ZL19rtReqPoolThreadProcP11RTTHREADINTPv (VBoxRT.so + 0x1bba3b)
                                              #5  0x00007db2e33c055c rtThreadMain (VBoxRT.so + 0x1c055c)
                                              #6  0x00007db2e3480fcd _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x280fcd)
                                              #7  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #8  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6980:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                              #2  0x00007db2e3482ff8 _ZL24rtSemEventPosixWaitTimedP18RTSEMEVENTINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x282ff8)
                                              #3  0x00007db2bb3c878d _ZN16VirtualBoxClient16SVCWatcherThreadEP11RTTHREADINTPv (VBoxC.so + 0x1c878d)
                                              #4  0x00007db2e33c055c rtThreadMain (VBoxRT.so + 0x1c055c)
                                              #5  0x00007db2e3480fcd _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x280fcd)
                                              #6  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #7  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6997:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                              #2  0x00007db2e34839b8 _ZL29rtSemEventMultiPosixWaitTimedP23RTSEMEVENTMULTIINTERNALjmPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x2839b8)
                                              #3  0x00007db2e33c0d43 RTThreadUserWait (VBoxRT.so + 0x1c0d43)
                                              #4  0x00007db2e33bba3b _ZL19rtReqPoolThreadProcP11RTTHREADINTPv (VBoxRT.so + 0x1bba3b)
                                              #5  0x00007db2e33c055c rtThreadMain (VBoxRT.so + 0x1c055c)
                                              #6  0x00007db2e3480fcd _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x280fcd)
                                              #7  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #8  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6994:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                              #2  0x00007db2e4fb214e _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b214e)
                                              #3  0x00007db2e4efc56d _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2fc56d)
                                              #4  0x00007db2e4fa96d8 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a96d8)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6995:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                              #2  0x00007db2e4fb214e _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b214e)
                                              #3  0x00007db2e4efc56d _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2fc56d)
                                              #4  0x00007db2e4fa96d8 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a96d8)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6949:
                                              #0  0x00007db2e2b1443d __poll (libc.so.6 + 0x11443d)
                                              #1  0x00007db2e2079de2 _xcb_conn_wait (libxcb.so.1 + 0xdde2)
                                              #2  0x00007db2e207bfea xcb_wait_for_event (libxcb.so.1 + 0xffea)
                                              #3  0x00007db2decf48c8 _ZN14QXcbEventQueue3runEv (libQt6XcbQpa.so.6 + 0x668c8)
                                              #4  0x00007db2e4fa96d8 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a96d8)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 7026:
                                              #0  0x00007db2e2b208bd syscall (libc.so.6 + 0x1208bd)
                                              #1  0x00007db2e2d38650 g_cond_wait_until (libglib-2.0.so.0 + 0x99650)
                                              #2  0x00007db2e2cc8c6b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29c6b)
                                              #3  0x00007db2e2d3914a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9a14a)
                                              #4  0x00007db2e2d388dd g_thread_proxy (libglib-2.0.so.0 + 0x998dd)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6948:
                                              #0  0x00007db2e2b14a10 ppoll (libc.so.6 + 0x114a10)
                                              #1  0x00007db2e2d04fa8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65fa8)
                                              #2  0x00007db2e2d0574f g_main_context_iteration (libglib-2.0.so.0 + 0x6674f)
                                              #3  0x00007db2e50fc293 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4fc293)
                                              #4  0x00007db2e4dcc3b3 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cc3b3)
                                              #5  0x00007db2e4ef7e29 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2f7e29)
                                              #6  0x00007db2e5361581 _ZN22QDBusConnectionManager3runEv (libQt6DBus.so.6 + 0x45581)
                                              #7  0x00007db2e4fa96d8 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a96d8)
                                              #8  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #9  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6953:
                                              #0  0x00007db2e2b14a10 ppoll (libc.so.6 + 0x114a10)
                                              #1  0x00007db2e2d04fa8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65fa8)
                                              #2  0x00007db2e2d059a7 g_main_loop_run (libglib-2.0.so.0 + 0x669a7)
                                              #3  0x00007db2cad4180e gdbus_shared_thread_func (libgio-2.0.so.0 + 0x14180e)
                                              #4  0x00007db2e2d388dd g_thread_proxy (libglib-2.0.so.0 + 0x998dd)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6990:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                              #2  0x00007db2e724fb6c VBoxNsprPR_Wait (VBoxXPCOM.so + 0x83b6c)
                                              #3  0x00007db2c82ae64c _ZL10WaitTargetRK4nsIDjPP6IPCMSGPFjPvP13ipcTargetDataPKS2_ES5_ (VBoxXPCOMIPCC.so + 0xc64c)
                                              #4  0x00007db2c82afe88 _Z15IPC_WaitMessagejRK4nsIDP19ipcIMessageObserverS3_j (VBoxXPCOMIPCC.so + 0xde88)
                                              #5  0x00007db2c82b7cf1 _ZN12DConnectStub10CallMethodEtPK15nsXPTMethodInfoP17nsXPTCMiniVariant (VBoxXPCOMIPCC.so + 0x15cf1)
                                              #6  0x00007db2e724bb29 PrepareAndDispatch (VBoxXPCOM.so + 0x7fb29)
                                              #7  0x00007db2e724b01b SharedStub (VBoxXPCOM.so + 0x7f01b)
                                              #8  0x00007db2e5aaefc8 _ZN12CEventSource8GetEventERK14CEventListeneri (UICommon.so + 0x6aefc8)
                                              #9  0x00007db2e57b63fe _ZN26UIMainEventListeningThread3runEv (UICommon.so + 0x3b63fe)
                                              #10 0x00007db2e4fa96d8 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a96d8)
                                              #11 0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #12 0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 7027:
                                              #0  0x00007db2e2b208bd syscall (libc.so.6 + 0x1208bd)
                                              #1  0x00007db2e2d38650 g_cond_wait_until (libglib-2.0.so.0 + 0x99650)
                                              #2  0x00007db2e2cc8c6b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29c6b)
                                              #3  0x00007db2e2d3914a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9a14a)
                                              #4  0x00007db2e2d388dd g_thread_proxy (libglib-2.0.so.0 + 0x998dd)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6992:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a9a031 pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x9a031)
                                              #2  0x00007db2e4fb214e _ZN14QWaitCondition4waitEP6QMutex14QDeadlineTimer (libQt6Core.so.6 + 0x3b214e)
                                              #3  0x00007db2e4efc56d _ZN17QThreadPoolThread3runEv (libQt6Core.so.6 + 0x2fc56d)
                                              #4  0x00007db2e4fa96d8 _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a96d8)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 7025:
                                              #0  0x00007db2e2b208bd syscall (libc.so.6 + 0x1208bd)
                                              #1  0x00007db2e2d38650 g_cond_wait_until (libglib-2.0.so.0 + 0x99650)
                                              #2  0x00007db2e2cc8c6b g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29c6b)
                                              #3  0x00007db2e2d3914a g_thread_pool_thread_proxy (libglib-2.0.so.0 + 0x9a14a)
                                              #4  0x00007db2e2d388dd g_thread_proxy (libglib-2.0.so.0 + 0x998dd)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6952:
                                              #0  0x00007db2e2b14a10 ppoll (libc.so.6 + 0x114a10)
                                              #1  0x00007db2e2d04fa8 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65fa8)
                                              #2  0x00007db2e2d0574f g_main_context_iteration (libglib-2.0.so.0 + 0x6674f)
                                              #3  0x00007db2e2d057a1 glib_worker_main (libglib-2.0.so.0 + 0x667a1)
                                              #4  0x00007db2e2d388dd g_thread_proxy (libglib-2.0.so.0 + 0x998dd)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6962:
                                              #0  0x00007db2e2a97389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                              #1  0x00007db2e2a99e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                              #2  0x00007db2e3482e12 _ZL29rtSemEventPosixWaitIndefiniteP18RTSEMEVENTINTERNALjPK15RTLOCKVALSRCPOS.isra.0 (VBoxRT.so + 0x282e12)
                                              #3  0x00007db2e33bd521 RTReqQueueProcess (VBoxRT.so + 0x1bd521)
                                              #4  0x00007db2e3480e7e _ZL32rtThreadPosixPriorityProxyThreadP11RTTHREADINTPv (VBoxRT.so + 0x280e7e)
                                              #5  0x00007db2e33c055c rtThreadMain (VBoxRT.so + 0x1c055c)
                                              #6  0x00007db2e3480fcd _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x280fcd)
                                              #7  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #8  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6963:
                                              #0  0x00007db2e2b1443d __poll (libc.so.6 + 0x11443d)
                                              #1  0x00007db2e342d255 _ZL20rtPollNoResumeWorkerP17RTPOLLSETINTERNALmjPjS1_.isra.0 (VBoxRT.so + 0x22d255)
                                              #2  0x00007db2e342d3f1 RTPoll (VBoxRT.so + 0x22d3f1)
                                              #3  0x00007db2c82bb656 _ZL13ipcConnThreadP11RTTHREADINTPv (VBoxXPCOMIPCC.so + 0x19656)
                                              #4  0x00007db2e33c055c rtThreadMain (VBoxRT.so + 0x1c055c)
                                              #5  0x00007db2e3480fcd _ZL18rtThreadNativeMainPv (VBoxRT.so + 0x280fcd)
                                              #6  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #7  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)

                                              Stack trace of thread 6951:
                                              #0  0x00007db2e2b208bd syscall (libc.so.6 + 0x1208bd)
                                              #1  0x00007db2e2d38169 g_cond_wait (libglib-2.0.so.0 + 0x99169)
                                              #2  0x00007db2e2cc8cab g_async_queue_pop_intern_unlocked (libglib-2.0.so.0 + 0x29cab)
                                              #3  0x00007db2e2d38bcf g_thread_pool_spawn_thread (libglib-2.0.so.0 + 0x99bcf)
                                              #4  0x00007db2e2d388dd g_thread_proxy (libglib-2.0.so.0 + 0x998dd)
                                              #5  0x00007db2e2a9a97a start_thread (libc.so.6 + 0x9a97a)
                                              #6  0x00007db2e2b22d2c __clone3 (libc.so.6 + 0x122d2c)
                                              ELF object binary architecture: AMD x86-64
May 23 22:04:26 nixos systemd[1]: systemd-coredump@5-8194-7029_7329-0.service: Deactivated successfully.
May 23 22:04:26 nixos systemd[1]: systemd-coredump@5-8194-7029_7329-0.service: Consumed 558ms CPU time, 235.7M memory peak, 9.2M written to disk.
May 23 22:04:31 nixos systemd[1016]: app-gnome-virtualbox-6945.scope: Consumed 1.949s CPU time, 82.6M memory peak.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.90, NixOS, 25.11 (Xantusia), 25.11.11112.687f05a9184c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11, nixos-unstable"`
 - nixpkgs: `/nix/store/6b0lbi34dkg4nrxza7ycppr037w7yi6w-nixos-25.11/nixos`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/523466
