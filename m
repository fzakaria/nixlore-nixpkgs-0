From: "Massimo Gengarelli" <massimo.gengarelli@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "boost: use `sanitiseHeaderPathsHook`"
Date: Tue, 22 Jul 2025 15:20:44 +0000
Message-ID: <427475.patch.dcc87ceacc62@nixpkgs.nixlore.dev>
In-Reply-To: <427475@nixpkgs.nixlore.dev>
References: <427475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427475/commits/dcc87ceacc629e888cac29c3f34359efa40ad9cb
X-GitHub-Login: massix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit acf51915abcdc6d8620e36951e95894fcd24780f.
---
 pkgs/development/libraries/boost/generic.nix | 20 +++++++++-----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index d7edcbfba414..044070d64f6e 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -10,7 +10,6 @@
   fixDarwinDylibNames,
   libiconv,
   libxcrypt,
-  sanitiseHeaderPathsHook,
   makePkgconfigItem,
   copyPkgconfigItems,
   boost-build,
@@ -347,7 +346,6 @@ stdenv.mkDerivation {
     which
     boost-build
     copyPkgconfigItems
-    sanitiseHeaderPathsHook
   ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
   buildInputs =
     [
@@ -396,15 +394,15 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  preFixup = ''
-    # Strip UTF‐8 BOMs for `sanitiseHeaderPathsHook`.
-    cd "$dev" && find include \( -name '*.hpp' -or -name '*.h' -or -name '*.ipp' \) \
-      -exec sed '1s/^\xef\xbb\xbf//' -i '{}' \;
-  '';
-
-  postFixup = lib.optionalString stdenv.hostPlatform.isMinGW ''
-    $RANLIB "$out/lib/"*.a
-  '';
+  postFixup =
+    ''
+      # Make boost header paths relative so that they are not runtime dependencies
+      cd "$dev" && find include \( -name '*.hpp' -or -name '*.h' -or -name '*.ipp' \) \
+        -exec sed '1s/^\xef\xbb\xbf//;1i#line 1 "{}"' -i '{}' \;
+    ''
+    + lib.optionalString stdenv.hostPlatform.isMinGW ''
+      $RANLIB "$out/lib/"*.a
+    '';
 
   outputs = [
     "out"
