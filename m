From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] ppsspp: 1.20.4 -> 2.0
Date: Thu, 10 Dec 2026 00:00:33 +0000
Message-ID: <600103.patch.d7c4d4de2d95@nixpkgs.nixlore.dev>
In-Reply-To: <600103@nixpkgs.nixlore.dev>
References: <600103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600103/commits/d7c4d4de2d959f5d5a1ac66e8f2f1c755e00d26b
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pp/ppsspp/fix-ffmpeg-6.patch | 170 ----------------------
 pkgs/by-name/pp/ppsspp/package.nix        | 137 +++++------------
 pkgs/top-level/aliases.nix                |   3 +
 pkgs/top-level/all-packages.nix           |  30 ----
 4 files changed, 41 insertions(+), 299 deletions(-)
 delete mode 100644 pkgs/by-name/pp/ppsspp/fix-ffmpeg-6.patch

diff --git a/pkgs/by-name/pp/ppsspp/fix-ffmpeg-6.patch b/pkgs/by-name/pp/ppsspp/fix-ffmpeg-6.patch
deleted file mode 100644
index fb7f41621539..000000000000
--- a/pkgs/by-name/pp/ppsspp/fix-ffmpeg-6.patch
+++ /dev/null
@@ -1,170 +0,0 @@
-Backported from <https://github.com/hrydgard/ppsspp/commit/930b7f644d74c74d9e58bf8e5300bf9ea9fb78a9>.
-
-Original author: Andrew Udvare <audvare@gmail.com>
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index bfd5e69035..f7c43800fa 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -117,6 +117,7 @@
- endif()
- 
- include(ccache)
-+include(CheckCXXSourceCompiles)
- include(GNUInstallDirs)
- 
- add_definitions(-DASSETS_DIR="${CMAKE_INSTALL_FULL_DATADIR}/ppsspp/assets/")
-@@ -949,6 +950,23 @@
- 	endif()
- 
- 	find_package(FFmpeg REQUIRED avcodec avformat avutil swresample swscale)
-+	# Check if we need to use avcodec_(alloc|free)_frame instead of av_frame_(alloc|free)
-+	# Check if we need to use const AVCodec
-+	set(CMAKE_REQUIRED_LIBRARIES avcodec;avformat)
-+	set(CMAKE_REQUIRED_FLAGS "-pedantic -Wall -Werror -Wno-unused-variable")
-+	check_cxx_source_compiles("extern \"C\" {
-+		#include <libavcodec/avcodec.h>
-+		#include <libavformat/avformat.h>
-+		}
-+		static AVCodecContext *s_codec_context = NULL;
-+		int main() {
-+			const AVCodec *codec = avcodec_find_encoder(s_codec_context->codec_id);
-+			return 0;
-+		}
-+		" HAVE_LIBAVCODEC_CONST_AVCODEC FAIL_REGEX "invalid conversion")
-+
-+	# Check if we need to use avcodec_alloc_context3 instead of stream->codec
-+	# Check if we need to use av_frame_get_buffer instead of avcodec_default_get_buffer
- endif(USE_FFMPEG)
- 
- find_package(ZLIB)
-@@ -2020,6 +2038,7 @@
- 	Core/ELF/PrxDecrypter.h
- 	Core/ELF/ParamSFO.cpp
- 	Core/ELF/ParamSFO.h
-+	Core/FFMPEGCompat.h
- 	Core/FileSystems/tlzrc.cpp
- 	Core/FileSystems/BlobFileSystem.cpp
- 	Core/FileSystems/BlobFileSystem.h
-@@ -2354,6 +2373,9 @@
- 
- if(FFmpeg_FOUND)
- 	target_compile_definitions(${CoreLibName} PRIVATE USE_FFMPEG=1)
-+	if (HAVE_LIBAVCODEC_CONST_AVCODEC)
-+		target_compile_definitions(${CoreLibName} PRIVATE HAVE_LIBAVCODEC_CONST_AVCODEC=1)
-+	endif()
- 	set_target_properties(${CoreLibName} PROPERTIES NO_SYSTEM_FROM_IMPORTED true)
- 	target_include_directories(${CoreLibName} BEFORE PUBLIC ${FFmpeg_INCLUDE_avcodec})
- 	target_link_libraries(${CoreLibName}
-diff --git a/Core/AVIDump.cpp b/Core/AVIDump.cpp
-index 7c9576d292..aa81165031 100644
---- a/Core/AVIDump.cpp
-+++ b/Core/AVIDump.cpp
-@@ -45,9 +45,7 @@
- #define av_frame_free avcodec_free_frame
- #endif
- 
--#if LIBAVFORMAT_VERSION_INT >= AV_VERSION_INT(59, 16, 100)
--#define AVCodec const AVCodec
--#endif
-+#include "FFMPEGCompat.h"
- 
- static AVFormatContext *s_format_context = nullptr;
- static AVCodecContext *s_codec_context = nullptr;
-diff --git a/Core/FFMPEGCompat.h b/Core/FFMPEGCompat.h
-new file mode 100644
-index 0000000000..fed3b1c853
---- /dev/null
-+++ b/Core/FFMPEGCompat.h
-@@ -1,0 +1,8 @@
-+#ifndef FFMPEG_COMPAT_H
-+#define FFMPEG_COMPAT_H
-+
-+#ifdef HAVE_LIBAVCODEC_CONST_AVCODEC
-+#define AVCodec const AVCodec
-+#endif
-+
-+#endif // FFMPEG_COMPAT_H
-diff --git a/Core/HLE/sceAtrac.cpp b/Core/HLE/sceAtrac.cpp
-index fe0e8a54de..f83d9ffdf1 100644
---- a/Core/HLE/sceAtrac.cpp
-+++ b/Core/HLE/sceAtrac.cpp
-@@ -129,10 +129,7 @@
- #include "libavcodec/avcodec.h"
- #include "libavutil/version.h"
- }
--
--#if LIBAVFORMAT_VERSION_INT >= AV_VERSION_INT(59, 16, 100)
--#define AVCodec const AVCodec
--#endif
-+#include "Core/FFMPEGCompat.h"
- 
- #endif // USE_FFMPEG
- 
-diff --git a/Core/HLE/sceMpeg.cpp b/Core/HLE/sceMpeg.cpp
-index d050d62f3d..8be78c73e0 100644
---- a/Core/HLE/sceMpeg.cpp
-+++ b/Core/HLE/sceMpeg.cpp
-@@ -113,9 +113,7 @@
- #include "libswscale/swscale.h"
- #include "libavcodec/avcodec.h"
- }
--#if LIBAVFORMAT_VERSION_INT >= AV_VERSION_INT(59, 16, 100)
--#define AVCodec const AVCodec
--#endif
-+#include "Core/FFMPEGCompat.h"
- static AVPixelFormat pmp_want_pix_fmt;
- 
- #endif
-diff --git a/Core/HW/MediaEngine.cpp b/Core/HW/MediaEngine.cpp
-index 0ed957edfd..7e8b37d4dc 100644
---- a/Core/HW/MediaEngine.cpp
-+++ b/Core/HW/MediaEngine.cpp
-@@ -56,9 +56,7 @@
- 
- #ifdef USE_FFMPEG
- 
--#if LIBAVFORMAT_VERSION_INT >= AV_VERSION_INT(59, 16, 100)
--#define AVCodec const AVCodec
--#endif
-+#include "Core/FFMPEGCompat.h"
- 
- static AVPixelFormat getSwsFormat(int pspFormat)
- {
-diff --git a/Core/HW/SimpleAudioDec.cpp b/Core/HW/SimpleAudioDec.cpp
-index 7994a7f402..80397bf6da 100644
---- a/Core/HW/SimpleAudioDec.cpp
-+++ b/Core/HW/SimpleAudioDec.cpp
-@@ -33,6 +33,7 @@
- #include "libavutil/samplefmt.h"
- #include "libavcodec/avcodec.h"
- }
-+#include "Core/FFMPEGCompat.h"
- 
- #endif  // USE_FFMPEG
- 
-diff --git a/Core/HW/SimpleAudioDec.h b/Core/HW/SimpleAudioDec.h
-index 52a78bf3b4..9bf2427a4a 100644
---- a/Core/HW/SimpleAudioDec.h
-+++ b/Core/HW/SimpleAudioDec.h
-@@ -33,10 +33,6 @@
- #include "libavutil/version.h"
- };
- 
--#if LIBAVFORMAT_VERSION_INT >= AV_VERSION_INT(59, 16, 100)
--#define AVCodec const AVCodec
--#endif
--
- #endif
- 
- // Wraps FFMPEG for audio decoding in a nice interface.
-@@ -90,6 +86,9 @@
- 	int wanted_resample_freq; // wanted resampling rate/frequency
- 
- 	AVFrame *frame_;
-+#if HAVE_LIBAVCODEC_CONST_AVCODEC // USE_FFMPEG is implied
-+	const
-+#endif
- 	AVCodec *codec_;
- 	AVCodecContext  *codecCtx_;
- 	SwrContext      *swrCtx_;
diff --git a/pkgs/by-name/pp/ppsspp/package.nix b/pkgs/by-name/pp/ppsspp/package.nix
index cdd6e34849dd..fdc7b96be759 100644
--- a/pkgs/by-name/pp/ppsspp/package.nix
+++ b/pkgs/by-name/pp/ppsspp/package.nix
@@ -1,13 +1,15 @@
 {
   lib,
-  SDL2,
+  sdl3,
+  sdl3-ttf,
   cmake,
   copyDesktopItems,
+  curl,
   fetchFromGitHub,
-  ffmpeg_6,
+  fontconfig,
+  fribidi,
   glew,
   libffi,
-  libsForQt5,
   libzip,
   libx11,
   makeDesktopItem,
@@ -20,42 +22,23 @@
   wayland,
   zlib,
 
-  enableQt ? false,
-  enableVulkan ? true,
-  forceWayland ? false,
-  useSystemFfmpeg ? false,
   useSystemSnappy ? true,
 }:
 
-let
-  # experimental, see https://github.com/hrydgard/ppsspp/issues/13845
-  vulkanWayland = enableVulkan && forceWayland;
-  inherit (libsForQt5) qtbase qtmultimedia wrapQtAppsHook;
-in
-# Only SDL frontend needs to specify whether to use Wayland
-assert forceWayland -> !enableQt;
 stdenv.mkDerivation (finalAttrs: {
-  pname =
-    "ppsspp"
-    + lib.optionalString enableQt "-qt"
-    + lib.optionalString (!enableQt) "-sdl"
-    + lib.optionalString forceWayland "-wayland";
-  version = "1.20.4";
+  pname = "ppsspp";
+  version = "2.0";
 
   src = fetchFromGitHub {
     owner = "hrydgard";
     repo = "ppsspp";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-SWGlclmKXLLMYMmdfXyp4/g/mB4KKSIJdB5M9GW9HzI=";
+    hash = "sha256-xRaFRH1BvMO3gMxl6u0Baa0wDX4CUI2L+XsWSmB8oTE=";
   };
 
-  patches = lib.optionals useSystemFfmpeg [
-    ./fix-ffmpeg-6.patch
-  ];
-
   postPatch = ''
-    substituteInPlace git-version.cmake --replace unknown ${finalAttrs.src.rev}
+    substituteInPlace git-version.cmake --replace unknown ${finalAttrs.src.tag}
     substituteInPlace UI/NativeApp.cpp --replace /usr/share $out/share
   '';
 
@@ -65,41 +48,30 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     python3
-  ]
-  ++ lib.optionals enableQt [ wrapQtAppsHook ];
+  ];
 
   buildInputs = [
-    SDL2
+    curl
+    fontconfig
+    fribidi
+    sdl3
+    sdl3-ttf
+    libffi
     libx11
     glew
     libzip
     zlib
-  ]
-  ++ lib.optionals useSystemFfmpeg [
-    ffmpeg_6
+    vulkan-loader
+    wayland
   ]
   ++ lib.optionals useSystemSnappy [
     snappy
-  ]
-  ++ lib.optionals enableQt [
-    qtbase
-    qtmultimedia
-  ]
-  ++ lib.optionals enableVulkan [ vulkan-loader ]
-  ++ lib.optionals vulkanWayland [
-    wayland
-    libffi
   ];
 
-  dontWrapQtApps = true;
-
   cmakeFlags = [
-    (lib.cmakeBool "HEADLESS" (!enableQt))
-    (lib.cmakeBool "USE_SYSTEM_FFMPEG" useSystemFfmpeg)
+    (lib.cmakeBool "HEADLESS" true)
     (lib.cmakeBool "USE_SYSTEM_LIBZIP" true)
     (lib.cmakeBool "USE_SYSTEM_SNAPPY" useSystemSnappy)
-    (lib.cmakeBool "USE_WAYLAND_WSI" vulkanWayland)
-    (lib.cmakeBool "USING_QT_UI" enableQt)
     (lib.cmakeFeature "OpenGL_GL_PREFERENCE" "GLVND")
   ];
 
@@ -117,61 +89,28 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  installPhase = lib.concatStringsSep "\n" (
-    [
-      "runHook preInstall"
-    ]
-    ++ [
-      "mkdir -p $out/share/{applications,ppsspp/bin,icons}"
-    ]
-    ++ (
-      if enableQt then
-        [
-          "install -Dm555 PPSSPPQt $out/share/ppsspp/bin/"
-        ]
-      else
-        [
-          "install -Dm555 PPSSPPHeadless $out/share/ppsspp/bin/"
-          "makeWrapper $out/share/ppsspp/bin/PPSSPPHeadless $out/bin/ppsspp-headless"
-          "install -Dm555 PPSSPPSDL $out/share/ppsspp/bin/"
-        ]
-    )
-    ++ [
-      "mv assets $out/share/ppsspp"
-      "mv ../icons/hicolor $out/share/icons"
-    ]
-    ++ [
-      "runHook postInstall"
-    ]
-  );
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/{applications,ppsspp/bin,icons}
+    install -Dm555 PPSSPPHeadless $out/share/ppsspp/bin/
+    makeWrapper $out/share/ppsspp/bin/PPSSPPHeadless $out/bin/ppsspp-headless
+    install -Dm555 PPSSPPSDL $out/share/ppsspp/bin/
+    mv assets $out/share/ppsspp
+    mv ../icons/hicolor $out/share/icons
+    makeWrapper $out/share/ppsspp/bin/PPSSPPSDL $out/bin/ppsspp --prefix LD_LIBRARY_PATH : ${
+      lib.makeLibraryPath [
+        curl
+        vulkan-loader
+      ]
+    };
 
-  postFixup =
-    let
-      wrapperArgs = lib.concatStringsSep " " (
-        lib.optionals enableVulkan [
-          "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ vulkan-loader ]}"
-        ]
-        ++ (
-          if enableQt then
-            [
-              "\${qtWrapperArgs[@]}"
-            ]
-          else
-            [
-              "--set SDL_VIDEODRIVER ${if forceWayland then "wayland" else "x11"}"
-            ]
-        )
-      );
-      binToBeWrapped = if enableQt then "PPSSPPQt" else "PPSSPPSDL";
-    in
-    "makeWrapper $out/share/ppsspp/bin/${binToBeWrapped} $out/bin/ppsspp ${wrapperArgs}";
+    runHook postInstall
+  '';
 
   meta = {
     homepage = "https://www.ppsspp.org/";
-    description =
-      "HLE Playstation Portable emulator, written in C++ ("
-      + (if enableQt then "Qt" else "SDL + headless")
-      + ")";
+    description = "HLE Playstation Portable emulator, written in C++";
     longDescription = ''
       PPSSPP is a PSP emulator, which means that it can run games and other
       software that was originally made for the Sony PSP.
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 542e7cfe2974..d3a843987d93 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2342,6 +2342,9 @@ mapAliases {
   powerdns = throw "'powerdns' has been renamed to/replaced by 'pdns'"; # Converted to throw 2025-10-27
   powwow = throw "'powwow' has been removed, since it's unmaintained since 2021 and doesn't build with glibc 2.42"; # Added 2025-09-28
   pplatex = throw "'pplatex' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-09-17
+  ppsspp-qt = ppsspp; # Added 2026-12-10
+  ppsspp-sdl = ppsspp; # Added 2026-12-10
+  ppsspp-sdl-wayland = ppsspp; # Added 2026-12-10
   pqos-wrapper = throw "'pqos-wrapper' has been removed, since it's unmaintained since 2022 and archived upstream"; # Added 2026-05-13
   prboom-plus = throw "'prboom-plus' has been removed since it is unmaintained upstream."; # Added 2025-09-14
   preload = throw "'preload' has been removed due to lack of usage and being broken since its introduction into nixpkgs"; # Added 2025-11-29
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b81ae5b6b9a9..dcadb5fd35c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1105,36 +1105,6 @@ with pkgs;
   fceux-qt5 = fceux.override { ___qtVersion = "5"; };
   fceux-qt6 = fceux.override { ___qtVersion = "6"; };
 
-  ppsspp-sdl =
-    let
-      argset = {
-        enableQt = false;
-        enableVulkan = true;
-        forceWayland = false;
-      };
-    in
-    ppsspp.override argset;
-
-  ppsspp-sdl-wayland =
-    let
-      argset = {
-        enableQt = false;
-        enableVulkan = false; # https://github.com/hrydgard/ppsspp/issues/13845
-        forceWayland = true;
-      };
-    in
-    ppsspp.override argset;
-
-  ppsspp-qt =
-    let
-      argset = {
-        enableQt = true;
-        enableVulkan = false; # https://github.com/hrydgard/ppsspp/issues/11628
-        forceWayland = false;
-      };
-    in
-    ppsspp.override argset;
-
   py65 = with python3.pkgs; toPythonApplication py65;
 
   rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
