From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] cmake: fix feature flags when bintools.bintools is missing
Date: Tue, 30 Sep 2025 16:23:48 +0000
Message-ID: <447520.patch.1d5849f3b452@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/1d5849f3b452d96f7bb54392312534152108be9d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cm/cmake/package.nix | 41 ++++++++++++++++++-------------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index c8737086a9c9..fc039fa5e4db 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -162,23 +162,30 @@ stdenv.mkDerivation (finalAttrs: {
     "--sphinx-info"
     "--sphinx-man"
   ]
-  ++ [
-    "--"
-    # We should set the proper `CMAKE_SYSTEM_NAME`.
-    # http://www.cmake.org/Wiki/CMake_Cross_Compiling
-    #
-    # Unfortunately cmake seems to expect absolute paths for ar, ranlib, and
-    # strip. Otherwise they are taken to be relative to the source root of the
-    # package being built.
-    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${stdenv.cc.targetPrefix}c++")
-    (lib.cmakeFeature "CMAKE_C_COMPILER" "${stdenv.cc.targetPrefix}cc")
-    (lib.cmakeFeature "CMAKE_AR" "${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar")
-    (lib.cmakeFeature "CMAKE_RANLIB" "${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ranlib")
-    (lib.cmakeFeature "CMAKE_STRIP" "${lib.getBin stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}strip")
-
-    (lib.cmakeBool "CMAKE_USE_OPENSSL" useOpenSSL)
-    (lib.cmakeBool "BUILD_CursesDialog" cursesUI)
-  ];
+  ++ (
+    let
+      cc = stdenv.cc;
+      bintools = lib.getBin (if cc.bintools.bintools != null then cc.bintools.bintools else cc.bintools);
+      targetPrefix = cc.targetPrefix;
+    in
+    [
+      "--"
+      # We should set the proper `CMAKE_SYSTEM_NAME`.
+      # http://www.cmake.org/Wiki/CMake_Cross_Compiling
+      #
+      # Unfortunately cmake seems to expect absolute paths for ar, ranlib, and
+      # strip. Otherwise they are taken to be relative to the source root of the
+      # package being built.
+      (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${targetPrefix}c++")
+      (lib.cmakeFeature "CMAKE_C_COMPILER" "${targetPrefix}cc")
+      (lib.cmakeFeature "CMAKE_AR" "${bintools}/bin/${targetPrefix}ar")
+      (lib.cmakeFeature "CMAKE_RANLIB" "${bintools}/bin/${targetPrefix}ranlib")
+      (lib.cmakeFeature "CMAKE_STRIP" "${bintools}/bin/${targetPrefix}strip")
+
+      (lib.cmakeBool "CMAKE_USE_OPENSSL" useOpenSSL)
+      (lib.cmakeBool "BUILD_CursesDialog" cursesUI)
+    ]
+  );
 
   # make install attempts to use the just-built cmake
   preInstall = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
