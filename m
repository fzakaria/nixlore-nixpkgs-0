From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opn2bankeditor: 1.3 -> 1.3-unstable-2026-01-01
Date: Sat, 11 Apr 2026 16:26:57 +0000
Message-ID: <509024.patch.d881601fed0c@nixpkgs.nixlore.dev>
In-Reply-To: <509024@nixpkgs.nixlore.dev>
References: <509024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509024/commits/d881601fed0cd66be672879bbcb8962eb06bfa58
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...or-Look-for-system-installed-Rt-libs.patch | 200 ------------------
 pkgs/by-name/op/opn2bankeditor/package.nix    |  34 +--
 2 files changed, 17 insertions(+), 217 deletions(-)
 delete mode 100644 pkgs/by-name/op/opn2bankeditor/0001-opn2bankeditor-Look-for-system-installed-Rt-libs.patch

diff --git a/pkgs/by-name/op/opn2bankeditor/0001-opn2bankeditor-Look-for-system-installed-Rt-libs.patch b/pkgs/by-name/op/opn2bankeditor/0001-opn2bankeditor-Look-for-system-installed-Rt-libs.patch
deleted file mode 100644
index f62c3236b33f..000000000000
--- a/pkgs/by-name/op/opn2bankeditor/0001-opn2bankeditor-Look-for-system-installed-Rt-libs.patch
+++ /dev/null
@@ -1,200 +0,0 @@
-From 69c993dacc7dc0cb9d105c3dfa764cd7be5c343e Mon Sep 17 00:00:00 2001
-From: OPNA2608 <christoph.neidahl@gmail.com>
-Date: Sun, 13 Jun 2021 14:21:17 +0200
-Subject: [PATCH] Look for system-installed Rt libs
-
----
- CMakeLists.txt | 159 +++++++++++++++++++++++++++++++------------------
- 1 file changed, 102 insertions(+), 57 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f428dc4..18ba8c3 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -41,15 +41,6 @@ message("!! Optional feature summary:")
- message("!!   RtMidi: ${USE_RTMIDI}")
- message("!!   RtAudio: ${USE_RTAUDIO}")
- 
--if(USE_RTAUDIO)
--  if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
--    pkg_check_modules(JACK "jack")
--    message("!!   -- Jack driver: ${JACK_FOUND}")
--    pkg_check_modules(PULSEAUDIO "libpulse-simple")
--    message("!!   -- Pulseaudio driver: ${PULSEAUDIO_FOUND}")
--  endif()
--endif()
--
- if(ENABLE_PLOTS)
-   message("!!   Qwt: ${QWT_LIBRARY}")
- endif()
-@@ -198,65 +189,119 @@ elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
- endif()
- 
- if(USE_RTMIDI)
--  add_library(RtMidi STATIC "src/midi/external/rtmidi/RtMidi.cpp")
--  target_include_directories(RtMidi PUBLIC "src/midi/external/rtmidi")
--  if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
--    target_compile_definitions(RtMidi PUBLIC "__LINUX_ALSA__")
--    target_link_libraries(RtMidi PUBLIC "asound")
--  elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
--    target_compile_definitions(RtMidi PUBLIC "__WINDOWS_MM__")
--    target_link_libraries(RtMidi PUBLIC "winmm")
--  elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
--    target_compile_definitions(RtMidi PUBLIC "__MACOSX_CORE__")
--    find_library(COREMIDI_LIBRARY "CoreMIDI")
--    target_link_libraries(RtMidi PUBLIC "${COREMIDI_LIBRARY}")
-+  if(PKG_CONFIG_FOUND)
-+    pkg_check_modules(RTMIDI rtmidi)
-+    if(RTMIDI_FOUND)
-+      message("Using system-installed RtMidi found by pkg-config.")
-+      target_link_libraries(OPN2BankEditor PUBLIC ${RTMIDI_LDFLAGS})
-+      target_include_directories(OPN2BankEditor PUBLIC ${RTMIDI_INCLUDE_DIRS})
-+      target_compile_options(OPN2BankEditor PUBLIC ${RTMIDI_CFLAGS})
-+    endif()
-+  endif()
-+
-+  if(NOT RTMIDI_FOUND)
-+    find_library(RTMIDI_LIBRARY "rtmidi")
-+    find_path(RTMIDI_INCLUDE_DIRS "RtMidi.h")
-+    message("RtMidi library: ${RTMIDI_LIBRARY}")
-+    message("RtMidi header directory: ${RTMIDI_INCLUDE_DIRS}")
-+    if(NOT RTMIDI_LIBRARY-NOTFOUND AND NOT RTMIDI_INCLUDE_DIRS STREQUAL RTMIDI_INCLUDE_DIRS-NOTFOUND)
-+      message("Using system-installed RtMidi.")
-+      set(RTMIDI_FOUND TRUE)
-+      target_link_libraries(OPN2BankEditor PUBLIC ${RTMIDI_LIBRARY})
-+      target_include_directories(OPN2BankEditor PUBLIC ${RTMIDI_INCLUDE_DIRS})
-+    endif()
-+  endif()
-+
-+  if(NOT RTMIDI_FOUND)
-+    message("Using bundled RtMidi.")
-+    add_library(RtMidi STATIC "src/midi/external/rtmidi/RtMidi.cpp")
-+    target_include_directories(RtMidi PUBLIC "src/midi/external/rtmidi")
-+    if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
-+      target_compile_definitions(RtMidi PUBLIC "__LINUX_ALSA__")
-+      target_link_libraries(RtMidi PUBLIC "asound")
-+    elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
-+      target_compile_definitions(RtMidi PUBLIC "__WINDOWS_MM__")
-+      target_link_libraries(RtMidi PUBLIC "winmm")
-+    elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
-+      target_compile_definitions(RtMidi PUBLIC "__MACOSX_CORE__")
-+      find_library(COREMIDI_LIBRARY "CoreMIDI")
-+      target_link_libraries(RtMidi PUBLIC "${COREMIDI_LIBRARY}")
-+    endif()
-+    target_link_libraries(OPN2BankEditor PRIVATE RtMidi)
-   endif()
-+
-   target_sources(OPN2BankEditor PRIVATE "src/midi/midi_rtmidi.cpp")
-   target_compile_definitions(OPN2BankEditor PRIVATE "ENABLE_MIDI")
--  target_link_libraries(OPN2BankEditor PRIVATE RtMidi)
- endif()
- 
- if(USE_RTAUDIO)
--  add_library(RtAudio STATIC "src/audio/external/rtaudio/RtAudio.cpp")
--  target_include_directories(RtAudio PUBLIC "src/audio/external/rtaudio")
--  if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
--    target_compile_definitions(RtAudio PUBLIC "__LINUX_ALSA__")
--    target_link_libraries(RtAudio PUBLIC "asound")
--    if(JACK_FOUND)
--      target_compile_definitions(RtAudio PUBLIC "__UNIX_JACK__")
--      target_include_directories(RtAudio PUBLIC ${JACK_INCLUDE_DIRS})
--      link_directories(${JACK_LIBRARY_DIRS})
--      target_link_libraries(RtAudio PUBLIC ${JACK_LIBRARIES})
-+  if(PKG_CONFIG_FOUND)
-+    pkg_check_modules(RTAUDIO rtaudio)
-+    if(RTAUDIO_FOUND)
-+      message("Using system-installed RtAudio found by pkg-config.")
-+      target_link_libraries(OPN2BankEditor PUBLIC ${RTAUDIO_LDFLAGS})
-+      target_include_directories(OPN2BankEditor PUBLIC ${RTAUDIO_INCLUDE_DIRS})
-+      target_compile_options(OPN2BankEditor PUBLIC ${RTAUDIO_CFLAGS})
-     endif()
--    if(PULSEAUDIO_FOUND)
--      target_compile_definitions(RtAudio PUBLIC "__LINUX_PULSE__")
--      target_include_directories(RtAudio PUBLIC ${PULSEAUDIO_INCLUDE_DIRS})
--      link_directories(${PULSEAUDIO_LIBRARY_DIRS})
--      target_link_libraries(RtAudio PUBLIC ${PULSEAUDIO_LIBRARIES})
-+  endif()
-+
-+  if(NOT RTAUDIO_FOUND)
-+    find_library(RTAUDIO_LIBRARY "rtaudio")
-+    find_path(RTAUDIO_INCLUDE_DIRS "RtAudio.h")
-+    message("RtAudio library: ${RTAUDIO_LIBRARY}")
-+    message("RtAudio header directory: ${RTAUDIO_INCLUDE_DIRS}")
-+    if(NOT RTAUDIO_LIBRARY-NOTFOUND AND NOT RTAUDIO_INCLUDE_DIRS STREQUAL RTAUDIO_INCLUDE_DIRS-NOTFOUND)
-+      message("Using system-installed RtAudio.")
-+      set(RTAUDIO_FOUND TRUE)
-+      target_link_libraries(OPN2BankEditor PUBLIC ${RTAUDIO_LIBRARY})
-+      target_include_directories(OPN2BankEditor PUBLIC ${RTAUDIO_INCLUDE_DIRS})
-     endif()
--  elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
--    target_compile_definitions(RtAudio PUBLIC "__WINDOWS_DS__")
--    target_link_libraries(RtAudio PUBLIC "dsound" "ole32")
--    target_compile_definitions(RtAudio PUBLIC "__WINDOWS_WASAPI__")
--    target_link_libraries(RtAudio PUBLIC "ksguid")
--    target_compile_definitions(RtAudio PUBLIC "__WINDOWS_ASIO__")
--    target_include_directories(RtAudio PRIVATE
--      "src/audio/external/rtaudio/include")
--    target_sources(RtAudio PRIVATE
--      "src/audio/external/rtaudio/include/asio.cpp"
--      "src/audio/external/rtaudio/include/asiodrivers.cpp"
--      "src/audio/external/rtaudio/include/asiolist.cpp"
--      "src/audio/external/rtaudio/include/iasiothiscallresolver.cpp")
--  elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
--    target_compile_definitions(RtAudio PUBLIC "__MACOSX_CORE__")
--    find_library(COREAUDIO_LIBRARY "CoreAudio")
--    target_link_libraries(RtAudio PUBLIC "${COREAUDIO_LIBRARY}")
--    find_library(COREFOUNDATION_LIBRARY "CoreFoundation")
--    target_link_libraries(RtAudio PUBLIC "${COREFOUNDATION_LIBRARY}")
-   endif()
-+
-+  if(NOT RTAUDIO_FOUND)
-+    message("Using bundled RtAudio.")
-+    add_library(RtAudio STATIC "src/audio/external/rtaudio/RtAudio.cpp")
-+    target_include_directories(RtAudio PUBLIC "src/audio/external/rtaudio")
-+    if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
-+      target_compile_definitions(RtAudio PUBLIC "__LINUX_ALSA__")
-+      target_link_libraries(RtAudio PUBLIC "asound")
-+      if(JACK_FOUND)
-+        target_compile_definitions(RtAudio PUBLIC "__UNIX_JACK__")
-+        target_include_directories(RtAudio PUBLIC ${JACK_INCLUDE_DIRS})
-+        link_directories(${JACK_LIBRARY_DIRS})
-+        target_link_libraries(RtAudio PUBLIC ${JACK_LIBRARIES})
-+      endif()
-+      if(PULSEAUDIO_FOUND)
-+        target_compile_definitions(RtAudio PUBLIC "__LINUX_PULSE__")
-+        target_include_directories(RtAudio PUBLIC ${PULSEAUDIO_INCLUDE_DIRS})
-+        link_directories(${PULSEAUDIO_LIBRARY_DIRS})
-+        target_link_libraries(RtAudio PUBLIC ${PULSEAUDIO_LIBRARIES})
-+      endif()
-+    elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
-+      target_compile_definitions(RtAudio PUBLIC "__WINDOWS_DS__")
-+      target_link_libraries(RtAudio PUBLIC "dsound" "ole32")
-+      target_compile_definitions(RtAudio PUBLIC "__WINDOWS_WASAPI__")
-+      target_link_libraries(RtAudio PUBLIC "ksguid")
-+      target_compile_definitions(RtAudio PUBLIC "__WINDOWS_ASIO__")
-+      target_include_directories(RtAudio PRIVATE
-+        "src/audio/external/rtaudio/include")
-+      target_sources(RtAudio PRIVATE
-+        "src/audio/external/rtaudio/include/asio.cpp"
-+        "src/audio/external/rtaudio/include/asiodrivers.cpp"
-+        "src/audio/external/rtaudio/include/asiolist.cpp"
-+        "src/audio/external/rtaudio/include/iasiothiscallresolver.cpp")
-+    elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
-+      target_compile_definitions(RtAudio PUBLIC "__MACOSX_CORE__")
-+      find_library(COREAUDIO_LIBRARY "CoreAudio")
-+      target_link_libraries(RtAudio PUBLIC "${COREAUDIO_LIBRARY}")
-+      find_library(COREFOUNDATION_LIBRARY "CoreFoundation")
-+      target_link_libraries(RtAudio PUBLIC "${COREFOUNDATION_LIBRARY}")
-+    endif()
-+    target_link_libraries(OPN2BankEditor PRIVATE RtAudio)
-+  endif()
-+
-   target_sources(OPN2BankEditor PRIVATE "src/audio/ao_rtaudio.cpp")
-   target_compile_definitions(OPN2BankEditor PRIVATE "ENABLE_AUDIO_TESTING")
--  target_link_libraries(OPN2BankEditor PRIVATE RtAudio)
- endif()
- 
- add_executable(measurer_tool
--- 
-2.29.3
-
diff --git a/pkgs/by-name/op/opn2bankeditor/package.nix b/pkgs/by-name/op/opn2bankeditor/package.nix
index 109e12adc6cf..74e6a0e6df99 100644
--- a/pkgs/by-name/op/opn2bankeditor/package.nix
+++ b/pkgs/by-name/op/opn2bankeditor/package.nix
@@ -3,9 +3,9 @@
   lib,
   fetchFromGitHub,
   unstableGitUpdater,
-  dos2unix,
   cmake,
   pkg-config,
+  # No Qt6 yet: https://github.com/Wohlstand/OPN2BankEditor/issues/126
   libsForQt5,
   rtaudio,
   rtmidi,
@@ -13,25 +13,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "opn2bankeditor";
-  version = "1.3";
+  version = "1.3-unstable-2026-01-01";
 
   src = fetchFromGitHub {
     owner = "Wohlstand";
     repo = "opn2bankeditor";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-YigxCgGIjOrwDxNgcIwiW8d3qHlDyA7o0vUUb5SpKlo=";
+    rev = "0371db0867ac23f49e8d160f9fd3163cf1fe41a2";
+    fetchSubmodules = true;
+    hash = "sha256-+BgvzZoGAh9KlKjAyn7BsWnfGDB5njW8tJoFwtY0fCo=";
   };
 
-  prePatch = ''
-    dos2unix CMakeLists.txt
+  # https://github.com/Wohlstand/OPN2BankEditor/issues/125
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'cmake_minimum_required(VERSION 3.2)' 'cmake_minimum_required(VERSION 3.2...3.10)'
   '';
 
-  patches = [
-    ./0001-opn2bankeditor-Look-for-system-installed-Rt-libs.patch
-  ];
-
   nativeBuildInputs = [
-    dos2unix
     cmake
     pkg-config
     libsForQt5.qttools
@@ -40,21 +38,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libsForQt5.qtbase
-    libsForQt5.qwt6_1
+    libsForQt5.qwt
     rtaudio
     rtmidi
   ];
 
-  postPatch = ''
-    substituteInPlace CMakeLists.txt \
-      --replace-fail "cmake_minimum_required(VERSION 3.2)" "cmake_minimum_required(VERSION 3.10)"
-  '';
+  cmakeFlags = [
+    (lib.strings.cmakeBool "USE_RTAUDIO" true)
+    (lib.strings.cmakeBool "USE_RTMIDI" true)
+    (lib.strings.cmakeBool "USE_VENDORED_RTAUDIO" false)
+    (lib.strings.cmakeBool "USE_VENDORED_RTMIDI" false)
+  ];
 
   postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
     mkdir $out/{bin,Applications}
     mv "OPN2 Bank Editor.app" $out/Applications/
 
-    install_name_tool -change {,${libsForQt5.qwt6_1}/lib/}libqwt.6.dylib "$out/Applications/OPN2 Bank Editor.app/Contents/MacOS/OPN2 Bank Editor"
+    install_name_tool -change {,${libsForQt5.qwt}/lib/}libqwt.6.dylib "$out/Applications/OPN2 Bank Editor.app/Contents/MacOS/OPN2 Bank Editor"
 
     ln -s "$out/Applications/OPN2 Bank Editor.app/Contents/MacOS/OPN2 Bank Editor" $out/bin/opn2_bank_editor
   '';
