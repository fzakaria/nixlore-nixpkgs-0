From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crash when exporting: Error std::bad_alloc sending event 3 to object file
Date: Mon, 26 Jan 2026 15:06:27 +0000
Message-ID: <483990.c3800064118@nixpkgs.nixlore.dev>
In-Reply-To: <483990@nixpkgs.nixlore.dev>
References: <483990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483990#issuecomment-3800064118
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah maybe there is something wrong about qt file dialog in your desktop environment.

Weird, I don't do anything fancy, just KDE plasma 6 with wayland…

> Also as Dmitry mentioned in the upstream ticket, if you can get a stacktrace it would be helpful (maybe through coredumpctl).

So for now with a stupid `coredumpctl` after running krita from nixpkgs master (via `nix run github:nixos/nixpkgs#krita`) that also crashes similarly when simply opening a file, I got:
```
❯ coredumpctl dump /nix/store/vpalr546jpq0lmhqn6qdb3lk4fi853di-krita-unwrapped-5.2.14/bin/.krita-wrapped
           PID: 99837 (.krita-wrapped)
           UID: 1000 (leo)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2026-01-26 15:55:50 CET (5min ago)
  Command Line: /nix/store/z2b4530m0y9bkd4kfzivzginfwj7rszn-krita-5.2.14/bin/krita
    Executable: /nix/store/vpalr546jpq0lmhqn6qdb3lk4fi853di-krita-unwrapped-5.2.14/bin/.krita-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-emacs@db7577030fcc4df3b57442f3c135cc00.service
          Unit: user@1000.service
     User Unit: app-emacs@db7577030fcc4df3b57442f3c135cc00.service
         Slice: user-1000.slice
     Owner UID: 1000 (leo)
       Boot ID: 703c7c80e6e1411ba2772574420c6304
    Machine ID: e3a17227ad72425c940062028394154b
      Hostname: bestosprec
       Storage: /var/lib/systemd/coredump/core.\x2ekrita-wrapped.1000.703c7c80e6e1411ba2772574420c6304.99837.1769439350000000.zst (present)
  Size on Disk: 69M
       Message: Process 99837 (.krita-wrapped) of user 1000 dumped core.
                
                Module /nix/store/vpalr546jpq0lmhqn6qdb3lk4fi853di-krita-unwrapped-5.2.14/bin/.krita-wrapped without build-id.
                Module QtWidgets.abi3.so without build-id.
                Module QtXml.abi3.so without build-id.
                Module QtGui.abi3.so without build-id.
                Module QtCore.abi3.so without build-id.
                Module sip.cpython-313-x86_64-linux-gnu.so without build-id.
                Module krita.so without build-id.
                Module libkritalibkis.so.19 without build-id.
                Module kritapykrita.so without build-id.
                Module kritawaveletdecompose.so without build-id.
                Module kritashearimage.so without build-id.
                Module kritaseparatechannels.so without build-id.
                Module kritasamplescreencolor.so without build-id.
                Module kritarotateimage.so without build-id.
                Module kritaresourcemanager.so without build-id.
                Module libkritaqmicinterface.so.19 without build-id.
                Module kritaqmic.so without build-id.
                Module kritaoffsetimage.so without build-id.
                Module kritamodifyselection.so without build-id.
                Module kritametadataeditor.so without build-id.
                Module kritalayersplit.so without build-id.
                Module kritalayergroupswitcher.so without build-id.
                Module kritaimagesplit.so without build-id.
                Module kritadbexplorer.so without build-id.
                Module kritacolorspaceconversion.so without build-id.
                Module kritacolorrange.so without build-id.
                Module kritaclonesarray.so without build-id.
                Module kritabuginfo.so without build-id.
                Module libxcb-res.so.0 without build-id.
                Module KF5WindowSystemX11Plugin.so without build-id.
                Module libqnmbearer.so without build-id.
                Module libqgenericbearer.so without build-id.
                Module libqconnmanbearer.so without build-id.
                Module libqsqlite.so without build-id.
                Module kritaxmp.so without build-id.
                Module kritaiptc.so without build-id.
                Module libinih.so.0 without build-id.
                Module libINIReader.so.0 without build-id.
                Module libexiv2.so.28 without build-id.
                Module kritaexif.so without build-id.
                Module kritawgcolorselector.so without build-id.
                Module kritatouchdocker.so without build-id.
                Module kritatasksetdocker.so without build-id.
                Module kritasvgcollectiondocker.so without build-id.
                Module kritastoryboarddocker.so without build-id.
                Module kritaspecificcolorselector.so without build-id.
                Module kritasnapshotdocker.so without build-id.
                Module kritasmallcolorselector.so without build-id.
                Module kritarecorderdocker.so without build-id.
                Module kritapresethistory.so without build-id.
                Module kritapresetdocker.so without build-id.
                Module kritapatterndocker.so without build-id.
                Module kritapalettedocker.so without build-id.
                Module kritaoverviewdocker.so without build-id.
                Module libminizip-ng.so.1 without build-id.
                Module libyaml-cpp.so.0.8 without build-id.
                Module libpystring.so.1 without build-id.
                Module libOpenColorIO.so.2.4 without build-id.
                Module kritalutdocker.so without build-id.
                Module kritalogdocker.so without build-id.
                Module kritalayerdocker.so without build-id.
                Module kritahistorydocker.so without build-id.
                Module kritahistogramdocker.so without build-id.
                Module kritagriddocker.so without build-id.
                Module kritagamutmask.so without build-id.
                Module kritadigitalmixer.so without build-id.
                Module kritacompositiondocker.so without build-id.
                Module kritacolorselectorng.so without build-id.
                Module kritachanneldocker.so without build-id.
                Module kritaartisticcolorselector.so without build-id.
                Module kritaarrangedocker.so without build-id.
                Module kritaanimationdocker.so without build-id.
                Module kritatooltransform.so without build-id.
                Module kritatoolpolyline.so without build-id.
                Module kritatoolpolygon.so without build-id.
                Module kritatoollazybrush.so without build-id.
                Module kritatoolencloseandfill.so without build-id.
                Module kritatooldyna.so without build-id.
                Module kritatoolcrop.so without build-id.
                Module kritatoolSmartPatch.so without build-id.
                Module kritaselectiontools.so without build-id.
                Module libkritabasicflakes.so.19 without build-id.
                Module kritadefaulttools.so without build-id.
                Module kritaassistanttool.so without build-id.
                Module krita_tool_svgtext.so without build-id.
                Module krita_karbontools.so without build-id.
                Module krita_flaketools.so without build-id.
                Module kritatangentnormalpaintop.so without build-id.
                Module kritaspraypaintop.so without build-id.
                Module kritasketchpaintop.so without build-id.
                Module kritaroundmarkerpaintop.so without build-id.
                Module kritaparticlepaintop.so without build-id.
                Module libjson-c.so.5 without build-id.
                Module libmypaint.so.0 without build-id.
                Module kritamypaintop.so without build-id.
                Module kritahatchingpaintop.so without build-id.
                Module kritahairypaintop.so without build-id.
                Module kritagridpaintop.so without build-id.
                Module kritafilterop.so without build-id.
                Module kritaexperimentpaintop.so without build-id.
                Module kritadeformpaintop.so without build-id.
                Module kritadefaultpaintops.so without build-id.
                Module kritacurvepaintop.so without build-id.
                Module libkritalibpaintop.so.19 without build-id.
                Module kritacolorsmudgepaintop.so without build-id.
                Module kritasimplexnoisegenerator.so without build-id.
                Module libKSeExpr.so.4 without build-id.
                Module libKSeExprUI.so.4 without build-id.
                Module kritaseexprgenerator.so without build-id.
                Module kritascreentonegenerator.so without build-id.
                Module kritapatterngenerator.so without build-id.
                Module kritamultigridpatterngenerator.so without build-id.
                Module kritagradientgenerator.so without build-id.
                Module kritacolorgenerator.so without build-id.
                Module kritawavefilter.so without build-id.
                Module kritaunsharpfilter.so without build-id.
                Module kritathreshold.so without build-id.
                Module kritasmalltilesfilter.so without build-id.
                Module kritaroundcornersfilter.so without build-id.
                Module kritaresettransparent.so without build-id.
                Module kritarandompickfilter.so without build-id.
                Module kritaraindropsfilter.so without build-id.
                Module kritaposterize.so without build-id.
                Module kritapixelizefilter.so without build-id.
                Module kritaphongbumpmap.so without build-id.
                Module kritapalettize.so without build-id.
                Module kritaoilpaintfilter.so without build-id.
                Module kritanormalize.so without build-id.
                Module kritanoisefilter.so without build-id.
                Module kritalevelfilter.so without build-id.
                Module kritaindexcolors.so without build-id.
                Module kritaimageenhancement.so without build-id.
                Module kritahalftone.so without build-id.
                Module kritagradientmap.so without build-id.
                Module kritagaussianhighpassfilter.so without build-id.
                Module kritafastcolortransferfilter.so without build-id.
                Module kritaextensioncolorsfilters.so without build-id.
                Module kritaexample.so without build-id.
                Module kritaembossfilter.so without build-id.
                Module kritaedgedetection.so without build-id.
                Module kritadodgeburn.so without build-id.
                Module kritaconvolutionfilters.so without build-id.
                Module kritaconvertheighttonormalmap.so without build-id.
                Module kritacolorsfilters.so without build-id.
                Module kritablurfilter.so without build-id.
                Module kritaasccdl.so without build-id.
                Module krita_colorspaces_extensions.so without build-id.
                Module liblcms2.so.2 without build-id.
                Module kritalcmsengine.so without build-id.
                Module krita_shape_paths.so without build-id.
                Module krita_shape_image.so without build-id.
                Module libjpeg.so.62 without build-id.
                Module libqjpeg.so without build-id.
                Module libqico.so without build-id.
                Module libqgif.so without build-id.
                Module libqsvg.so without build-id.
                Module libqsvgicon.so without build-id.
                Module libgomp.so.1 without build-id.
                Module libKF5Style.so.5 without build-id.
                Module libKF5Kirigami2.so.5 without build-id.
                Module libpulse-mainloop-glib.so.0 without build-id.
                Module libKF5Archive.so.5 without build-id.
                Module libKF5GlobalAccel.so.5 without build-id.
                Module libKF5DBusAddons.so.5 without build-id.
                Module libphonon4qt5.so.4 without build-id.
                Module libattr.so.1 without build-id.
                Module libacl.so.1 without build-id.
                Module libQt5QuickTemplates2.so.5 without build-id.
                Module libKF5Solid.so.5 without build-id.
                Module libKF5Codecs.so.5 without build-id.
                Module libKF5AuthCore.so.5 without build-id.
                Module libKF5Auth.so.5 without build-id.
                Module libKF5ConfigWidgets.so.5 without build-id.
                Module libKF5IconThemes.so.5 without build-id.
                Module libKF5XmlGui.so.5 without build-id.
                Module libKF5Bookmarks.so.5 without build-id.
                Module libKF5Service.so.5 without build-id.
                Module libKF5JobWidgets.so.5 without build-id.
                Module libQt5Qml.so.5 without build-id.
                Module libQt5QmlModels.so.5 without build-id.
                Module libQt5Quick.so.5 without build-id.
                Module libKF5WaylandClient.so.5 without build-id.
                Module libKF5Notifications.so.5 without build-id.
                Module libQt5QuickControls2.so.5 without build-id.
                Module libpciaccess.so.0 without build-id.
                Module liblzma.so.5 without build-id.
                Module libxml2.so.16 without build-id.
                Module libdrm_intel.so.1 without build-id.
                Module libdrm_amdgpu.so.1 without build-id.
                Module libxshmfence.so.1 without build-id.
                Module libsensors.so.5 without build-id.
                Module libxcb-present.so.0 without build-id.
                Module libxcb-dri3.so.0 without build-id.
                Module libXxf86vm.so.1 without build-id.
                Module libxcb-glx.so.0 without build-id.
                Module libqxcb-glx-integration.so without build-id.
                Module libcomposeplatforminputcontextplugin.so without build-id.
                Module libxcb-util.so.1 without build-id.
                Module libxkbcommon-x11.so.0 without build-id.
                Module libICE.so.6 without build-id.
                Module libSM.so.6 without build-id.
                Module libxcb-xinput.so.0 without build-id.
                Module libxcb-xkb.so.1 without build-id.
                Module libxcb-xinerama.so.0 without build-id.
                Module libxcb-xfixes.so.0 without build-id.
                Module libxcb-sync.so.1 without build-id.
                Module libxcb-shape.so.0 without build-id.
                Module libxcb-render.so.0 without build-id.
                Module libxcb-render-util.so.0 without build-id.
                Module libxcb-randr.so.0 without build-id.
                Module libxcb-shm.so.0 without build-id.
                Module libxcb-image.so.0 without build-id.
                Module libxcb-icccm.so.4 without build-id.
                Module libX11-xcb.so.1 without build-id.
                Module libQt5XcbQpa.so.5 without build-id.
                Module libqxcb.so without build-id.
                Module libspa-journal.so without build-id.
                Module libspa-support.so without build-id.
                Module libmp3lame.so.0 without build-id.
                Module libmpg123.so.0 without build-id.
                Module libogg.so.0 without build-id.
                Module libopus.so.0 without build-id.
                Module libvorbisenc.so.2 without build-id.
                Module libvorbis.so.0 without build-id.
                Module libFLAC.so.14 without build-id.
                Module libsndfile.so.1 without build-id.
                Module libpulsecommon-17.0.so without build-id.
                Module libdecor-0.so.0 without build-id.
                Module libEGL.so.1 without build-id.
                Module libgbm.so.1 without build-id.
                Module libdrm.so.2 without build-id.
                Module libXrender.so.1 without build-id.
                Module libpulse.so.0 without build-id.
                Module libpipewire-0.3.so.0 without build-id.
                Module libjack.so.0 without build-id.
                Module libusb-1.0.so.0 without build-id.
                Module libXtst.so.6 without build-id.
                Module libXss.so.1 without build-id.
                Module libXrandr.so.2 without build-id.
                Module libXcursor.so.1 without build-id.
                Module libasound.so.2 without build-id.
                Module libSDL3.so.0 without build-id.
                Module libcap.so.2 without build-id.
                Module libffi.so.8 without build-id.
                Module libxkbcommon.so.0 without build-id.
                Module libxcb-keysyms.so.1 without build-id.
                Module libXfixes.so.3 without build-id.
                Module libXdmcp.so.6 without build-id.
                Module libXau.so.6 without build-id.
                Module libpcre2-8.so.0 without build-id.
                Module libbrotlicommon.so.1 without build-id.
                Module libGLdispatch.so.0 without build-id.
                Module libGLX.so.0 without build-id.
                Module libexpat.so.1 without build-id.
                Module libkeyutils.so.1 without build-id.
                Module libkrb5support.so.0 without build-id.
                Module libcom_err.so.3 without build-id.
                Module libk5crypto.so.3 without build-id.
                Module libkrb5.so.3 without build-id.
                Module libzstd.so.1 without build-id.
                Module libpcre2-16.so.0 without build-id.
                Module libicudata.so.76 without build-id.
                Module libicuuc.so.76 without build-id.
                Module libicui18n.so.76 without build-id.
                Module libdeflate.so.0 without build-id.
                Module libquazip1-qt5.so.1.5.0 without build-id.
                Module libQt5WaylandClient.so.5 without build-id.
                Module libKF5WindowSystem.so.5 without build-id.
                Module libxcb.so.1 without build-id.
                Module libgraphite2.so.3 without build-id.
                Module libbrotlidec.so.1 without build-id.
                Module libbz2.so.1 without build-id.
                Module libGL.so.1 without build-id.
                Module libfribidi.so.0 without build-id.
                Module libunibreak.so.6 without build-id.
                Module libfontconfig.so.1 without build-id.
                Module libgslcblas.so.0 without build-id.
                Module libgsl.so.28 without build-id.
                Module libfftw3.so.3 without build-id.
                Module libgssapi_krb5.so.2 without build-id.
                Module libmlt-7.so.7 without build-id.
                Module libXi.so.6 without build-id.
                Module libmlt++-7.so.7 without build-id.
                Module libSDL2-2.0.so.0 without build-id.
                Module libgcc_s.so.1 without build-id.
                Module libstdc++.so.6 without build-id.
                Module libQt5Core.so.5 without build-id.
                Module libQt5Gui.so.5 without build-id.
                Module libQt5X11Extras.so.5 without build-id.
                Module libQt5DBus.so.5 without build-id.
                Module libKF5CoreAddons.so.5 without build-id.
                Module libImath-3_2.so.30 without build-id.
                Module libOpenEXRCore-3_3.so.32 without build-id.
                Module libIex-3_3.so.32 without build-id.
                Module libIlmThread-3_3.so.32 without build-id.
                Module libOpenEXR-3_3.so.32 without build-id.
                Module libKF5ConfigCore.so.5 without build-id.
                Module libkritaversion.so.19 without build-id.
                Module libKF5I18n.so.5 without build-id.
                Module libQt5Concurrent.so.5 without build-id.
                Module libQt5Xml.so.5 without build-id.
                Module libQt5Widgets.so.5 without build-id.
                Module libkritaglobal.so.19 without build-id.
                Module libkritastore.so.19 without build-id.
                Module libkritaplugin.so.19 without build-id.
                Module libQt5Sql.so.5 without build-id.
                Module libkritaresources.so.19 without build-id.
                Module libKF5WidgetsAddons.so.5 without build-id.
                Module libKF5GuiAddons.so.5 without build-id.
                Module libKF5ConfigGui.so.5 without build-id.
                Module libKF5ItemViews.so.5 without build-id.
                Module libQt5PrintSupport.so.5 without build-id.
                Module libkritawidgetutils.so.19 without build-id.
                Module libXext.so.6 without build-id.
                Module libX11.so.6 without build-id.
                Module libkritaresourcewidgets.so.19 without build-id.
                Module libharfbuzz.so.0 without build-id.
                Module libfreetype.so.6 without build-id.
                Module libkritacommand.so.19 without build-id.
                Module libkritamultiarch.so.19 without build-id.
                Module libkritapigment.so.19 without build-id.
                Module libQt5Svg.so.5 without build-id.
                Module libkritaflake.so.19 without build-id.
                Module libKF5Completion.so.5 without build-id.
                Module libkritawidgets.so.19 without build-id.
                Module libkritametadata.so.19 without build-id.
                Module libkritapsdutils.so.19 without build-id.
                Module libkritaimage.so.19 without build-id.
                Module libkritalibbrush.so.19 without build-id.
                Module libkritacolord.so.19 without build-id.
                Module libkritacolor.so.19 without build-id.
                Module libkritaimpex.so.19 without build-id.
                Module libz.so.1 without build-id.
                Module libpng16.so.16 without build-id.
                Module libKF5Crash.so.5 without build-id.
                Module libQt5Network.so.5 without build-id.
                Module libkritaui.so.19 without build-id.
                Stack trace of thread 99837:
                #0  0x00007f4a2d336dcc __pthread_kill_implementation (libc.so.6 + 0x9fdcc)
                #1  0x00007f4a2d2d965e raise (libc.so.6 + 0x4265e)
                #2  0x00007f4a31000bfa _ZN6KCrash19defaultCrashHandlerEi (libKF5Crash.so.5 + 0x5bfa)
                #3  0x00007f4a2d2d9790 __restore_rt (libc.so.6 + 0x42790)
                #4  0x00007f4a2ec2f21b _ZNK14QWidgetPrivate22childAtRecursiveHelperERK6QPointb (libQt5Widgets.so.5 + 0x1a021b)
                #5  0x00007f4a2ec60545 _ZN13QWidgetWindow21handleEnterLeaveEventEP6QEvent (libQt5Widgets.so.5 + 0x1d1545)
                #6  0x00007f4a2ec6531a _ZN13QWidgetWindow5eventEP6QEvent (libQt5Widgets.so.5 + 0x1d631a)
                #7  0x00007f4a2ec01237 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x172237)
                #8  0x00007f4a31a8f99e _ZN14KisApplication6notifyEP7QObjectP6QEvent (libkritaui.so.19 + 0x8d799e)
                #9  0x00007f4a2db55ac8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x30aac8)
                #10 0x00007f4a2df3f22e _ZN22QGuiApplicationPrivate17processEnterEventEPN29QWindowSystemInterfacePrivate10EnterEventE (libQt5Gui.so.5 + 0x13222e)
                #11 0x00007f4a2df11d64 _ZN22QWindowSystemInterface22sendWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Gui.so.5 + 0x104d64)
                #12 0x00007f4a1a4f0f52 _ZL17xcbSourceDispatchP8_GSourcePFiPvES1_ (libQt5XcbQpa.so.5 + 0x70f52)
                #13 0x00007f4a2c03ebab g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x62bab)
                #14 0x00007f4a2c042188 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66188)
                #15 0x00007f4a2c042a2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #16 0x00007f4a2dbb5aa3 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36aaa3)
                #17 0x00007f4a2db542ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3092ab)
                #18 0x00007f4a2db5d534 _ZN16QCoreApplication4execEv (libQt5Core.so.5 + 0x312534)
                #19 0x000055d941db234a main (/nix/store/vpalr546jpq0lmhqn6qdb3lk4fi853di-krita-unwrapped-5.2.14/bin/.krita-wrapped + 0xa34a)
                #20 0x00007f4a2d2c2285 __libc_start_call_main (libc.so.6 + 0x2b285)
                #21 0x00007f4a2d2c2338 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2b338)
                #22 0x000055d941db3865 _start (/nix/store/vpalr546jpq0lmhqn6qdb3lk4fi853di-krita-unwrapped-5.2.14/bin/.krita-wrapped + 0xb865)
                
                Stack trace of thread 209745:
                #0  0x00007f4a2d33d922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f4a2d33100c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f4a2d331084 __syscall_cancel (libc.so.6 + 0x9a084)
                #3  0x00007f4a2d3aecf6 ppoll (libc.so.6 + 0x117cf6)
                #4  0x00007f4a2c042278 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x66278)
                #5  0x00007f4a2c042a2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #6  0x00007f4a2dbb5ace _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36aace)
                #7  0x00007f4a2db542ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3092ab)
                #8  0x00007f4a2d935a2e _ZN7QThread4execEv (libQt5Core.so.5 + 0xeaa2e)
                #9  0x00007f4a2e4ef7e3 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x197e3)
                #10 0x00007f4a2d936f14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #11 0x00007f4a2d334d53 start_thread (libc.so.6 + 0x9dd53)
                #12 0x00007f4a2d3bc5fc __clone3 (libc.so.6 + 0x1255fc)
                
                Stack trace of thread 209796:
                #0  0x00007f4a2d93752c _ZN6QMutex6unlockEv (libQt5Core.so.5 + 0xec52c)
                #1  0x00007f4a2dbb59e0 _ZL22postEventSourcePrepareP8_GSourcePi (libQt5Core.so.5 + 0x36a9e0)
                #2  0x00007f4a2c0415c6 g_main_context_prepare_unlocked (libglib-2.0.so.0 + 0x655c6)
                #3  0x00007f4a2c041f95 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f95)
                #4  0x00007f4a2c042a2f g_main_context_iteration (libglib-2.0.so.0 + 0x66a2f)
                #5  0x00007f4a2dbb5ace _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x36aace)
                #6  0x00007f4a2db542ab _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3092ab)
                #7  0x00007f4a2d935a2e _ZN7QThread4execEv (libQt5Core.so.5 + 0xeaa2e)
                #8  0x00007f4a2d936f14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #9  0x00007f4a2d334d53 start_thread (libc.so.6 + 0x9dd53)
                #10 0x00007f4a2d3bc5fc __clone3 (libc.so.6 + 0x1255fc)
                
                Stack trace of thread 209751:
                #0  0x00007f4a2d33d922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f4a2d33100c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f4a2d33178c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f4a2d3341ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f4a11357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #5  0x00007f4a1131fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #6  0x00007f4a11357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #7  0x00007f4a2d334d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f4a2d3bc5fc __clone3 (libc.so.6 + 0x1255fc)
                
                Stack trace of thread 209752:
                #0  0x00007f4a2d33d922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f4a2d33100c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f4a2d33178c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f4a2d3341ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f4a11357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #5  0x00007f4a1131fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #6  0x00007f4a11357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #7  0x00007f4a2d334d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f4a2d3bc5fc __clone3 (libc.so.6 + 0x1255fc)
                
                Stack trace of thread 209748:
                #0  0x00007f4a2d33d922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f4a2d33100c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f4a2d33178c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f4a2d3341ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f4a11357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #5  0x00007f4a1131fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #6  0x00007f4a11357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #7  0x00007f4a2d334d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f4a2d3bc5fc __clone3 (libc.so.6 + 0x1255fc)
                
                Stack trace of thread 209747:
                #0  0x00007f4a2d33d922 __syscall_cancel_arch (libc.so.6 + 0xa6922)
                #1  0x00007f4a2d33100c __internal_syscall_cancel (libc.so.6 + 0x9a00c)
                #2  0x00007f4a2d33178c __futex_abstimed_wait_common (libc.so.6 + 0x9a78c)
                #3  0x00007f4a2d3341ee pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x9d1ee)
                #4  0x00007f4a11357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #5  0x00007f4a1131fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #6  0x00007f4a11357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #7  0x00007f4a2d334d53 start_thread (libc.so.6 + 0x9dd53)
                #8  0x00007f4a2d3bc5fc __clone3 (libc.so.6 + 0x1255fc)
                
                Stack trace of thread 209798:
                #0  0x00007f4a2d3ba1cd syscall (libc.so.6 + 0x1231cd)
                #1  0x00007f4a2d9395df _Z29futexSemaphoreTryAcquire_loopILb1EEbR19QBasicAtomicIntegerIyEyyi (libQt5Core.so.5 + 0xee5df)
                #2  0x00007f4a2d939439 _ZN10QSemaphore10tryAcquireEii (libQt5Core.so.5 + 0xee439)
                #3  0x00007f4a309f545a _ZN18KisTileDataSwapper3runEv (libkritaimage.so.19 + 0x22845a)
                #4  0x00007f4a2d936f14 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xebf14)
                #5  0x00007f4a2d334d53 start_thread (libc.so.6 + 0x9dd53)
                #6  0x00007f4a2d3bc5fc __clone3 (libc.so.6 + 0x1255fc)
                ELF object binary architecture: AMD x86-64
Refusing to dump core to tty (use shell redirection or specify --output).
```
Is this good enough? Or do I need to enable debug symbols? (If you have a quick hint how to quickly do that for krita (that seem not to provide a `debug` output) I'd be interested, otherwise I'll just try the instructions from the NixOS wiki if there is nothing specific here)

> Another thing you might be able to try is my pending qt6 krita PR https://github.com/NixOS/nixpkgs/pull/471326

Thanks, it's compiling…
