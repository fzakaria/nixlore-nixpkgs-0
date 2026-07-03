From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] qtwebengine: fix on darwin
Date: Fri, 03 Jul 2026 22:53:57 +0000
Message-ID: <538261.patch.0bcbde019a58@nixpkgs.nixlore.dev>
In-Reply-To: <538261@nixpkgs.nixlore.dev>
References: <538261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538261/commits/0bcbde019a589ed23b400c8529a2734074fe1f09
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../qt-6/modules/qtwebengine/default.nix      | 22 +++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 34fc08c7d22d..521b577844c6 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -159,10 +159,24 @@ qtModule {
       sed -i -e '/libpci_loader.*Load/s!"\(libpci\.so\)!"${pciutils}/lib/\1!' \
         src/3rdparty/chromium/gpu/config/gpu_info_collector_linux.cc
     ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace cmake/QtToolchainHelpers.cmake \
-        --replace-fail "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
-    '';
+    + lib.optionalString stdenv.hostPlatform.isDarwin (
+      ''
+        substituteInPlace cmake/QtToolchainHelpers.cmake \
+          --replace-fail "/usr/bin/xcrun" "${xcbuild}/bin/xcrun"
+      ''
+      # Chromium's mac toolchain invokes `$clang_base_path/bin/clang++` directly,
+      # bypassing the cc-wrapper. Since the build uses the system libc++
+      # (use_custom_libcxx=false, use_libcxx=true), the raw clang cannot find the
+      # libc++ headers, which in nixpkgs live in a separate package and are only
+      # added by the wrapper. Point clang_base_path at the wrapped compiler so
+      # `-isystem .../c++/v1` is injected, matching livekit-libwebrtc.
+      + ''
+        substituteInPlace cmake/QtToolchainHelpers.cmake \
+          --replace-fail \
+            'clang_base_path="''${QWELibClang_BASE_PATH}"' \
+            'clang_base_path="${stdenv.cc}"'
+      ''
+    );
 
   cmakeFlags = [
     (lib.cmakeBool "QT_FEATURE_qtpdf_build" true)
