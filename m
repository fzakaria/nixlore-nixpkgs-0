From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lomiri.qtmir: 0.8.0-unstable-2024-03-06 -> 0.8.0-unstable-2025-05-20
Date: Tue, 09 Sep 2025 20:29:52 +0000
Message-ID: <441580.patch.e86a1ea0fde6@nixpkgs.nixlore.dev>
In-Reply-To: <441580@nixpkgs.nixlore.dev>
References: <441580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441580/commits/e86a1ea0fde60661205c3361680cc50db9667ae1
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch off of pinned Mir 2.15.
---
 .../lomiri/development/qtmir/default.nix      | 59 ++++++++++++++++++-
 1 file changed, 56 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/lomiri/development/qtmir/default.nix b/pkgs/desktops/lomiri/development/qtmir/default.nix
index 68db94af2f6b..4586a2033a74 100644
--- a/pkgs/desktops/lomiri/development/qtmir/default.nix
+++ b/pkgs/desktops/lomiri/development/qtmir/default.nix
@@ -2,6 +2,8 @@
   stdenv,
   lib,
   fetchFromGitLab,
+  fetchpatch,
+  fetchDebianPatch,
   testers,
   cmake,
   cmake-extras,
@@ -9,14 +11,16 @@
   wrapQtAppsHook,
   gsettings-qt,
   gtest,
+  libgbm,
   libqtdbustest,
   libqtdbusmock,
   libuuid,
   lomiri-api,
   lomiri-app-launch,
+  lomiri-content-hub,
   lomiri-url-dispatcher,
   lttng-ust,
-  mir_2_15,
+  mir,
   process-cpp,
   qtbase,
   qtdeclarative,
@@ -50,6 +54,46 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  patches =
+    let
+      fetchQtmirDebianPatch =
+        args:
+        fetchDebianPatch (
+          {
+            pname = "qtmir";
+            # personal/sunweaver/debian-upstream has advanced past Debian's packaging, includes some of the patches
+            version = "0.8.0~git20250407.ea2f477";
+            debianRevision = "7";
+          }
+          // args
+        );
+    in
+    [
+      # Yes, we're reverting the latest commit. Patch is intentionally un-applied in Debian to fix crashes on non-Asahi platforms.
+      (fetchpatch {
+        name = "qtmir-revert-src-platforms-Select-GLRenderingProvider-based-on-suitability.patch";
+        url = "https://gitlab.com/ubports/development/core/qtmir/-/commit/b35762f5198873560138a810b387ae9401615c02.diff";
+        revert = true;
+        hash = "sha256-GIogKWw2uBeZzqD3RZN+lIDjASg6j95CLT/JZzffQYQ=";
+      })
+      (fetchQtmirDebianPatch {
+        patch = "0022_modules-MirSurface-try-to-let-Mir-forceClose-dead-su.patch";
+        hash = "sha256-oIRKa1QnJLSNaY7xpl3dARzSQPE1b8RhqxZxN7uv1eM=";
+      })
+      (fetchQtmirDebianPatch {
+        patch = "0030_mirserver-update-for-Mir-2.22.patch";
+        hash = "sha256-BCfeoU3tWEccjo2ZWvLIXek6yCdpeKpTVErfCVW5qDQ=";
+      })
+      (fetchQtmirDebianPatch {
+        patch = "0031_demos-drop-usage-of-deprecated-Descriptors.patch";
+        hash = "sha256-RochYJPSngG60vBaFm+mQo3nO55Tv43JCwvHewBUboY=";
+      })
+      (fetchQtmirDebianPatch {
+        patch = "0032_mirsurface-add-mirror_mode_set_to.patch";
+        hash = "sha256-b6hZ4mbxr6JgWtfP9qVuqa7A6WctYZOocc/FYCfzkoE=";
+      })
+    ];
+
   postPatch = ''
     # 10s timeout for Mir startup is too tight for VM tests on weaker hardwre (aarch64)
     substituteInPlace src/platforms/mirserver/qmirserver_p.cpp \
@@ -58,10 +102,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     substituteInPlace CMakeLists.txt \
       --replace-fail "\''${CMAKE_INSTALL_FULL_LIBDIR}/qt5/qml" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtQmlPrefix}" \
-      --replace-fail "\''${CMAKE_INSTALL_FULL_LIBDIR}/qt5/plugins/platforms" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtPluginPrefix}/platforms" \
+      --replace-fail "\''${CMAKE_INSTALL_FULL_LIBDIR}/qt5/plugins/platforms" "\''${CMAKE_INSTALL_PREFIX}/${qtbase.qtPluginPrefix}/platforms"
 
     substituteInPlace data/xwayland.qtmir.desktop \
       --replace-fail '/usr/bin/Xwayland' 'Xwayland'
+
+    # Component got assimilated into other parts in latest Mir, no longer standalone package
+    substituteInPlace CMakeLists.txt \
+      --replace-fail 'pkg_check_modules(MIRRENDERERGLDEV mir-renderer-gl-dev>=0.26 REQUIRED)' 'pkg_check_modules(MIRRENDERERGLDEV mir-renderer-gl-dev>=0.26)'
   '';
 
   strictDeps = true;
@@ -79,12 +127,14 @@ stdenv.mkDerivation (finalAttrs: {
     cmake-extras
     boost
     gsettings-qt
+    libgbm # Mir
     libuuid
     lomiri-api
     lomiri-app-launch
+    lomiri-content-hub
     lomiri-url-dispatcher
     lttng-ust
-    mir_2_15
+    mir
     process-cpp
     protobuf
     qtbase
@@ -109,7 +159,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    # https://github.com/canonical/mir/commit/e2e89b268ed285e3f2146207e6be9c33ef6f982c
+    (lib.cmakeBool "Werror" false)
     (lib.cmakeBool "NO_TESTS" (!finalAttrs.finalPackage.doCheck))
+    (lib.cmakeBool "WITH_CONTENTHUB" true)
     (lib.cmakeBool "WITH_MIR2" true)
   ];
 
