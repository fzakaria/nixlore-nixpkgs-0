From: "blurrq" <blurrq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qmplay2: yt-dlp update
Date: Mon, 29 Jun 2026 01:06:55 +0000
Message-ID: <522179.c4828135934@nixpkgs.nixlore.dev>
In-Reply-To: <522179@nixpkgs.nixlore.dev>
References: <522179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522179#issuecomment-4828135934
X-GitHub-Login: blurrq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check changes for new version; Default qt is qt6 now, not check anymore:

-option(BUILD_WITH_QT6 "Build with Qt6" ${Qt6_FOUND})
+option(BUILD_WITH_QT6 "Build with Qt6" ON)[

So we need provide direct cmakeFlag for qt5.

[new dependencies](https://github.com/zaps166/QMPlay2#you-need-devel-packages):
- glslc (shaderc)
- libopenmpt,
- portaudio

P.S. portaudio only for windows:
```
if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
    set(DEFAULT_ALSA ON)
    set(DEFAULT_PORTAUDIO OFF)
elseif(ANDROID)
    set(DEFAULT_ALSA OFF)
    set(DEFAULT_PORTAUDIO OFF)
elseif(HAIKU)
    set(DEFAULT_ALSA OFF)
    set(DEFAULT_PORTAUDIO OFF)
else()
    set(DEFAULT_ALSA OFF)
    set(DEFAULT_PORTAUDIO ON)
endif()
```

Also i found missed dependencies:
- libx11
- pipewire
- rubberband

P.S. rubberband you add only at qt-6 but now i check qt-5 build 

```
-- Checking for module 'rubberband>=3.0.0'
--   No package 'rubberband' found
```

```
25.09.11

36:    find_package(PkgConfig REQUIRED)
38:    find_package(DummyPkgConfig REQUIRED)
42:    find_package(Qt6 6.1)
49:    find_package(Qt6Widgets 6.1 REQUIRED)
50:    find_package(Qt6Core5Compat 6.1 REQUIRED)
53:    find_package(Qt5Widgets 5.15.2 REQUIRED)
56:pkg_check_modules(LIBAVFORMAT REQUIRED libavformat>=58.12.100)
57:pkg_check_modules(LIBAVCODEC REQUIRED libavcodec>=58.18.100)
58:pkg_check_modules(LIBSWSCALE REQUIRED libswscale>=5.1.100)
59:pkg_check_modules(LIBAVUTIL REQUIRED libavutil>=56.14.100)
60:pkg_check_modules(LIBSWRESAMPLE REQUIRED libswresample>=3.1.100)
118:        find_package(Qt6OpenGL REQUIRED)
119:        find_package(Qt6OpenGLWidgets REQUIRED)
155:    pkg_check_modules(RUBBERBAND rubberband>=3.0.0)
208:    pkg_check_modules(LIBAVFILTER libavfilter>=8.44.100)
222:    find_package(TagLib)
237:    pkg_check_modules(LIBS_VAAPI libva>=1.1.0 libva-drm)
259:        pkg_check_modules(LIBAVDEVICE libavdevice)
269:    pkg_check_modules(LIBCD libcdio libcddb)
278:    find_package(GME)
284:    pkg_check_modules(LIBSIDPLAYFP libsidplayfp)
290:    pkg_check_modules(LIBPULSE libpulse-simple)
296:    pkg_check_modules(LIBPIPEWIRE libpipewire-0.3)
302:    pkg_check_modules(LIB_X11_XV x11 xv)
416:    find_library(APPKIT_LIBRARY AppKit)
417:    find_library(IOKIT_LIBRARY IOKit)
431:    find_package(${QT_PREFIX}DBus REQUIRED)
435:    find_package(${QT_PREFIX}Qml REQUIRED)
439:find_package(${QT_PREFIX}Svg REQUIRED)
```

```
26.06.27

36:    find_package(PkgConfig REQUIRED)
38:    find_package(DummyPkgConfig REQUIRED)
46:    find_package(Qt6Widgets 6.1 REQUIRED)
47:    find_package(Qt6Core5Compat 6.1 REQUIRED)
50:    find_package(Qt5Widgets 5.15.2 REQUIRED)
53:pkg_check_modules(LIBAVFORMAT REQUIRED libavformat>=58.12.100)
54:pkg_check_modules(LIBAVCODEC REQUIRED libavcodec>=58.18.100)
55:pkg_check_modules(LIBSWSCALE REQUIRED libswscale>=5.1.100)
56:pkg_check_modules(LIBAVUTIL REQUIRED libavutil>=56.14.100)
57:pkg_check_modules(LIBSWRESAMPLE REQUIRED libswresample>=3.1.100)
115:        find_package(Qt6OpenGL REQUIRED)
116:        find_package(Qt6OpenGLWidgets REQUIRED)
149:    pkg_check_modules(RUBBERBAND rubberband>=3.0.0)
199:    pkg_check_modules(LIBAVFILTER libavfilter>=8.44.100)
213:    find_package(TagLib)
228:    pkg_check_modules(LIBS_VAAPI libva>=1.1.0 libva-drm)
250:        pkg_check_modules(LIBAVDEVICE libavdevice)
260:    pkg_check_modules(LIBCD libcdio libcddb)
266:    pkg_check_modules(OPENMPT libopenmpt)
275:    find_package(GME)
281:    pkg_check_modules(LIBSIDPLAYFP libsidplayfp)
287:    pkg_check_modules(LIBPULSE libpulse-simple)
293:    pkg_check_modules(LIBPIPEWIRE libpipewire-0.3)
299:    pkg_check_modules(LIB_X11_XV x11 xv)
413:    find_library(APPKIT_LIBRARY AppKit)
414:    find_library(IOKIT_LIBRARY IOKit)
428:    find_package(${QT_PREFIX}DBus REQUIRED)
432:    find_package(${QT_PREFIX}Qml REQUIRED)
436:find_package(${QT_PREFIX}Svg REQUIRED)
```

diff 
```
--- old.nix     2026-06-29 03:30:56.127145498 +0300
+++ package.nix 2026-06-29 04:31:05.665591510 +0300
@@ -9,14 +9,18 @@
   game-music-emu,
   libxdmcp,
   libxv,
+  libx11, # libxv contains libx11 as build input but not as output, so add x11 clearly
   libass,
   libcddb,
   libcdio,
   libpulseaudio,
+  pipewire, # missed build input
+  libopenmpt,
   libsidplayfp,
-  libva,
+  libva, # contains both pkgConfigModules = [ "libva" "libva-drm" ]
   libxcb,
   ninja,
+  shaderc,
   pkg-config,
   qt5,
   qt6,
@@ -24,6 +28,7 @@
   vulkan-headers,
   vulkan-tools,
   rubberband,
+  yt-dlp,
   # Configurable options
   qtVersion ? "6", # Can be 5 or 6
 }:
@@ -47,12 +52,30 @@
     cp -va ${sources.qmvk.src}/* qmvk/
     chmod --recursive 744 qmvk
     popd
+
+    sed -i 's|QMPlay2Core\.getSettingsDir() + getYtDlpFileName()|"${lib.getExe yt-dlp}"|g' src/qmplay2/YouTubeDL.cpp
+    sed -i 's|if (!getCustomFilePath().isEmpty())|if (true) // nix managed|g' src/qmplay2/YouTubeDL.cpp
+    substituteInPlace src/qmplay2/YouTubeDL.cpp --replace-fail \
+        'tr("\"youtube-dl\" has been successfully updated!")' \
+        'tr("\"yt-dlp\" is managed by your package manager, please update your system")'
+
+    substituteInPlace src/gui/MainWidget.cpp \
+      --replace-fail \
+        'if (settings.getBool("AutoUpdates"))' \
+        'if (false) // nix disabled, updates are managed by nixpkgs'
+
+    grep -q '${lib.getExe yt-dlp}' src/qmplay2/YouTubeDL.cpp || {
+      echo "ERROR: yt-dlp path substitution failed, check YouTubeDL.cpp"
+      grep -n "getSettingsDir\|getYtDlpFileName\|m_ytDlPath" src/qmplay2/YouTubeDL.cpp
+      exit 1
+    }
   '';

   nativeBuildInputs = [
     cmake
     ninja
     pkg-config
+    shaderc
   ]
   ++ lib.optionals (qtVersion == "6") [ qt6.wrapQtAppsHook ]
   ++ lib.optionals (qtVersion == "5") [ qt5.wrapQtAppsHook ];
@@ -60,14 +83,19 @@
   buildInputs = [
     alsa-lib
     ffmpeg
+    yt-dlp
+    rubberband
     fribidi
     game-music-emu
     libxdmcp
     libxv
+    libx11
     libass
     libcddb
     libcdio
     libpulseaudio
+    pipewire
+    libopenmpt
     libsidplayfp
     libva
     libxcb
@@ -76,7 +104,6 @@
     vulkan-tools
   ]
   ++ lib.optionals (qtVersion == "6") [
-    rubberband
     qt6.qt5compat
     qt6.qtbase
     qt6.qtsvg
@@ -87,6 +114,10 @@
     qt5.qttools
   ];

+  cmakeFlags = lib.optionals (qtVersion == "5") [
+    (lib.cmakeBool "BUILD_WITH_QT6" false)
+  ];
+
   strictDeps = true;

   # Because we think it is better to use only lowercase letters!
```

[package.nix](https://github.com/user-attachments/files/29447671/package.txt)

sources
```
- e6a85ae3306867400b8700600152949656eb21f7 src/gui/Windows/qt/qtwinextras_submodule (v5.15.0-32-ge6a85ae)
 8864cdc896bbc2a9b6eb36b3218fc9ef57908d77 src/qmplay2/vulkan/headers (v1.4.350)
 26ef419a3b91bc11856c714b3b932c62db098bf9 src/qmvk (heads/master)
```
[sources.nix](https://github.com/user-attachments/files/29446949/sources.txt)
