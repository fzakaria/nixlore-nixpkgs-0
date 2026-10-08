From: "Daru" <mica.tui@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtscrcpy: 3.3.3 -> 4.2.1
Date: Thu, 08 Oct 2026 14:47:28 +0000
Message-ID: <571756.patch.cf805b26a7e4@nixpkgs.nixlore.dev>
In-Reply-To: <571756@nixpkgs.nixlore.dev>
References: <571756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571756/commits/cf805b26a7e4d30b7e5a42adff688f35372e8e78
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtscrcpy/package.nix          | 16 ++++++------
 .../qt/qtscrcpy/remove_predefined_paths.patch | 18 ++++++-------
 pkgs/by-name/qt/qtscrcpy/remove_vendors.patch | 25 ++++++++++++++-----
 3 files changed, 35 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/qt/qtscrcpy/package.nix b/pkgs/by-name/qt/qtscrcpy/package.nix
index de91fdc8c9c9..021cc6178f02 100644
--- a/pkgs/by-name/qt/qtscrcpy/package.nix
+++ b/pkgs/by-name/qt/qtscrcpy/package.nix
@@ -15,20 +15,22 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtscrcpy";
-  version = "3.3.3";
+  version = "4.2.1";
 
   src =
     (fetchFromGitHub {
       owner = "barry-ran";
       repo = "QtScrcpy";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-UZgAFptVC67IXYdxTEmB18fJlFdaOrYrQY4JmdGEJXE=";
+      hash = "sha256-NyfRJ+afxHukeTHb7/2aTPod79Zrm1prgobzx91olLU=";
       fetchSubmodules = true;
     }).overrideAttrs
-      (_: {
-        GIT_CONFIG_COUNT = 1;
-        GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
-        GIT_CONFIG_VALUE_0 = "git@github.com:";
+      (oldAttrs: {
+        env = (oldAttrs.env or { }) // {
+          GIT_CONFIG_COUNT = 1;
+          GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
+          GIT_CONFIG_VALUE_0 = "git@github.com:";
+        };
       });
 
   patches = [
@@ -47,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace QtScrcpy/QtScrcpyCore/{include/QtScrcpyCoreDef.h,src/device/server/server.h} \
-      --replace-fail 'serverVersion = "3.3.3"' 'serverVersion = "${scrcpy.version}"'
+      --replace-fail 'serverVersion = "4.1"' 'serverVersion = "${scrcpy.version}"'
     substituteInPlace QtScrcpy/audio/audiooutput.cpp \
       --replace-fail 'sndcpy.sh' "$out/share/qtscrcpy/sndcpy.sh"
     substituteInPlace QtScrcpy/sndcpy/sndcpy.sh \
diff --git a/pkgs/by-name/qt/qtscrcpy/remove_predefined_paths.patch b/pkgs/by-name/qt/qtscrcpy/remove_predefined_paths.patch
index 7e01b9db7099..f439e6a04b5a 100644
--- a/pkgs/by-name/qt/qtscrcpy/remove_predefined_paths.patch
+++ b/pkgs/by-name/qt/qtscrcpy/remove_predefined_paths.patch
@@ -1,22 +1,18 @@
 diff --git a/QtScrcpy/main.cpp b/QtScrcpy/main.cpp
-index a24ba60..51e3d76 100644
+index aa9dd18..6605005 100644
 --- a/QtScrcpy/main.cpp
 +++ b/QtScrcpy/main.cpp
-@@ -27,27 +27,16 @@
- {
+@@ -58,23 +58,12 @@ int main(int argc, char *argv[])
+
      // set env
  #ifdef Q_OS_WIN32
 -    qputenv("QTSCRCPY_ADB_PATH", "../../../QtScrcpy/QtScrcpyCore/src/third_party/adb/win/adb.exe");
 -    qputenv("QTSCRCPY_SERVER_PATH", "../../../QtScrcpy/QtScrcpyCore/src/third_party/scrcpy-server");
-     qputenv("QTSCRCPY_KEYMAP_PATH", "../../../keymap");
-     qputenv("QTSCRCPY_CONFIG_PATH", "../../../config");
  #endif
 
- #ifdef Q_OS_OSX
+ #ifdef Q_OS_MACOS
 -    qputenv("QTSCRCPY_ADB_PATH", "../../../../../../QtScrcpy/QtScrcpyCore/src/third_party/adb/mac/adb");
 -    qputenv("QTSCRCPY_SERVER_PATH", "../../../../../../QtScrcpy/QtScrcpyCore/src/third_party/scrcpy-server");
-     qputenv("QTSCRCPY_KEYMAP_PATH", "../../../../../../keymap");
-     qputenv("QTSCRCPY_CONFIG_PATH", "../../../../../../config");
  #endif
 
  #ifdef Q_OS_LINUX
@@ -27,6 +23,6 @@ index a24ba60..51e3d76 100644
 -    if (qgetenv("QTSCRCPY_SERVER_PATH").isEmpty()) {
 -        qputenv("QTSCRCPY_SERVER_PATH", "../../../QtScrcpy/QtScrcpyCore/src/third_party/scrcpy-server");
 -    }
-     if (qgetenv("QTSCRCPY_KEYMAP_PATH").isEmpty()) {
-         qputenv("QTSCRCPY_KEYMAP_PATH", "../../../keymap");
-     }
+ #endif
+
+     g_msgType = covertLogLevel(Config::getInstance().getLogLevel());
diff --git a/pkgs/by-name/qt/qtscrcpy/remove_vendors.patch b/pkgs/by-name/qt/qtscrcpy/remove_vendors.patch
index 5033bd33496f..9a7fecf31bcb 100644
--- a/pkgs/by-name/qt/qtscrcpy/remove_vendors.patch
+++ b/pkgs/by-name/qt/qtscrcpy/remove_vendors.patch
@@ -1,17 +1,15 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index ba1c572..0a0ccdd 100644
+diff --git a/QtScrcpy/QtScrcpyCore/CMakeLists.txt b/QtScrcpy/QtScrcpyCore/CMakeLists.txt
+index 91988b0..ec6795d 100644
 --- a/QtScrcpy/QtScrcpyCore/CMakeLists.txt
 +++ b/QtScrcpy/QtScrcpyCore/CMakeLists.txt
-@@ -162,87 +162,8 @@ target_include_directories(${QSC_PROJECT_NAME} PRIVATE ${CMAKE_CURRENT_SOURCE_DI
+@@ -163,100 +163,8 @@ target_include_directories(${QSC_PROJECT_NAME} PRIVATE ${CMAKE_CURRENT_SOURCE_DI
  target_include_directories(${QSC_PROJECT_NAME} PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/src/device/recorder)
  target_include_directories(${QSC_PROJECT_NAME} PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/src/devicemanage)
  
 -#
 -# plantform deps
 -#
-+find_package(PkgConfig REQUIRED)
-+pkg_check_modules(FFMPEG REQUIRED libavcodec libavformat libavutil libswscale)
- 
+-
 -# windows
 -if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
 -    # ffmpeg
@@ -44,6 +42,14 @@ index ba1c572..0a0ccdd 100644
 -
 -# MacOS
 -if(CMAKE_SYSTEM_NAME STREQUAL "Darwin")
+-    # VideoToolbox decoder (macOS, Objective-C++)
+-    target_sources(${QSC_PROJECT_NAME} PRIVATE
+-        src/device/decoder/vtdecoder.mm
+-        src/device/decoder/vtdecoder.h
+-    )
++find_package(PkgConfig REQUIRED)
++pkg_check_modules(FFMPEG REQUIRED libavcodec libavformat libavutil libswscale)
+ 
 -    # ffmpeg
 -    # include
 -    target_include_directories(${QSC_PROJECT_NAME} PRIVATE ${CMAKE_CURRENT_SOURCE_DIR}/src/third_party/ffmpeg/include)
@@ -57,6 +63,13 @@ index ba1c572..0a0ccdd 100644
 -        swscale.5
 -    )
 -
+-    # VideoToolbox + CoreMedia + CoreVideo (Apple Silicon H.264 硬解)
+-    target_link_libraries(${QSC_PROJECT_NAME} PRIVATE
+-        "-framework VideoToolbox"
+-        "-framework CoreMedia"
+-        "-framework CoreVideo"
+-    )
+-
 -    # copy bundle file    
 -    add_custom_command(TARGET ${QSC_PROJECT_NAME} POST_BUILD
 -        # dylib,scrcpy-server,adb copy to Contents/MacOS
