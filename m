From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: crash when exporting: Error std::bad_alloc sending event 3 to object file
Date: Mon, 26 Jan 2026 18:39:21 +0000
Message-ID: <483990.c3801118153@nixpkgs.nixlore.dev>
In-Reply-To: <483990@nixpkgs.nixlore.dev>
References: <483990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483990#issuecomment-3801118153
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sifmelcara

I see, here we go:
```
╰─❯ coredumpctl debug /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/bin/.krita-wrapped                                                                                                                                      ─╯
           PID: 447234 (.krita-wrapped)
           UID: 1000 (leo)
           GID: 100 (users)
        Signal: 11 (SEGV)
     Timestamp: Mon 2026-01-26 17:58:06 CET (1h 40min ago)
  Command Line: krita
    Executable: /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/bin/.krita-wrapped
 Control Group: /user.slice/user-1000.slice/user@1000.service/app.slice/app-org.kde.konsole@83b1d025dbf2482aa7b2408b1d7cce1d.service
          Unit: user@1000.service
     User Unit: app-org.kde.konsole@83b1d025dbf2482aa7b2408b1d7cce1d.service
         Slice: user-1000.slice
     Owner UID: 1000 (leo)
       Boot ID: 703c7c80e6e1411ba2772574420c6304
    Machine ID: e3a17227ad72425c940062028394154b
      Hostname: bestosprec
       Storage: /var/lib/systemd/coredump/core.\x2ekrita-wrapped.1000.703c7c80e6e1411ba2772574420c6304.447234.1769446686000000.zst (present)
  Size on Disk: 55.4M
       Message: Process 447234 (.krita-wrapped) of user 1000 dumped core.
                
                Module /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/bin/.krita-wrapped without build-id.
                Module kritapngimport.so without build-id.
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
                Stack trace of thread 447234:
                #0  0x00007ff52aa7baac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                #1  0x00007ff52aa2090e raise (libc.so.6 + 0x4190e)
                #2  0x00007ff52e69abb6 _ZN6KCrash19defaultCrashHandlerEi (libKF5Crash.so.5 + 0x5bb6)
                #3  0x00007ff52aa209c0 __restore_rt (libc.so.6 + 0x419c0)
                #4  0x00007ff52b057390 _ZN11QThreadData5derefEv (libQt5Core.so.5 + 0xe5390)
                #5  0x00007ff52b2a5b8f _ZN14QObjectPrivateD1Ev (libQt5Core.so.5 + 0x333b8f)
                #6  0x00007ff52b021755 _ZN24QConfFileSettingsPrivateC2EN9QSettings6FormatENS0_5ScopeERK7QStringS5_.cold (libQt5Core.so.5 + 0xaf755)
                #7  0x00007ff52b1f2ce1 _ZN9QSettingsC1ENS_5ScopeERK7QStringS3_P7QObject (libQt5Core.so.5 + 0x280ce1)
                #8  0x00007ff52c55c097 _ZN18QFileDialogPrivate19restoreFromSettingsEv (libQt5Widgets.so.5 + 0x3ae097)
                #9  0x00007ff52c55e235 _ZN18QFileDialogPrivate4initERK15QFileDialogArgs (libQt5Widgets.so.5 + 0x3b0235)
                #10 0x00007ff52c55e80f _ZN11QFileDialogC1EP7QWidgetRK7QStringS4_S4_ (libQt5Widgets.so.5 + 0x3b080f)
                #11 0x00007ff52ce57f31 _ZN20KisPreviewFileDialogC1EP7QWidgetRK7QStringS4_S4_ (libkritawidgetutils.so.19 + 0xbef31)
                #12 0x00007ff52ce54b23 _ZN12KoFileDialog16createFileDialogEv (libkritawidgetutils.so.19 + 0xbbb23)
                #13 0x00007ff52ce5587d _ZN12KoFileDialog8filenameEv (libkritawidgetutils.so.19 + 0xbc87d)
                #14 0x00007ff52f13013e _ZN13KisMainWindow12saveDocumentEP11KisDocumentbbb (libkritaui.so.19 + 0x8de13e)
                #15 0x00007ff52f1315a1 _ZN13KisMainWindow14slotExportFileEv (libkritaui.so.19 + 0x8df5a1)
                #16 0x00007ff52b2b3642 _Z10doActivateILb0EEvP7QObjectiPPv (libQt5Core.so.5 + 0x341642)
                #17 0x00007ff52c317cb0 _ZN7QAction9triggeredEb (libQt5Widgets.so.5 + 0x169cb0)
                #18 0x00007ff52c31abac _ZN7QAction8activateENS_11ActionEventE (libQt5Widgets.so.5 + 0x16cbac)
                #19 0x00007ff52c4b8f22 _ZN12QMenuPrivate19activateCausedStackERK7QVectorI8QPointerI7QWidgetEEP7QActionNS7_11ActionEventEb (libQt5Widgets.so.5 + 0x30af22)
                #20 0x00007ff52c4c1322 _ZN12QMenuPrivate14activateActionEP7QActionNS0_11ActionEventEb (libQt5Widgets.so.5 + 0x313322)
                #21 0x00007ff52c365258 _ZN7QWidget5eventEP6QEvent (libQt5Widgets.so.5 + 0x1b7258)
                #22 0x00007ff52c31f505 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x171505)
                #23 0x00007ff52c327da7 _ZN12QApplication6notifyEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x179da7)
                #24 0x00007ff52f0eaeee _ZN14KisApplication6notifyEP7QObjectP6QEvent (libkritaui.so.19 + 0x898eee)
                #25 0x00007ff52b276ef8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x304ef8)
                #26 0x00007ff52c325bf9 _ZN19QApplicationPrivate14sendMouseEventEP7QWidgetP11QMouseEventS1_S1_PS1_R8QPointerIS0_Ebb (libQt5Widgets.so.5 + 0x177bf9)
                #27 0x00007ff52c380a1d _ZN13QWidgetWindow16handleMouseEventEP11QMouseEvent (libQt5Widgets.so.5 + 0x1d2a1d)
                #28 0x00007ff52c38391f _ZN13QWidgetWindow5eventEP6QEvent (libQt5Widgets.so.5 + 0x1d591f)
                #29 0x00007ff52c31f505 _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt5Widgets.so.5 + 0x171505)
                #30 0x00007ff52f0eaeee _ZN14KisApplication6notifyEP7QObjectP6QEvent (libkritaui.so.19 + 0x898eee)
                #31 0x00007ff52b276ef8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt5Core.so.5 + 0x304ef8)
                #32 0x00007ff52b664bb7 _ZN22QGuiApplicationPrivate17processMouseEventEPN29QWindowSystemInterfacePrivate10MouseEventE (libQt5Gui.so.5 + 0x135bb7)
                #33 0x00007ff52b6338c4 _ZN22QWindowSystemInterface22sendWindowSystemEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Gui.so.5 + 0x1048c4)
                #34 0x00007ff517ce0e62 _ZL17xcbSourceDispatchP8_GSourcePFiPvES1_ (libQt5XcbQpa.so.5 + 0x6fe62)
                #35 0x00007ff52978f9ed g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x629ed)
                #36 0x00007ff529792e78 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65e78)
                #37 0x00007ff52979370f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                #38 0x00007ff52b2d6a99 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x364a99)
                #39 0x00007ff52b2756db _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3036db)
                #40 0x00007ff52b27e8a6 _ZN16QCoreApplication4execEv (libQt5Core.so.5 + 0x30c8a6)
                #41 0x0000561d73f8b449 main (/nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/bin/.krita-wrapped + 0xa449)
                #42 0x00007ff52aa094d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                #43 0x00007ff52aa0959b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                #44 0x0000561d73f8c9d5 _start (/nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/bin/.krita-wrapped + 0xb9d5)
                
                Stack trace of thread 447251:
                #0  0x00007ff52aaf3a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007ff529792f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                #2  0x00007ff52979370f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                #3  0x00007ff52b2d6abe _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x364abe)
                #4  0x00007ff52b2756db _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3036db)
                #5  0x00007ff52b058102 _ZN7QThread4execEv (libQt5Core.so.5 + 0xe6102)
                #6  0x00007ff52bc117d7 _ZN22QDBusConnectionManager3runEv (libQt5DBus.so.5 + 0x197d7)
                #7  0x00007ff52b0595e3 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe75e3)
                #8  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #9  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447311:
                #0  0x00007ff52aaf3a10 ppoll (libc.so.6 + 0x114a10)
                #1  0x00007ff529792f68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                #2  0x00007ff52979370f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                #3  0x00007ff52b2d6abe _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt5Core.so.5 + 0x364abe)
                #4  0x00007ff52b2756db _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt5Core.so.5 + 0x3036db)
                #5  0x00007ff52b058102 _ZN7QThread4execEv (libQt5Core.so.5 + 0xe6102)
                #6  0x00007ff52b0595e3 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe75e3)
                #7  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #8  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447434:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447258:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447433:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447435:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447452:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447455:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447253:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447257:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447254:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447315:
                #0  0x00007ff52aaff8bd syscall (libc.so.6 + 0x1208bd)
                #1  0x00007ff52b05bba0 _Z29futexSemaphoreTryAcquire_loopILb1EEbR19QBasicAtomicIntegerIyEyyi (libQt5Core.so.5 + 0xe9ba0)
                #2  0x00007ff52b05ba21 _ZN10QSemaphore10tryAcquireEii (libQt5Core.so.5 + 0xe9a21)
                #3  0x00007ff52e0a319a _ZN18KisTileDataSwapper3runEv (libkritaimage.so.19 + 0x20d19a)
                #4  0x00007ff52b0595e3 _ZN14QThreadPrivate5startEPv (libQt5Core.so.5 + 0xe75e3)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447454:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447453:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                
                Stack trace of thread 447436:
                #0  0x00007ff52aa76389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                #1  0x00007ff52aa78e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                #2  0x00007ff50d357c49 cnd_wait (libgallium-25.2.6.so + 0x641c49)
                #3  0x00007ff50d31fd8b util_queue_thread_func (libgallium-25.2.6.so + 0x609d8b)
                #4  0x00007ff50d357b78 impl_thrd_routine (libgallium-25.2.6.so + 0x641b78)
                #5  0x00007ff52aa7997a start_thread (libc.so.6 + 0x9a97a)
                #6  0x00007ff52ab01d2c __clone3 (libc.so.6 + 0x122d2c)
                ELF object binary architecture: AMD x86-64

GNU gdb (GDB) 16.3
Copyright (C) 2024 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<https://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
Reading symbols from /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/bin/.krita-wrapped...
(No debugging symbols found in /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/bin/.krita-wrapped)

warning: Can't open file /SYSV511c0997 (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:xorg (deleted) during file-backed mapping note processing

warning: Can't open file anon_inode:i915.gem during file-backed mapping note processing

warning: Can't open file /memfd:xshmfence (deleted) during file-backed mapping note processing

warning: Can't open file /memfd:sljit (deleted) during file-backed mapping note processing
[New LWP 447234]
[New LWP 447251]
[New LWP 447311]
[New LWP 447434]
[New LWP 447258]
[New LWP 447433]
[New LWP 447435]
[New LWP 447452]
[New LWP 447455]
[New LWP 447253]
[New LWP 447257]
[New LWP 447254]
[New LWP 447315]
[New LWP 447454]
[New LWP 447453]
[New LWP 447436]
[Thread debugging using libthread_db enabled]
Using host libthread_db library "/nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libthread_db.so.1".
Core was generated by `/nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/bin/.krita-wrapped'.
Program terminated with signal SIGSEGV, Segmentation fault.
#0  0x00007ff52aa7baac in __pthread_kill_implementation () from /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6
[Current thread is 1 (Thread 0x7ff5267705c0 (LWP 447234))]
warning: File "/nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/libglib-2.0.so.0.8600.1-gdb.py" auto-loading has been declined by your `auto-load safe-path' set to "$debugdir:$datadir/auto-load:/nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib".
To enable execution of this file add
        add-auto-load-safe-path /nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/libglib-2.0.so.0.8600.1-gdb.py
line to your configuration file "/home/leo/.config/gdb/gdbinit".
To completely disable this security protection add
        set auto-load safe-path /
line to your configuration file "/home/leo/.config/gdb/gdbinit".
For more information about this security protection see the
"Auto-loading safe path" section in the GDB manual.  E.g., run from the shell:
        info "(gdb)Auto-loading safe path"
(gdb) bt
#0  0x00007ff52aa7baac in __pthread_kill_implementation () from /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6
#1  0x00007ff52aa2090e in raise () from /nix/store/xx7cm72qy2c0643cm1ipngd87aqwkcdp-glibc-2.40-66/lib/libc.so.6
#2  0x00007ff52e69abb6 in KCrash::defaultCrashHandler(int) () from /nix/store/gpgpv6j15kz7hs2i8q4rw81frb23spdi-kcrash-5.116.0/lib/libKF5Crash.so.5
#3  <signal handler called>
#4  0x00007ff52b057390 in QThreadData::deref() () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#5  0x00007ff52b2a5b8f in QObjectPrivate::~QObjectPrivate() () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#6  0x00007ff52b021755 in QConfFileSettingsPrivate::QConfFileSettingsPrivate(QSettings::Format, QSettings::Scope, QString const&, QString const&) [clone .cold] ()
   from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#7  0x00007ff52b1f2ce1 in QSettings::QSettings(QSettings::Scope, QString const&, QString const&, QObject*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#8  0x00007ff52c55c097 in QFileDialogPrivate::restoreFromSettings() () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#9  0x00007ff52c55e235 in QFileDialogPrivate::init(QFileDialogArgs const&) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#10 0x00007ff52c55e80f in QFileDialog::QFileDialog(QWidget*, QString const&, QString const&, QString const&) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#11 0x00007ff52ce57f31 in KisPreviewFileDialog::KisPreviewFileDialog(QWidget*, QString const&, QString const&, QString const&) () from /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/lib/libkritawidgetutils.so.19
#12 0x00007ff52ce54b23 in KoFileDialog::createFileDialog() () from /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/lib/libkritawidgetutils.so.19
#13 0x00007ff52ce5587d in KoFileDialog::filename() () from /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/lib/libkritawidgetutils.so.19
#14 0x00007ff52f13013e in KisMainWindow::saveDocument(KisDocument*, bool, bool, bool) () from /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/lib/libkritaui.so.19
#15 0x00007ff52f1315a1 in KisMainWindow::slotExportFile() () from /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/lib/libkritaui.so.19
#16 0x00007ff52b2b3642 in void doActivate<false>(QObject*, int, void**) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#17 0x00007ff52c317cb0 in QAction::triggered(bool) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#18 0x00007ff52c31abac in QAction::activate(QAction::ActionEvent) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#19 0x00007ff52c4b8f22 in QMenuPrivate::activateCausedStack(QVector<QPointer<QWidget> > const&, QAction*, QAction::ActionEvent, bool) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#20 0x00007ff52c4c1322 in QMenuPrivate::activateAction(QAction*, QAction::ActionEvent, bool) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#21 0x00007ff52c365258 in QWidget::event(QEvent*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#22 0x00007ff52c31f505 in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#23 0x00007ff52c327da7 in QApplication::notify(QObject*, QEvent*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#24 0x00007ff52f0eaeee in KisApplication::notify(QObject*, QEvent*) () from /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/lib/libkritaui.so.19
#25 0x00007ff52b276ef8 in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#26 0x00007ff52c325bf9 in QApplicationPrivate::sendMouseEvent(QWidget*, QMouseEvent*, QWidget*, QWidget*, QWidget**, QPointer<QWidget>&, bool, bool) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#27 0x00007ff52c380a1d in QWidgetWindow::handleMouseEvent(QMouseEvent*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#28 0x00007ff52c38391f in QWidgetWindow::event(QEvent*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#29 0x00007ff52c31f505 in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Widgets.so.5
#30 0x00007ff52f0eaeee in KisApplication::notify(QObject*, QEvent*) () from /nix/store/8j45ix6xzxk4j29ifk7y3nc9f96597ik-krita-unwrapped-5.2.13/lib/libkritaui.so.19
#31 0x00007ff52b276ef8 in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#32 0x00007ff52b664bb7 in QGuiApplicationPrivate::processMouseEvent(QWindowSystemInterfacePrivate::MouseEvent*) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Gui.so.5
#33 0x00007ff52b6338c4 in QWindowSystemInterface::sendWindowSystemEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Gui.so.5
#34 0x00007ff517ce0e62 in xcbSourceDispatch(_GSource*, int (*)(void*), void*) ()
   from /nix/store/5bvbidrq60d1zyy3g2sbh94bywvi1bd1-qtbase-5.15.18-bin/lib/qt-5.15.18/plugins/platforms/../../../../../gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5XcbQpa.so.5
#35 0x00007ff52978f9ed in g_main_context_dispatch_unlocked () from /nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/libglib-2.0.so.0
#36 0x00007ff529792e78 in g_main_context_iterate_unlocked.isra () from /nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/libglib-2.0.so.0
#37 0x00007ff52979370f in g_main_context_iteration () from /nix/store/5qdsnc26nv61j5rrw492f19xav2rz45v-glib-2.86.1/lib/libglib-2.0.so.0
#38 0x00007ff52b2d6a99 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#39 0x00007ff52b2756db in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#40 0x00007ff52b27e8a6 in QCoreApplication::exec() () from /nix/store/gzmbdyg06qyk3cdz6rl8a64cjnzdhj7c-qtbase-5.15.18/lib/libQt5Core.so.5
#41 0x0000561d73f8b449 in main ()
(gdb) 
```
