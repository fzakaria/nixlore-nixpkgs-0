From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtmultimedia: patch for ffmpeg
Date: Sat, 21 Feb 2026 02:33:01 +0000
Message-ID: <492649.patch.9590322e1cc7@nixpkgs.nixlore.dev>
In-Reply-To: <492649@nixpkgs.nixlore.dev>
References: <492649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492649/commits/9590322e1cc790075e61ea17d2254de946b35a93
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qtmultimedia/default.nix         | 15 +++++++++++----
 .../qtmultimedia/non-windows-patch-ffmpeg.patch   | 11 +++++++++++
 2 files changed, 22 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/libraries/qt-6/modules/qtmultimedia/non-windows-patch-ffmpeg.patch

diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
index 0b29cd3b5e4e..6e5279363050 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/default.nix
@@ -25,6 +25,7 @@
   libunwind,
   orc,
   pkgsBuildBuild,
+  replaceVars,
 }:
 
 qtModule {
@@ -62,10 +63,16 @@ qtModule {
     gst-vaapi
   ];
 
-  patches = lib.optionals stdenv.hostPlatform.isMinGW [
-    ./windows-no-uppercase-libs.patch
-    ./windows-resolve-function-name.patch
-  ];
+  patches =
+    lib.optionals stdenv.hostPlatform.isMinGW [
+      ./windows-no-uppercase-libs.patch
+      ./windows-resolve-function-name.patch
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isMinGW) [
+      (replaceVars ./non-windows-patch-ffmpeg.patch {
+        ffmpeg-lib = ffmpeg.dev;
+      })
+    ];
 
   cmakeFlags = [
     "-DENABLE_DYNAMIC_RESOLVE_VAAPI_SYMBOLS=0"
diff --git a/pkgs/development/libraries/qt-6/modules/qtmultimedia/non-windows-patch-ffmpeg.patch b/pkgs/development/libraries/qt-6/modules/qtmultimedia/non-windows-patch-ffmpeg.patch
new file mode 100644
index 000000000000..57c2e738f8aa
--- /dev/null
+++ b/pkgs/development/libraries/qt-6/modules/qtmultimedia/non-windows-patch-ffmpeg.patch
@@ -0,0 +1,11 @@
+--- a/cmake/FindFFmpeg.cmake
++++ b/cmake/FindFFmpeg.cmake
+@@ -276,7 +276,7 @@ function(__ffmpeg_internal_set_dependencies _component)
+     if (WIN32)
+         set(PC_FILE ${${_component}_LIBRARY_DIR}/../lib/pkgconfig/lib${lib}.pc)
+     else()
+-        set(PC_FILE ${${_component}_LIBRARY_DIR}/pkgconfig/lib${lib}.pc)
++        set(PC_FILE @ffmpeg-lib@/lib/pkgconfig/lib${lib}.pc)
+     endif()
+ 
+     if(EXISTS ${PC_FILE})
