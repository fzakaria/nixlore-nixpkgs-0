From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mir: 2.21.1 -> 2.22.0
Date: Wed, 27 Aug 2025 14:58:32 +0000
Message-ID: <437542.patch.cc5a26b0ec23@nixpkgs.nixlore.dev>
In-Reply-To: <437542@nixpkgs.nixlore.dev>
References: <437542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437542/commits/cc5a26b0ec23d60889e78e0107df8ba563be30e3
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix  | 32 +++++++++++++++++++++++---------
 pkgs/servers/mir/default.nix | 11 ++---------
 2 files changed, 25 insertions(+), 18 deletions(-)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index 6580ff023991..ce14d98b2c8d 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -13,6 +13,7 @@
   glib,
   glm,
   libapparmor,
+  libdisplay-info,
   libdrm,
   libepoxy,
   libevdev,
@@ -25,6 +26,7 @@
   yaml-cpp,
   lttng-ust,
   libgbm,
+  mesa,
   nettle,
   pixman,
   udev,
@@ -136,11 +138,17 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (lib.strings.versionAtLeast version "2.21.0") [
     pixman
+  ]
+  ++ lib.optionals (lib.strings.versionAtLeast version "2.22.0") [
+    libdisplay-info
   ];
 
   nativeCheckInputs = [
     dbus
     gobject-introspection
+  ]
+  ++ lib.optionals (lib.strings.versionAtLeast version "2.22.0") [
+    mesa.llvmpipeHook
   ];
 
   checkInputs = [
@@ -153,9 +161,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "BUILD_DOXYGEN" false)
     (lib.cmakeFeature "MIR_PLATFORM" (
       lib.strings.concatStringsSep ";" [
+        "atomic-kms"
         "gbm-kms"
-        "x11"
         "eglstream-kms"
+        "x11"
         "wayland"
       ]
     ))
@@ -164,10 +173,12 @@ stdenv.mkDerivation (finalAttrs: {
     # https://github.com/canonical/mir/pull/1947#issuecomment-811810872
     (lib.cmakeBool "MIR_SIGBUS_HANDLER_ENVIRONMENT_BROKEN" true)
     (lib.cmakeFeature "MIR_EXCLUDE_TESTS" (
-      lib.strings.concatStringsSep ";" [
-        # https://github.com/canonical/mir/issues/3716#issuecomment-2580698552
-        "UdevWrapperTest.UdevMonitorDoesNotTriggerBeforeEnabling"
-      ]
+      lib.strings.concatStringsSep ";" (
+        lib.optionals (lib.strings.versionOlder version "2.22.0") [
+          # https://github.com/canonical/mir/issues/3716#issuecomment-2580698552
+          "UdevWrapperTest.UdevMonitorDoesNotTriggerBeforeEnabling"
+        ]
+      )
     ))
     # These get built but don't get executed by default, yet they get installed when tests are enabled
     (lib.cmakeBool "MIR_BUILD_PERFORMANCE_TESTS" false)
@@ -176,16 +187,19 @@ stdenv.mkDerivation (finalAttrs: {
     # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=106799
     (lib.cmakeBool "MIR_USE_PRECOMPILED_HEADERS" false)
     (lib.cmakeFeature "MIR_COMPILER_QUIRKS" (
-      lib.strings.concatStringsSep ";" [
-        # https://github.com/canonical/mir/issues/3017 actually affects x86_64 as well
-        "test_touchspot_controller.cpp:array-bounds"
-      ]
+      lib.strings.concatStringsSep ";" (
+        lib.optionals (lib.strings.versionOlder version "2.22.0") [
+          # https://github.com/canonical/mir/issues/3017 actually affects x86_64 as well
+          "test_touchspot_controller.cpp:array-bounds"
+        ]
+      )
     ))
   ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   preCheck = ''
+    export HOME=$TMP # shader cache
     export XDG_RUNTIME_DIR=$TMP
   '';
 
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index 0012c260114b..6a3436d1ef9f 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -5,15 +5,8 @@ let
 in
 {
   mir = common {
-    version = "2.21.1";
-    hash = "sha256-FDZ40LiuvMuyWQQGjgOHTm+J3i7yczKMzL3dZ1jsz/E=";
-    patches = [
-      (fetchpatch {
-        name = "0001-Fix-gtest-nodiscard-error.patch";
-        url = "https://github.com/canonical/mir/commit/60dab2b197deb159087e44865e7314ad2865b79d.patch";
-        hash = "sha256-fB49E+Wjm2zJnie9Ws+tP0d6lxcG3V/C/UDfy/4iuFU=";
-      })
-    ];
+    version = "2.22.0";
+    hash = "sha256-46FxyS4Anm1id63GUUCzn9ubTQIvs1+HrXKgZki6fQw=";
   };
 
   mir_2_15 = common {
