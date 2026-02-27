From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] opl3bankeditor: migrate to by-name, hardcode values
Date: Fri, 27 Feb 2026 16:52:48 +0000
Message-ID: <494872.patch.852ce9cee188@nixpkgs.nixlore.dev>
In-Reply-To: <494872@nixpkgs.nixlore.dev>
References: <494872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494872/commits/852ce9cee188078cd40c5aa222c9be241f0dbfac
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...or-Look-for-system-installed-Rt-libs.patch | 200 ++++++++++++++++++
 pkgs/by-name/op/opl3bankeditor/package.nix    |  69 ++++++
 ...or-Look-for-system-installed-Rt-libs.patch | 200 ------------------
 pkgs/tools/audio/opl3bankeditor/default.nix   |   9 -
 pkgs/top-level/all-packages.nix               |   1 -
 5 files changed, 269 insertions(+), 210 deletions(-)
 create mode 100644 pkgs/by-name/op/opl3bankeditor/0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch
 create mode 100644 pkgs/by-name/op/opl3bankeditor/package.nix
 delete mode 100644 pkgs/tools/audio/opl3bankeditor/0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch
 delete mode 100644 pkgs/tools/audio/opl3bankeditor/default.nix

diff --git a/pkgs/by-name/op/opl3bankeditor/0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch b/pkgs/by-name/op/opl3bankeditor/0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch
new file mode 100644
index 000000000000..36adff53a011
--- /dev/null
+++ b/pkgs/by-name/op/opl3bankeditor/0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch
@@ -0,0 +1,200 @@
+From 11711398a1ec16f4eaeac8523b77165a560b69cc Mon Sep 17 00:00:00 2001
+From: OPNA2608 <christoph.neidahl@gmail.com>
+Date: Sun, 13 Jun 2021 13:55:53 +0200
+Subject: [PATCH] Look for system-installed Rt libs
+
+---
+ CMakeLists.txt | 159 +++++++++++++++++++++++++++++++------------------
+ 1 file changed, 102 insertions(+), 57 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index f3e53c3..027c1b1 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -50,15 +50,6 @@ message("!! Optional feature summary:")
+ message("!!   RtMidi: ${USE_RTMIDI}")
+ message("!!   RtAudio: ${USE_RTAUDIO}")
+ 
+-if(USE_RTAUDIO)
+-  if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
+-    pkg_check_modules(JACK "jack")
+-    message("!!   -- Jack driver: ${JACK_FOUND}")
+-    pkg_check_modules(PULSEAUDIO "libpulse-simple")
+-    message("!!   -- Pulseaudio driver: ${PULSEAUDIO_FOUND}")
+-  endif()
+-endif()
+-
+ if(ENABLE_PLOTS)
+   message("!!   Qwt: ${QWT_LIBRARY}")
+ endif()
+@@ -250,65 +241,119 @@ elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
+ endif()
+ 
+ if(USE_RTMIDI)
+-  add_library(RtMidi STATIC "src/midi/external/rtmidi/RtMidi.cpp")
+-  target_include_directories(RtMidi PUBLIC "src/midi/external/rtmidi")
+-  if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
+-    target_compile_definitions(RtMidi PUBLIC "__LINUX_ALSA__")
+-    target_link_libraries(RtMidi PUBLIC "asound")
+-  elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
+-    target_compile_definitions(RtMidi PUBLIC "__WINDOWS_MM__")
+-    target_link_libraries(RtMidi PUBLIC "winmm")
+-  elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
+-    target_compile_definitions(RtMidi PUBLIC "__MACOSX_CORE__")
+-    find_library(COREMIDI_LIBRARY "CoreMIDI")
+-    target_link_libraries(RtMidi PUBLIC "${COREMIDI_LIBRARY}")
++  if(PKG_CONFIG_FOUND)
++    pkg_check_modules(RTMIDI rtmidi)
++    if(RTMIDI_FOUND)
++      message("Using system-installed RtMidi found by pkg-config.")
++      target_link_libraries(OPL3BankEditor PUBLIC ${RTMIDI_LDFLAGS})
++      target_include_directories(OPL3BankEditor PUBLIC ${RTMIDI_INCLUDE_DIRS})
++      target_compile_options(OPL3BankEditor PUBLIC ${RTMIDI_CFLAGS})
++    endif()
+   endif()
++
++  if(NOT RTMIDI_FOUND)
++    find_library(RTMIDI_LIBRARY "rtmidi")
++    find_path(RTMIDI_INCLUDE_DIRS "RtMidi.h")
++    message("RtMidi library: ${RTMIDI_LIBRARY}")
++    message("RtMidi header directory: ${RTMIDI_INCLUDE_DIRS}")
++    if(NOT RTMIDI_LIBRARY-NOTFOUND AND NOT RTMIDI_INCLUDE_DIRS STREQUAL RTMIDI_INCLUDE_DIRS-NOTFOUND)
++      message("Using system-installed RtMidi.")
++      set(RTMIDI_FOUND TRUE)
++      target_link_libraries(OPL3BankEditor PUBLIC ${RTMIDI_LIBRARY})
++      target_include_directories(OPL3BankEditor PUBLIC ${RTMIDI_INCLUDE_DIRS})
++    endif()
++  endif()
++
++  if(NOT RTMIDI_FOUND)
++    message("Using bundled RtMidi.")
++    add_library(RtMidi STATIC "src/midi/external/rtmidi/RtMidi.cpp")
++    target_include_directories(RtMidi PUBLIC "src/midi/external/rtmidi")
++    if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
++      target_compile_definitions(RtMidi PUBLIC "__LINUX_ALSA__")
++      target_link_libraries(RtMidi PUBLIC "asound")
++    elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
++      target_compile_definitions(RtMidi PUBLIC "__WINDOWS_MM__")
++      target_link_libraries(RtMidi PUBLIC "winmm")
++    elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
++      target_compile_definitions(RtMidi PUBLIC "__MACOSX_CORE__")
++      find_library(COREMIDI_LIBRARY "CoreMIDI")
++      target_link_libraries(RtMidi PUBLIC "${COREMIDI_LIBRARY}")
++    endif()
++    target_link_libraries(OPL3BankEditor PRIVATE RtMidi)
++  endif()
++
+   target_sources(OPL3BankEditor PRIVATE "src/midi/midi_rtmidi.cpp")
+   target_compile_definitions(OPL3BankEditor PRIVATE "ENABLE_MIDI")
+-  target_link_libraries(OPL3BankEditor PRIVATE RtMidi)
+ endif()
+ 
+ if(USE_RTAUDIO)
+-  add_library(RtAudio STATIC "src/audio/external/rtaudio/RtAudio.cpp")
+-  target_include_directories(RtAudio PUBLIC "src/audio/external/rtaudio")
+-  if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
+-    target_compile_definitions(RtAudio PUBLIC "__LINUX_ALSA__")
+-    target_link_libraries(RtAudio PUBLIC "asound")
+-    if(JACK_FOUND)
+-      target_compile_definitions(RtAudio PUBLIC "__UNIX_JACK__")
+-      target_include_directories(RtAudio PUBLIC ${JACK_INCLUDE_DIRS})
+-      link_directories(${JACK_LIBRARY_DIRS})
+-      target_link_libraries(RtAudio PUBLIC ${JACK_LIBRARIES})
++  if(PKG_CONFIG_FOUND)
++    pkg_check_modules(RTAUDIO rtaudio)
++    if(RTAUDIO_FOUND)
++      message("Using system-installed RtAudio found by pkg-config.")
++      target_link_libraries(OPL3BankEditor PUBLIC ${RTAUDIO_LDFLAGS})
++      target_include_directories(OPL3BankEditor PUBLIC ${RTAUDIO_INCLUDE_DIRS})
++      target_compile_options(OPL3BankEditor PUBLIC ${RTAUDIO_CFLAGS})
++    endif()
++  endif()
++
++  if(NOT RTAUDIO_FOUND)
++    find_library(RTAUDIO_LIBRARY "rtaudio")
++    find_path(RTAUDIO_INCLUDE_DIRS "RtAudio.h")
++    message("RtAudio library: ${RTAUDIO_LIBRARY}")
++    message("RtAudio header directory: ${RTAUDIO_INCLUDE_DIRS}")
++    if(NOT RTAUDIO_LIBRARY-NOTFOUND AND NOT RTAUDIO_INCLUDE_DIRS STREQUAL RTAUDIO_INCLUDE_DIRS-NOTFOUND)
++      message("Using system-installed RtAudio.")
++      set(RTAUDIO_FOUND TRUE)
++      target_link_libraries(OPL3BankEditor PUBLIC ${RTAUDIO_LIBRARY})
++      target_include_directories(OPL3BankEditor PUBLIC ${RTAUDIO_INCLUDE_DIRS})
+     endif()
+-    if(PULSEAUDIO_FOUND)
+-      target_compile_definitions(RtAudio PUBLIC "__LINUX_PULSE__")
+-      target_include_directories(RtAudio PUBLIC ${PULSEAUDIO_INCLUDE_DIRS})
+-      link_directories(${PULSEAUDIO_LIBRARY_DIRS})
+-      target_link_libraries(RtAudio PUBLIC ${PULSEAUDIO_LIBRARIES})
++  endif()
++
++  if(NOT RTAUDIO_FOUND)
++    message("Using bundled RtAudio.")
++    add_library(RtAudio STATIC "src/audio/external/rtaudio/RtAudio.cpp")
++    target_include_directories(RtAudio PUBLIC "src/audio/external/rtaudio")
++    if(CMAKE_SYSTEM_NAME STREQUAL "Linux")
++      target_compile_definitions(RtAudio PUBLIC "__LINUX_ALSA__")
++      target_link_libraries(RtAudio PUBLIC "asound")
++      if(JACK_FOUND)
++        target_compile_definitions(RtAudio PUBLIC "__UNIX_JACK__")
++        target_include_directories(RtAudio PUBLIC ${JACK_INCLUDE_DIRS})
++        link_directories(${JACK_LIBRARY_DIRS})
++        target_link_libraries(RtAudio PUBLIC ${JACK_LIBRARIES})
++      endif()
++      if(PULSEAUDIO_FOUND)
++        target_compile_definitions(RtAudio PUBLIC "__LINUX_PULSE__")
++        target_include_directories(RtAudio PUBLIC ${PULSEAUDIO_INCLUDE_DIRS})
++        link_directories(${PULSEAUDIO_LIBRARY_DIRS})
++        target_link_libraries(RtAudio PUBLIC ${PULSEAUDIO_LIBRARIES})
++      endif()
++    elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
++      target_compile_definitions(RtAudio PUBLIC "__WINDOWS_DS__")
++      target_link_libraries(RtAudio PUBLIC "dsound" "ole32")
++      target_compile_definitions(RtAudio PUBLIC "__WINDOWS_WASAPI__")
++      target_link_libraries(RtAudio PUBLIC "ksguid")
++      target_compile_definitions(RtAudio PUBLIC "__WINDOWS_ASIO__")
++      target_include_directories(RtAudio PRIVATE
++        "src/audio/external/rtaudio/include")
++      target_sources(RtAudio PRIVATE
++        "src/audio/external/rtaudio/include/asio.cpp"
++        "src/audio/external/rtaudio/include/asiodrivers.cpp"
++        "src/audio/external/rtaudio/include/asiolist.cpp"
++        "src/audio/external/rtaudio/include/iasiothiscallresolver.cpp")
++    elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
++      target_compile_definitions(RtAudio PUBLIC "__MACOSX_CORE__")
++      find_library(COREAUDIO_LIBRARY "CoreAudio")
++      target_link_libraries(RtAudio PUBLIC "${COREAUDIO_LIBRARY}")
++      find_library(COREFOUNDATION_LIBRARY "CoreFoundation")
++      target_link_libraries(RtAudio PUBLIC "${COREFOUNDATION_LIBRARY}")
+     endif()
+-  elseif(CMAKE_SYSTEM_NAME STREQUAL "Windows")
+-    target_compile_definitions(RtAudio PUBLIC "__WINDOWS_DS__")
+-    target_link_libraries(RtAudio PUBLIC "dsound" "ole32")
+-    target_compile_definitions(RtAudio PUBLIC "__WINDOWS_WASAPI__")
+-    target_link_libraries(RtAudio PUBLIC "ksguid")
+-    target_compile_definitions(RtAudio PUBLIC "__WINDOWS_ASIO__")
+-    target_include_directories(RtAudio PRIVATE
+-      "src/audio/external/rtaudio/include")
+-    target_sources(RtAudio PRIVATE
+-      "src/audio/external/rtaudio/include/asio.cpp"
+-      "src/audio/external/rtaudio/include/asiodrivers.cpp"
+-      "src/audio/external/rtaudio/include/asiolist.cpp"
+-      "src/audio/external/rtaudio/include/iasiothiscallresolver.cpp")
+-  elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
+-    target_compile_definitions(RtAudio PUBLIC "__MACOSX_CORE__")
+-    find_library(COREAUDIO_LIBRARY "CoreAudio")
+-    target_link_libraries(RtAudio PUBLIC "${COREAUDIO_LIBRARY}")
+-    find_library(COREFOUNDATION_LIBRARY "CoreFoundation")
+-    target_link_libraries(RtAudio PUBLIC "${COREFOUNDATION_LIBRARY}")
++    target_link_libraries(OPL3BankEditor PRIVATE RtAudio)
+   endif()
++
+   target_sources(OPL3BankEditor PRIVATE "src/audio/ao_rtaudio.cpp")
+   target_compile_definitions(OPL3BankEditor PRIVATE "ENABLE_AUDIO_TESTING")
+-  target_link_libraries(OPL3BankEditor PRIVATE RtAudio)
+ endif()
+ 
+ add_executable(measurer_tool
+-- 
+2.29.3
+
diff --git a/pkgs/by-name/op/opl3bankeditor/package.nix b/pkgs/by-name/op/opl3bankeditor/package.nix
new file mode 100644
index 000000000000..11d4b7005ee8
--- /dev/null
+++ b/pkgs/by-name/op/opl3bankeditor/package.nix
@@ -0,0 +1,69 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  dos2unix,
+  cmake,
+  pkg-config,
+  libsForQt5,
+  rtaudio,
+  rtmidi,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "opl3bankeditor";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "Wohlstand";
+    repo = "opl3bankeditor";
+    rev = "v${version}";
+    sha256 = "08krbxlxgmc7i2r2k6d6wgi0m6k8hh3j60xf21kz4kp023w613sa";
+  };
+
+  prePatch = ''
+    dos2unix CMakeLists.txt
+  '';
+
+  patches = [
+    ./0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch
+  ];
+
+  nativeBuildInputs = [
+    dos2unix
+    cmake
+    pkg-config
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qwt6_1
+    rtaudio
+    rtmidi
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.2)" "cmake_minimum_required(VERSION 3.10)"
+  '';
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir $out/{bin,Applications}
+    mv "OPL3 Bank Editor.app" $out/Applications/
+
+    install_name_tool -change {,${libsForQt5.qwt6_1}/lib/}libqwt.6.dylib "$out/Applications/OPL3 Bank Editor.app/Contents/MacOS/OPL3 Bank Editor"
+
+    ln -s "$out/Applications/OPL3 Bank Editor.app/Contents/MacOS/OPL3 Bank Editor" $out/bin/opl3_bank_editor
+  '';
+
+  meta = {
+    mainProgram = "opl3_bank_editor";
+    description = "Small cross-platform editor of the OPL3 FM banks of different formats";
+    homepage = src.meta.homepage;
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ OPNA2608 ];
+  };
+}
diff --git a/pkgs/tools/audio/opl3bankeditor/0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch b/pkgs/tools/audio/opl3bankeditor/0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch
deleted file mode 100644
index 36adff53a011..000000000000
--- a/pkgs/tools/audio/opl3bankeditor/0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch
+++ /dev/null
@@ -1,200 +0,0 @@
-From 11711398a1ec16f4eaeac8523b77165a560b69cc Mon Sep 17 00:00:00 2001
-From: OPNA2608 <christoph.neidahl@gmail.com>
-Date: Sun, 13 Jun 2021 13:55:53 +0200
-Subject: [PATCH] Look for system-installed Rt libs
-
----
- CMakeLists.txt | 159 +++++++++++++++++++++++++++++++------------------
- 1 file changed, 102 insertions(+), 57 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f3e53c3..027c1b1 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -50,15 +50,6 @@ message("!! Optional feature summary:")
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
-@@ -250,65 +241,119 @@ elseif(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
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
-+      target_link_libraries(OPL3BankEditor PUBLIC ${RTMIDI_LDFLAGS})
-+      target_include_directories(OPL3BankEditor PUBLIC ${RTMIDI_INCLUDE_DIRS})
-+      target_compile_options(OPL3BankEditor PUBLIC ${RTMIDI_CFLAGS})
-+    endif()
-   endif()
-+
-+  if(NOT RTMIDI_FOUND)
-+    find_library(RTMIDI_LIBRARY "rtmidi")
-+    find_path(RTMIDI_INCLUDE_DIRS "RtMidi.h")
-+    message("RtMidi library: ${RTMIDI_LIBRARY}")
-+    message("RtMidi header directory: ${RTMIDI_INCLUDE_DIRS}")
-+    if(NOT RTMIDI_LIBRARY-NOTFOUND AND NOT RTMIDI_INCLUDE_DIRS STREQUAL RTMIDI_INCLUDE_DIRS-NOTFOUND)
-+      message("Using system-installed RtMidi.")
-+      set(RTMIDI_FOUND TRUE)
-+      target_link_libraries(OPL3BankEditor PUBLIC ${RTMIDI_LIBRARY})
-+      target_include_directories(OPL3BankEditor PUBLIC ${RTMIDI_INCLUDE_DIRS})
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
-+    target_link_libraries(OPL3BankEditor PRIVATE RtMidi)
-+  endif()
-+
-   target_sources(OPL3BankEditor PRIVATE "src/midi/midi_rtmidi.cpp")
-   target_compile_definitions(OPL3BankEditor PRIVATE "ENABLE_MIDI")
--  target_link_libraries(OPL3BankEditor PRIVATE RtMidi)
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
-+      target_link_libraries(OPL3BankEditor PUBLIC ${RTAUDIO_LDFLAGS})
-+      target_include_directories(OPL3BankEditor PUBLIC ${RTAUDIO_INCLUDE_DIRS})
-+      target_compile_options(OPL3BankEditor PUBLIC ${RTAUDIO_CFLAGS})
-+    endif()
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
-+      target_link_libraries(OPL3BankEditor PUBLIC ${RTAUDIO_LIBRARY})
-+      target_include_directories(OPL3BankEditor PUBLIC ${RTAUDIO_INCLUDE_DIRS})
-     endif()
--    if(PULSEAUDIO_FOUND)
--      target_compile_definitions(RtAudio PUBLIC "__LINUX_PULSE__")
--      target_include_directories(RtAudio PUBLIC ${PULSEAUDIO_INCLUDE_DIRS})
--      link_directories(${PULSEAUDIO_LIBRARY_DIRS})
--      target_link_libraries(RtAudio PUBLIC ${PULSEAUDIO_LIBRARIES})
-+  endif()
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
-+    target_link_libraries(OPL3BankEditor PRIVATE RtAudio)
-   endif()
-+
-   target_sources(OPL3BankEditor PRIVATE "src/audio/ao_rtaudio.cpp")
-   target_compile_definitions(OPL3BankEditor PRIVATE "ENABLE_AUDIO_TESTING")
--  target_link_libraries(OPL3BankEditor PRIVATE RtAudio)
- endif()
- 
- add_executable(measurer_tool
--- 
-2.29.3
-
diff --git a/pkgs/tools/audio/opl3bankeditor/default.nix b/pkgs/tools/audio/opl3bankeditor/default.nix
deleted file mode 100644
index f905e01db3d7..000000000000
--- a/pkgs/tools/audio/opl3bankeditor/default.nix
+++ /dev/null
@@ -1,9 +0,0 @@
-import ./common.nix {
-  pname = "opl3bankeditor";
-  chip = "OPL3";
-  version = "1.5.1";
-  sha256 = "08krbxlxgmc7i2r2k6d6wgi0m6k8hh3j60xf21kz4kp023w613sa";
-  extraPatches = [
-    ./0001-opl3bankeditor-Look-for-system-installed-Rt-libs.patch
-  ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7fc449cbfe4..77f687aee159 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3180,7 +3180,6 @@ with pkgs;
 
   optifine = optifinePackages.optifine-latest;
 
-  opl3bankeditor = libsForQt5.callPackage ../tools/audio/opl3bankeditor { };
   opn2bankeditor = libsForQt5.callPackage ../tools/audio/opl3bankeditor/opn2bankeditor.nix { };
 
   p4c = callPackage ../development/compilers/p4c {
