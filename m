From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: 202602 -> 202605
Date: Tue, 16 Jun 2026 15:57:27 +0000
Message-ID: <532363.patch.0b5b462ba09e@nixpkgs.nixlore.dev>
In-Reply-To: <532363@nixpkgs.nixlore.dev>
References: <532363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532363/commits/0b5b462ba09e99ce4aa63bb784b95a2aa2ec4c5b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tianocore/edk2/releases/tag/edk2-stable202605
---
 pkgs/by-name/ed/edk2/package.nix | 29 +++++++++++------------------
 1 file changed, 11 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 32d2848178e1..3269e0d4882c 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   applyPatches,
   libuuid,
   bc,
@@ -29,18 +28,23 @@ let
       "LOONGARCH64"
     else
       throw "Unsupported architecture";
+
+  # The toolchain definition uses different variables for different architectures.
+  targetPrefixes = lib.genAttrs [ "GCC_BIN" "GCC_${targetArch}_PREFIX" ] (
+    lib.const stdenv.cc.targetPrefix
+  );
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "edk2";
-  version = "202602";
+  version = "202605";
 
   srcWithVendoring = fetchFromGitHub {
     owner = "tianocore";
     repo = "edk2";
     tag = "edk2-stable${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-TeMGpqVpXYRaeLjjg/aWHjtvfJpEfauA7Xg7dfe3XNg=";
+    hash = "sha256-sUqLocdX7lxN2pEdn84Cjh8pOzYqIeKqO144XhwKA30=";
   };
 
   src = applyPatches {
@@ -48,12 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     src = finalAttrs.srcWithVendoring;
 
     patches = [
-      # pass targetPrefix as an env var
-      (fetchpatch {
-        url = "https://src.fedoraproject.org/rpms/edk2/raw/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/0021-Tweak-the-tools_def-to-support-cross-compiling.patch";
-        hash = "sha256-E1/fiFNVx0aB1kOej2DJ2DlBIs9tAAcxoedym2Zhjxw=";
-      })
-
       ./fix-cross-compilation-antlr-dlg.patch
     ];
 
@@ -106,10 +104,8 @@ stdenv.mkDerivation (finalAttrs: {
       + lib.optionalString (stdenv.cc.isGNU) " -Wno-error=stringop-truncation"
       + lib.optionalString (stdenv.hostPlatform.isDarwin) " -Wno-error=macro-redefined";
     PYTHON_COMMAND = lib.getExe pythonEnv;
-    # trick taken from https://src.fedoraproject.org/rpms/edk2/blob/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/edk2.spec#_319
-    ${"GCC5_${targetArch}_PREFIX"} = stdenv.cc.targetPrefix;
-
-  };
+  }
+  // targetPrefixes;
 
   hardeningDisable = [
     "format"
@@ -169,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
         finalAttrsInner:
         let
           attrs = lib.toFunction attrsOrFun finalAttrsInner;
-          buildType = attrs.buildType or (if stdenv.hostPlatform.isDarwin then "CLANGPDB" else "GCC5");
+          buildType = attrs.buildType or (if stdenv.hostPlatform.isDarwin then "CLANGPDB" else "GCC");
         in
         {
           inherit (finalAttrs) src;
@@ -212,10 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
           "env"
         ]
         // {
-          env = {
-            ${"GCC5_${targetArch}_PREFIX"} = stdenv.cc.targetPrefix;
-          }
-          // (attrs.env or { });
+          env = targetPrefixes // (attrs.env or { });
         }
       );
   };
