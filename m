From: "MichailiK" <MichailiK@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kdePackages.spectacle: segfault upon saving video recording
Date: Sat, 22 Nov 2025 16:10:32 +0000
Message-ID: <464035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/464035
X-GitHub-Login: MichailiK
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After finishing a screen recording, Spectacle will fail to save the video & segfault.

### Steps to reproduce

1. Start new recording (Region does not matter)
2. Save recording

### Expected behaviour

Recording should be successfully saved.

### Screenshots

_No response_

### Relevant log output
```console
-------------
gdb backtrace
-------------

Thread 193 "QFFmpeg::VideoR" received signal SIGSEGV, Segmentation fault.
[Switching to Thread 0x7fafa47fa6c0 (LWP 43921)]
0x00007fb147fafca4 in QReadWriteLock::tryLockForRead(QDeadlineTimer) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
(gdb) bt
#0  0x00007fb147fafca4 in QReadWriteLock::tryLockForRead(QDeadlineTimer) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
#1  0x00007fb0391db334 in QFFmpegVideoBuffer::ensureTextureConverter(QRhi&) ()
   from /nix/store/l9c32x6xj9yvr3q874jq4w4ampci940s-qtmultimedia-6.10.0/lib/qt-6/plugins/multimedia/libffmpegmediaplugin.so
#2  0x00007fb0391db5ed in QFFmpegVideoBuffer::initTextureConverter(QRhi&) ()
   from /nix/store/l9c32x6xj9yvr3q874jq4w4ampci940s-qtmultimedia-6.10.0/lib/qt-6/plugins/multimedia/libffmpegmediaplugin.so
#3  0x00007fb0391d4ce3 in QFFmpegVideoSink::onVideoFrameChanged(QVideoFrame const&) ()
   from /nix/store/l9c32x6xj9yvr3q874jq4w4ampci940s-qtmultimedia-6.10.0/lib/qt-6/plugins/multimedia/libffmpegmediaplugin.so
#4  0x00007fb14a4e32f8 in QPlatformVideoSink::setVideoFrame(QVideoFrame const&) () from /nix/store/l9c32x6xj9yvr3q874jq4w4ampci940s-qtmultimedia-6.10.0/lib/libQt6Multimedia.so.6
#5  0x00007fb0391eea37 in QFFmpeg::VideoRenderer::renderInternal(QFFmpeg::Frame) ()
   from /nix/store/l9c32x6xj9yvr3q874jq4w4ampci940s-qtmultimedia-6.10.0/lib/qt-6/plugins/multimedia/libffmpegmediaplugin.so
#6  0x00007fb0391e8d31 in QFFmpeg::Renderer::doNextStep() () from /nix/store/l9c32x6xj9yvr3q874jq4w4ampci940s-qtmultimedia-6.10.0/lib/qt-6/plugins/multimedia/libffmpegmediaplugin.so
#7  0x00007fb0391e1444 in QtPrivate::QCallableObject<void (QFFmpeg::Renderer::*)(QFFmpeg::Frame), QtPrivate::List<QFFmpeg::Frame>, void>::impl(int, QtPrivate::QSlotObjectBase*, QObject*, void**, bool*) () from /nix/store/l9c32x6xj9yvr3q874jq4w4ampci940s-qtmultimedia-6.10.0/lib/qt-6/plugins/multimedia/libffmpegmediaplugin.so
#8  0x00007fb147e1cafa in QObject::event(QEvent*) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
#9  0x00007fb14a7a4a4d in QApplicationPrivate::notify_helper(QObject*, QEvent*) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Widgets.so.6
#10 0x00007fb147dbd0c8 in QCoreApplication::notifyInternal2(QObject*, QEvent*) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
#11 0x00007fb147dc086d in QCoreApplicationPrivate::sendPostedEvents(QObject*, int, QThreadData*) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
#12 0x00007fb1480fcfbf in postEventSourceDispatch(_GSource*, int (*)(void*), void*) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
#13 0x00007fb1433889ed in g_main_context_dispatch_unlocked () from /nix/store/knb190fxibhkskgnrabrd0rs3xg55l8f-glib-2.86.1/lib/libglib-2.0.so.0
#14 0x00007fb14338be78 in g_main_context_iterate_unlocked.isra () from /nix/store/knb190fxibhkskgnrabrd0rs3xg55l8f-glib-2.86.1/lib/libglib-2.0.so.0
#15 0x00007fb14338c70f in g_main_context_iteration () from /nix/store/knb190fxibhkskgnrabrd0rs3xg55l8f-glib-2.86.1/lib/libglib-2.0.so.0
#16 0x00007fb1480fc673 in QEventDispatcherGlib::processEvents(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
#17 0x00007fb147dcae93 in QEventLoop::exec(QFlags<QEventLoop::ProcessEventsFlag>) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
#18 0x00007fb147ef7a29 in QThread::exec() () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
#19 0x00007fb147fa8c9c in QThreadPrivate::start(void*) () from /nix/store/4pycc2zia7d6ggldfaw0m63ny5479zr4-qtbase-6.10.0/lib/libQt6Core.so.6
#20 0x00007fb146e9a97a in start_thread () from /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libc.so.6
#21 0x00007fb146f22d2c in __clone3 () from /nix/store/rcp9sdrrq8sfxkm5zdykglx7hd2gzbfy-glibc-2.40-66/lib/libc.so.6



---------------
systemd journal
---------------



Nov 22 16:43:01 spectacle[44054]: Using Qt multimedia with FFmpeg version 8.0 GPL version 3 or later
Nov 22 16:43:01 spectacle[44054]: Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
Nov 22 16:43:02 spectacle[44054]: libva info: VA-API version 1.22.0
Nov 22 16:43:02 spectacle[44054]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Nov 22 16:43:02 spectacle[44054]: libva info: Found init function __vaDriverInit_1_22
Nov 22 16:43:02 spectacle[44054]: libva info: va_openDriver() returns 0
Nov 22 16:43:02 spectacle[44054]: VAAPI: Mesa Gallium driver 25.3.0 for AMD Radeon Pro W7600 (radeonsi, navi33, LLVM 21.1.2, DRM 3.61, 6.12.58) in use for device "/dev/dri/renderD129"
Nov 22 16:43:02 spectacle[44054]: libva info: VA-API version 1.22.0
Nov 22 16:43:02 spectacle[44054]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Nov 22 16:43:02 spectacle[44054]: libva info: Found init function __vaDriverInit_1_22
Nov 22 16:43:02 spectacle[44054]: libva info: va_openDriver() returns 0
Nov 22 16:43:02 spectacle[44054]: libva info: VA-API version 1.22.0
Nov 22 16:43:02 spectacle[44054]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Nov 22 16:43:02 spectacle[44054]: libva info: Found init function __vaDriverInit_1_22
Nov 22 16:43:02 spectacle[44054]: libva info: va_openDriver() returns 0
Nov 22 16:43:02 spectacle[44054]: libva info: VA-API version 1.22.0
Nov 22 16:43:02 spectacle[44054]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Nov 22 16:43:02 spectacle[44054]: libva info: Found init function __vaDriverInit_1_22
Nov 22 16:43:02 spectacle[44054]: libva info: va_openDriver() returns 0
Nov 22 16:43:02 spectacle[44054]: libva info: VA-API version 1.22.0
Nov 22 16:43:02 spectacle[44054]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Nov 22 16:43:02 spectacle[44054]: libva info: Found init function __vaDriverInit_1_22
Nov 22 16:43:02 spectacle[44054]: libva info: va_openDriver() returns 0
Nov 22 16:43:02 spectacle[44054]: libva info: VA-API version 1.22.0
Nov 22 16:43:02 spectacle[44054]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Nov 22 16:43:02 spectacle[44054]: libva info: Found init function __vaDriverInit_1_22
Nov 22 16:43:02 spectacle[44054]: libva info: va_openDriver() returns 0
Nov 22 16:43:02 spectacle[44054]: libva info: VA-API version 1.22.0
Nov 22 16:43:02 spectacle[44054]: libva info: Trying to open /run/opengl-driver/lib/dri/radeonsi_drv_video.so
Nov 22 16:43:02 spectacle[44054]: libva info: Found init function __vaDriverInit_1_22
Nov 22 16:43:02 spectacle[44054]: libva info: va_openDriver() returns 0
Nov 22 16:43:02 kded6[39706]: Registering ":1.277/StatusNotifierItem" to system tray
Nov 22 16:43:02 spectacle[44054]: [libvpx-vp9 @ 0x7feaa4028b80] v1.15.2
Nov 22 16:43:02 spectacle[44054]: eglChooseConfig returned this many configs: 1
Nov 22 16:43:14 kded6[39706]: Service  ":1.277" unregistered
Nov 22 16:43:14 spectacle[44054]: copy() QUrl("file:///tmp/Spectacle.OASiRQ/Screencast_20251122_164302.webm") to QUrl("file:///home/michaili/Videos/Screencasts/Screencast_20251122_164302.webm") mode= -1
Nov 22 16:43:14 spectacle[44054]: Input #0, matroska,webm, from '/home/michaili/Videos/Screencasts/Screencast_20251122_164302.webm':
Nov 22 16:43:14 spectacle[44054]:   Metadata:
Nov 22 16:43:14 spectacle[44054]:     ENCODER         : Lavf62.3.100
Nov 22 16:43:14 spectacle[44054]:   Duration: 00:00:11.61, start: 0.017000, bitrate: 693 kb/s
Nov 22 16:43:14 spectacle[44054]:   Stream #0:0: Video: vp9 (Profile 0), yuv420p(tv), 1892x447, SAR 1:1 DAR 1892:447, 60 fps, 60 tbr, 1k tbn, start 0.017000
Nov 22 16:43:14 spectacle[44054]:     Metadata:
Nov 22 16:43:14 spectacle[44054]:       DURATION        : 00:00:11.613000000
Nov 22 16:43:14 spectacle[44054]: KCrash: Application '.spectacle-wrapped' crashing... crashRecursionCounter = 2
Nov 22 16:43:14 systemd-coredump[45519]: Process 44054 (.spectacle-wrap) of user 1000 terminated abnormally with signal 11/SEGV, processing...
Nov 22 16:43:14 systemd[1]: Started Process Core Dump (PID 45519/UID 0).
Nov 22 16:43:14 systemd[1]: Started Pass systemd-coredump journal entries to relevant user for potential DrKonqi handling.
Nov 22 16:43:15 systemd-coredump[45520]: Process 44054 (.spectacle-wrap) of user 1000 dumped core.
                                         
                                         Module libGL.so.1 without build-id.
                                         Module libdisplay-info.so.3 without build-id.
                                         Module libXrandr.so.2 without build-id.
                                         Module libwebpdemux.so.2 without build-id.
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
                                         Module libde265.so without build-id.
                                         Module libheif.so.1 without build-id.
                                         Module libdeflate.so.0 without build-id.
                                         Module libImath-3_2.so.30 without build-id.
                                         Module libOpenEXRCore-3_3.so.32 without build-id.
                                         Module libIex-3_3.so.32 without build-id.
                                         Module libIlmThread-3_3.so.32 without build-id.
                                         Module libOpenEXR-3_3.so.32 without build-id.
                                         Module libyuv.so without build-id.
                                         Module libavif.so.16 without build-id.
                                         Module libjpeg.so.62 without build-id.
                                         Module libspa-journal.so without build-id.
                                         Module libspa-support.so without build-id.
                                         Module libpciaccess.so.0 without build-id.
                                         Module libdrm_intel.so.1 without build-id.
                                         Module libdrm_amdgpu.so.1 without build-id.
                                         Module libxshmfence.so.1 without build-id.
                                         Module libxcb-sync.so.1 without build-id.
                                         Module libsensors.so.5 without build-id.
                                         Module libxcb-present.so.0 without build-id.
                                         Module libxcb-dri3.so.0 without build-id.
                                         Module libX11-xcb.so.1 without build-id.
                                         Module libXrender.so.1 without build-id.
                                         Module libXcursor.so.1 without build-id.
                                         Module libselinux.so.1 without build-id.
                                         Module libpsl.so.5 without build-id.
                                         Module libssh2.so.1 without build-id.
                                         Module libnghttp2.so.14 without build-id.
                                         Module libngtcp2.so.16 without build-id.
                                         Module libngtcp2_crypto_ossl.so.0 without build-id.
                                         Module libnghttp3.so.9 without build-id.
                                         Module libcares.so.2 without build-id.
                                         Module libFLAC.so.14 without build-id.
                                         Module libatomic.so.1 without build-id.
                                         Module libduktape.so.207 without build-id.
                                         Module libsndfile.so.1 without build-id.
                                         Module libimobiledevice-glue-1.0.so.0 without build-id.
                                         Module libusbmuxd-2.0.so.7 without build-id.
                                         Module libcjson.so.1 without build-id.
                                         Module libmbedcrypto.so.16 without build-id.
                                         Module libnettle.so.8 without build-id.
                                         Module libhogweed.so.6 without build-id.
                                         Module libtasn1.so.6 without build-id.
                                         Module libunistring.so.5 without build-id.
                                         Module libidn2.so.0 without build-id.
                                         Module libp11-kit.so.0 without build-id.
                                         Module libmpg123.so.0 without build-id.
                                         Module libnuma.so.1 without build-id.
                                         Module libogg.so.0 without build-id.
                                         Module libvmaf.so.3 without build-id.
                                         Module libsharpyuv.so.0 without build-id.
                                         Module libsoxr.so.0 without build-id.
                                         Module libgfortran.so.5 without build-id.
                                         Module libgraphite2.so.3 without build-id.
                                         Module libexpat.so.1 without build-id.
                                         Module libcap.so.2 without build-id.
                                         Module libpcre2-8.so.0 without build-id.
                                         Module libpxbackend-1.0.so without build-id.
                                         Module libbrotlicommon.so.1 without build-id.
                                         Module libkeyutils.so.1 without build-id.
                                         Module libkrb5support.so.0 without build-id.
                                         Module libcom_err.so.3 without build-id.
                                         Module libk5crypto.so.3 without build-id.
                                         Module libkrb5.so.3 without build-id.
                                         Module libpulsecommon-17.0.so without build-id.
                                         Module libltdl.so.7 without build-id.
                                         Module libvorbisfile.so.3 without build-id.
                                         Module libplist-2.0.so.4 without build-id.
                                         Module libimobiledevice-1.0.so.6 without build-id.
                                         Module libzimg.so.2 without build-id.
                                         Module libvidstab.so.1.2 without build-id.
                                         Module libass.so.9 without build-id.
                                         Module libfribidi.so.0 without build-id.
                                         Module libssh.so.4 without build-id.
                                         Module libsrt.so.1.5 without build-id.
                                         Module librist.so.4 without build-id.
                                         Module libgnutls.so.30 without build-id.
                                         Module libgmp.so.10 without build-id.
                                         Module libbluray.so.2 without build-id.
                                         Module libopenmpt.so.0 without build-id.
                                         Module libbz2.so.1 without build-id.
                                         Module libxml2.so.16 without build-id.
                                         Module libvdpau.so.1 without build-id.
                                         Module libxvidcore.so.4 without build-id.
                                         Module libx265.so.215 without build-id.
                                         Module libx264.so.164 without build-id.
                                         Module libwebp.so.7 without build-id.
                                         Module libvorbisenc.so.2 without build-id.
                                         Module libvorbis.so.0 without build-id.
                                         Module libtheoradec.so.2 without build-id.
                                         Module libtheoraenc.so.2 without build-id.
                                         Module libSvtAv1Enc.so.3 without build-id.
                                         Module libspeex.so.1 without build-id.
                                         Module libopus.so.0 without build-id.
                                         Module libopenjp2.so.7 without build-id.
                                         Module liboapv.so.2 without build-id.
                                         Module libmp3lame.so.0 without build-id.
                                         Module libaom.so.3 without build-id.
                                         Module libzvbi.so.0 without build-id.
                                         Module libdav1d.so.7 without build-id.
                                         Module liblzma.so.5 without build-id.
                                         Module libwebpmux.so.3 without build-id.
                                         Module libvpx.so.11 without build-id.
                                         Module libswresample.so.6 without build-id.
                                         Module libopenblas.so.0 without build-id.
                                         Module libOpenCL.so.1 without build-id.
                                         Module libGLdispatch.so.0 without build-id.
                                         Module libXext.so.6 without build-id.
                                         Module libpcre2-16.so.0 without build-id.
                                         Module libb2.so.1 without build-id.
                                         Module libdouble-conversion.so.3 without build-id.
                                         Module libicudata.so.76 without build-id.
                                         Module libicuuc.so.76 without build-id.
                                         Module libicui18n.so.76 without build-id.
                                         Module libfreetype.so.6 without build-id.
                                         Module libmd4c.so.0 without build-id.
                                         Module libharfbuzz.so.0 without build-id.
                                         Module libpng16.so.16 without build-id.
                                         Module libfontconfig.so.1 without build-id.
                                         Module libvulkan.so without build-id.
                                         Module libproxy.so.1 without build-id.
                                         Module libz.so.1 without build-id.
                                         Module libzstd.so.1 without build-id.
                                         Module libbrotlidec.so.1 without build-id.
                                         Module libgssapi_krb5.so.2 without build-id.
                                         Module libva.so.2 without build-id.
                                         Module libva-drm.so.2 without build-id.
                                         Module libpipewire-0.3.so.0 without build-id.
                                         Module libEGL.so.1 without build-id.
                                         Module libpulse.so.0 without build-id.
                                         Module libxcb-keysyms.so.1 without build-id.
                                         Module libXfixes.so.3 without build-id.
                                         Module libxcb-res.so.0 without build-id.
                                         Module libcanberra.so.0 without build-id.
                                         Module libffi.so.8 without build-id.
                                         Module libswscale.so.9 without build-id.
                                         Module libgbm.so.1 without build-id.
                                         Module libavfilter.so.11 without build-id.
                                         Module libavformat.so.62 without build-id.
                                         Module libavutil.so.60 without build-id.
                                         Module libavcodec.so.62 without build-id.
                                         Module libdrm.so.2 without build-id.
                                         Module libepoxy.so.0 without build-id.
                                         Module libZXing.so.3 without build-id.
                                         Module libgomp.so.1 without build-id.
                                         Module libattr.so.1 without build-id.
                                         Module libacl.so.1 without build-id.
                                         Module libxcb-render-util.so.0 without build-id.
                                         Module libXdmcp.so.6 without build-id.
                                         Module libXau.so.6 without build-id.
                                         Module libgcc_s.so.1 without build-id.
                                         Module libstdc++.so.6 without build-id.
                                         Module libopencv_core.so.412 without build-id.
                                         Module libOpenGL.so.0 without build-id.
                                         Module libGLX.so.0 without build-id.
                                         Module libX11.so.6 without build-id.
                                         Module libxkbcommon.so.0 without build-id.
                                         Module libxcb.so.1 without build-id.
                                         Module libxcb-shm.so.0 without build-id.
                                         Module libxcb-shape.so.0 without build-id.
                                         Module libxcb-render.so.0 without build-id.
                                         Module libopencv_imgproc.so.412 without build-id.
                                         Module libxcb-randr.so.0 without build-id.
                                         Module libxcb-util.so.1 without build-id.
                                         Module libxcb-cursor.so.0 without build-id.
                                         Module libxcb-image.so.0 without build-id.
                                         Module libxcb-xfixes.so.0 without build-id.
                                         Stack trace of thread 45516:
                                         #0  0x00007febf409caac __pthread_kill_implementation (libc.so.6 + 0x9caac)
                                         #1  0x00007febf404190e raise (libc.so.6 + 0x4190e)
                                         #2  0x00007febf9710703 _ZN6KCrash19defaultCrashHandlerEi (libKF6Crash.so.6 + 0x5703)
                                         #3  0x00007febf40419c0 __restore_rt (libc.so.6 + 0x419c0)
                                         #4  0x00007febf51afca4 _ZN14QReadWriteLock14tryLockForReadE14QDeadlineTimer (libQt6Core.so.6 + 0x3afca4)
                                         #5  0x00007feadef5d334 _ZN18QFFmpegVideoBuffer22ensureTextureConverterER4QRhi (libffmpegmediaplugin.so + 0x6d334)
                                         #6  0x00007feadef5d5ed _ZN18QFFmpegVideoBuffer20initTextureConverterER4QRhi (libffmpegmediaplugin.so + 0x6d5ed)
                                         #7  0x00007feadef56ce3 _ZN16QFFmpegVideoSink19onVideoFrameChangedERK11QVideoFrame (libffmpegmediaplugin.so + 0x66ce3)
                                         #8  0x00007febf76e32f8 _ZN18QPlatformVideoSink13setVideoFrameERK11QVideoFrame (libQt6Multimedia.so.6 + 0xa92f8)
                                         #9  0x00007feadef70a37 _ZN7QFFmpeg13VideoRenderer14renderInternalENS_5FrameE (libffmpegmediaplugin.so + 0x80a37)
                                         #10 0x00007feadef6ad31 _ZN7QFFmpeg8Renderer10doNextStepEv (libffmpegmediaplugin.so + 0x7ad31)
                                         #11 0x00007feadef63444 _ZN9QtPrivate15QCallableObjectIMN7QFFmpeg8RendererEFvNS1_5FrameEENS_4ListIJS3_EEEvE4implEiPNS_15QSlotObjectBaseEP7QObjectPPvPb (libffmpegmediaplugin.so + 0x73444)
                                         #12 0x00007febf501cafa _ZN7QObject5eventEP6QEvent (libQt6Core.so.6 + 0x21cafa)
                                         #13 0x00007febf79a4a4d _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a4a4d)
                                         #14 0x00007febf4fbd0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1bd0c8)
                                         #15 0x00007febf4fc086d _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt6Core.so.6 + 0x1c086d)
                                         #16 0x00007febf52fcfbf _ZL23postEventSourceDispatchP8_GSourcePFiPvES1_ (libQt6Core.so.6 + 0x4fcfbf)
                                         #17 0x00007febf05889ed g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x629ed)
                                         #18 0x00007febf058be78 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65e78)
                                         #19 0x00007febf058c70f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                                         #20 0x00007febf52fc673 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4fc673)
                                         #21 0x00007febf4fcae93 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cae93)
                                         #22 0x00007febf50f7a29 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2f7a29)
                                         #23 0x00007febf51a8c9c _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a8c9c)
                                         #24 0x00007febf409a97a start_thread (libc.so.6 + 0x9a97a)
                                         #25 0x00007febf4122d2c __clone3 (libc.so.6 + 0x122d2c)

                                         [... several irrelevant-looking stack traces omitted due to 65k character limit on this field on GitHub...]

                                         Stack trace of thread 44054:
                                         #0  0x00007febf4114a10 ppoll (libc.so.6 + 0x114a10)
                                         #1  0x00007febf058bf68 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65f68)
                                         #2  0x00007febf058c70f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                                         #3  0x00007febf52fc673 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4fc673)
                                         #4  0x00007febf4fcae93 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cae93)
                                         #5  0x00007febf4fc5d81 _ZN16QCoreApplication4execEv (libQt6Core.so.6 + 0x1c5d81)
                                         #6  0x000055be8c45ce1a main (/nix/store/6x0f3ki9hrniimykpfbaby4j2vmkzm8x-spectacle-6.5.2/bin/.spectacle-wrapped + 0x71e1a)
                                         #7  0x00007febf402a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                         #8  0x00007febf402a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                         #9  0x000055be8c45d905 _start (/nix/store/6x0f3ki9hrniimykpfbaby4j2vmkzm8x-spectacle-6.5.2/bin/.spectacle-wrapped + 0x72905)
                                         
                                         Stack trace of thread 45517:
                                         #0  0x00007febf4097389 __futex_abstimed_wait_common (libc.so.6 + 0x97389)
                                         #1  0x00007febf4099e1e pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x99e1e)
                                         #2  0x00007febf2df932b ff_thread_receive_frame (libavcodec.so.62 + 0x7f932b)
                                         #3  0x00007febf2909c34 decode_receive_frame_internal (libavcodec.so.62 + 0x309c34)
                                         #4  0x00007febf290a04c avcodec_send_packet (libavcodec.so.62 + 0x30a04c)
                                         #5  0x00007feadef680b3 _ZN7QFFmpeg13StreamDecoder11decodeMediaENS_6PacketE (libffmpegmediaplugin.so + 0x780b3)
                                         #6  0x00007feadef68a1e _ZN7QFFmpeg13StreamDecoder10doNextStepEv (libffmpegmediaplugin.so + 0x78a1e)
                                         #7  0x00007feadef631c4 _ZN9QtPrivate15QCallableObjectIMN7QFFmpeg13StreamDecoderEFvNS1_6PacketEENS_4ListIJS3_EEEvE4implEiPNS_15QSlotObjectBaseEP7QObjectPPvPb (libffmpegmediaplugin.so + 0x731c4)
                                         #8  0x00007febf501cafa _ZN7QObject5eventEP6QEvent (libQt6Core.so.6 + 0x21cafa)
                                         #9  0x00007febf79a4a4d _ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent (libQt6Widgets.so.6 + 0x1a4a4d)
                                         #10 0x00007febf4fbd0c8 _ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent (libQt6Core.so.6 + 0x1bd0c8)
                                         #11 0x00007febf4fc086d _ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData (libQt6Core.so.6 + 0x1c086d)
                                         #12 0x00007febf52fcfbf _ZL23postEventSourceDispatchP8_GSourcePFiPvES1_ (libQt6Core.so.6 + 0x4fcfbf)
                                         #13 0x00007febf05889ed g_main_context_dispatch_unlocked (libglib-2.0.so.0 + 0x629ed)
                                         #14 0x00007febf058be78 g_main_context_iterate_unlocked.isra.0 (libglib-2.0.so.0 + 0x65e78)
                                         #15 0x00007febf058c70f g_main_context_iteration (libglib-2.0.so.0 + 0x6670f)
                                         #16 0x00007febf52fc673 _ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE (libQt6Core.so.6 + 0x4fc673)
                                         #17 0x00007febf4fcae93 _ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE (libQt6Core.so.6 + 0x1cae93)
                                         #18 0x00007febf50f7a29 _ZN7QThread4execEv (libQt6Core.so.6 + 0x2f7a29)
                                         #19 0x00007febf51a8c9c _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x3a8c9c)
                                         #20 0x00007febf409a97a start_thread (libc.so.6 + 0x9a97a)
                                         #21 0x00007febf4122d2c __clone3 (libc.so.6 + 0x122d2c)

                                         Stack trace of thread 45515:
                                         #0  0x00007febf411e11d ioctl (libc.so.6 + 0x11e11d)
                                         #1  0x00007febf5510e90 drmIoctl (libdrm.so.2 + 0x8e90)
                                         #2  0x00007febf551433c drmCommandWriteRead (libdrm.so.2 + 0xc33c)
                                         #3  0x00007feb22a4899f amdgpu_bo_alloc (libdrm_amdgpu.so.1 + 0x399f)
                                         #4  0x00007fea4df8d3d4 radv_amdgpu_winsys_bo_create (libvulkan_radeon.so + 0x18d3d4)
                                         #5  0x00007fea4decd998 radv_bo_create (libvulkan_radeon.so + 0xcd998)
                                         #6  0x00007fea4df091df radv_alloc_memory (libvulkan_radeon.so + 0x1091df)
                                         #7  0x00007febf144e166 alloc_mem.isra.0 (libavutil.so.60 + 0x4e166)
                                         #8  0x00007febf14596b1 vulkan_pool_alloc (libavutil.so.60 + 0x596b1)
                                         #9  0x00007febf142afa0 av_buffer_pool_get (libavutil.so.60 + 0x2afa0)
                                         #10 0x00007febf144cde5 vulkan_get_buffer (libavutil.so.60 + 0x4cde5)
                                         #11 0x00007febf143f4b3 av_hwframe_get_buffer (libavutil.so.60 + 0x3f4b3)
                                         #12 0x00007febf31a6c66 ff_vk_decode_prepare_frame (libavcodec.so.62 + 0xba6c66)
                                         #13 0x00007febf31b712e vk_vp9_start_frame (libavcodec.so.62 + 0xbb712e)
                                         #14 0x00007febf309aa6f vp9_decode_frame (libavcodec.so.62 + 0xa9aa6f)
                                         #15 0x00007febf29098bd ff_decode_receive_frame_internal (libavcodec.so.62 + 0x3098bd)
                                         #16 0x00007febf2df98c8 frame_worker_thread (libavcodec.so.62 + 0x7f98c8)
                                         #17 0x00007febf409a97a start_thread (libc.so.6 + 0x9a97a)
                                         #18 0x00007febf4122d2c __clone3 (libc.so.6 + 0x122d2c)
                                         ELF object binary architecture: AMD x86-64
Nov 22 16:43:15 systemd[1]: systemd-coredump@4-20745-45519_45819-0.service: Deactivated successfully.
Nov 22 16:43:15 systemd[1]: systemd-coredump@4-20745-45519_45819-0.service: Consumed 1.146s CPU time, 1G memory peak, 5.4M read from disk, 44.3M written to disk.
Nov 22 16:43:15 systemd[1947]: app-org.kde.spectacle.service: Main process exited, code=dumped, status=11/SEGV
Nov 22 16:43:15 systemd[1947]: app-org.kde.spectacle.service: Failed with result 'core-dump'.
Nov 22 16:43:15 systemd[1947]: app-org.kde.spectacle.service: Consumed 18.539s CPU time, 570M memory peak.
```
### Additional context

Spectacle/VAAPI is using my AMD Radeon PRO W7600 (a RDNA 3 gpu) for encoding the video.

The backtrace suggests this may be qt's multimedia module is problematic, rather than being Spectacle's fault. I'm not familiar with any other programs that use qt multimedia to try screen recording on. I tried recording videos with OBS (also using VAAPI) though and it works fine there.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.58, NixOS, 25.11 (Xantusia), 25.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.3
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/michaili/.config/nix/nix.conf:/nix/store/vwyd3hrw06q6f25jgsslpfhabs6lw7wy-plasma-workspace-6.5.2/etc/xdg/nix/nix.conf:/nix/store/w9i942z53higqs88mimzclswl3nvs9ia-kglobalacceld-6.5.2/etc/xdg/nix/nix.conf:/nix/store/36y5iwi59cif5y984xmhniggm8kiq0g6-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/michaili/.config/kdedefaults/nix/nix.conf:/nix/store/vwyd3hrw06q6f25jgsslpfhabs6lw7wy-plasma-workspace-6.5.2/etc/xdg/nix/nix.conf:/nix/store/w9i942z53higqs88mimzclswl3nvs9ia-kglobalacceld-6.5.2/etc/xdg/nix/nix.conf:/nix/store/36y5iwi59cif5y984xmhniggm8kiq0g6-baloo-6.20.0/etc/xdg/nix/nix.conf:/home/michaili/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/michaili/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/michaili/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/michaili/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/i6lm069c9din9v4ry6szspx5zrn0qzhv-lix-2.93.3/share`
 - nixpkgs: `/nix/store/hvbchykq5nm45dk74dxmxifnxxip7v9v-input-farm/nixpkgs`

### Notify maintainers

@K900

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
GitHub: https://github.com/NixOS/nixpkgs/issues/464035
