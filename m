From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxml2: fix cygwin build
Date: Sat, 06 Dec 2025 00:33:34 +0000
Message-ID: <468277.patch.488238719459@nixpkgs.nixlore.dev>
In-Reply-To: <468277@nixpkgs.nixlore.dev>
References: <468277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468277/commits/488238719459a797de7061030d4b03d253f1d7e0
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libxml2/common.nix | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/libxml2/common.nix b/pkgs/development/libraries/libxml2/common.nix
index 4b2f04bbc8f0..bc43cfd9d6e3 100644
--- a/pkgs/development/libraries/libxml2/common.nix
+++ b/pkgs/development/libraries/libxml2/common.nix
@@ -73,9 +73,12 @@ stdenv'.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     findXMLCatalogs
   ]
-  ++ lib.optionals (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMinGW) [
-    libiconv
-  ]
+  ++
+    lib.optionals
+      (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isMinGW || stdenv.hostPlatform.isCygwin)
+      [
+        libiconv
+      ]
   ++ lib.optionals icuSupport [
     icu
   ];
@@ -100,9 +103,14 @@ stdenv'.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   doCheck = (stdenv.hostPlatform == stdenv.buildPlatform) && stdenv.hostPlatform.libc != "musl";
-  preCheck = lib.optional stdenv.hostPlatform.isDarwin ''
-    export DYLD_LIBRARY_PATH="$PWD/.libs:$DYLD_LIBRARY_PATH"
-  '';
+  preCheck =
+    lib.optional stdenv.hostPlatform.isDarwin ''
+      export DYLD_LIBRARY_PATH="$PWD/.libs:$DYLD_LIBRARY_PATH"
+    ''
+    # cyg prefix doesn't work for python modules
+    ++ lib.optional (stdenv.hostPlatform.isCygwin && pythonSupport) ''
+      ln -s cygxml2mod.dll python/.libs/libxml2mod.dll
+    '';
 
   preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
     MACOSX_DEPLOYMENT_TARGET=10.16
@@ -118,6 +126,12 @@ stdenv'.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString (enableStatic && enableShared) ''
     moveToOutput lib/libxml2.a "$static"
+  ''
+  # cyg prefix doesn't work for python modules
+  + lib.optionalString (stdenv.hostPlatform.isCygwin && pythonSupport) ''
+    for packages in "$py"/lib/python*/site-packages; do
+      ln -s cygxml2mod.dll "$packages"/libxml2mod.dll
+    done
   '';
 
   passthru = {
