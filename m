From: "YoshiRulz" <OSSYoshiRulz+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkLibretroCore: split output
Date: Wed, 09 Sep 2026 23:53:53 +0000
Message-ID: <561765.patch.c6dc132cc47d@nixpkgs.nixlore.dev>
In-Reply-To: <561765@nixpkgs.nixlore.dev>
References: <561765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561765/commits/c6dc132cc47d19fce416b49452474ef8755883b9
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/kodi/addons/libretro-2048/default.nix | 4 ++--
 pkgs/applications/video/kodi/addons/libretro-fuse/default.nix | 4 ++--
 .../video/kodi/addons/libretro-genplus/default.nix            | 4 ++--
 pkgs/applications/video/kodi/addons/libretro-gw/default.nix   | 4 ++--
 pkgs/applications/video/kodi/addons/libretro-mgba/default.nix | 4 ++--
 .../video/kodi/addons/libretro-nestopia/default.nix           | 4 ++--
 .../video/kodi/addons/libretro-snes9x/default.nix             | 4 ++--
 pkgs/by-name/li/libretroPackages/mkLibretroCore.nix           | 4 +++-
 8 files changed, 17 insertions(+), 15 deletions(-)

diff --git a/pkgs/applications/video/kodi/addons/libretro-2048/default.nix b/pkgs/applications/video/kodi/addons/libretro-2048/default.nix
index 548ea3d4b2f5..090626238981 100644
--- a/pkgs/applications/video/kodi/addons/libretro-2048/default.nix
+++ b/pkgs/applications/video/kodi/addons/libretro-2048/default.nix
@@ -19,10 +19,10 @@ buildKodiBinaryAddon rec {
   };
 
   extraCMakeFlags = [
-    "-D2048_LIB=${twenty-fortyeight}/lib/retroarch/cores/2048_libretro.so"
+    "-D2048_LIB=${lib.getLib twenty-fortyeight}/lib/retroarch/cores/2048_libretro.so"
   ];
 
-  extraBuildInputs = [ twenty-fortyeight ];
+  extraBuildInputs = [ (lib.getLib twenty-fortyeight) ];
   propagatedBuildInputs = [
     libretro
   ];
diff --git a/pkgs/applications/video/kodi/addons/libretro-fuse/default.nix b/pkgs/applications/video/kodi/addons/libretro-fuse/default.nix
index e150d2422708..5fa30d62f1ca 100644
--- a/pkgs/applications/video/kodi/addons/libretro-fuse/default.nix
+++ b/pkgs/applications/video/kodi/addons/libretro-fuse/default.nix
@@ -19,10 +19,10 @@ buildKodiBinaryAddon rec {
   };
 
   extraCMakeFlags = [
-    "-DFUSE_LIB=${fuse}/lib/retroarch/cores/fuse_libretro.so"
+    "-DFUSE_LIB=${lib.getLib fuse}/lib/retroarch/cores/fuse_libretro.so"
   ];
 
-  extraBuildInputs = [ fuse ];
+  extraBuildInputs = [ (lib.getLib fuse) ];
   propagatedBuildInputs = [
     libretro
   ];
diff --git a/pkgs/applications/video/kodi/addons/libretro-genplus/default.nix b/pkgs/applications/video/kodi/addons/libretro-genplus/default.nix
index e8762e8c6bb0..03e253306b34 100644
--- a/pkgs/applications/video/kodi/addons/libretro-genplus/default.nix
+++ b/pkgs/applications/video/kodi/addons/libretro-genplus/default.nix
@@ -19,10 +19,10 @@ buildKodiBinaryAddon rec {
   };
 
   extraCMakeFlags = [
-    "-DGENPLUS_LIB=${genesis-plus-gx}/lib/retroarch/cores/genesis_plus_gx_libretro.so"
+    "-DGENPLUS_LIB=${lib.getLib genesis-plus-gx}/lib/retroarch/cores/genesis_plus_gx_libretro.so"
   ];
 
-  extraBuildInputs = [ genesis-plus-gx ];
+  extraBuildInputs = [ (lib.getLib genesis-plus-gx) ];
   propagatedBuildInputs = [
     libretro
   ];
diff --git a/pkgs/applications/video/kodi/addons/libretro-gw/default.nix b/pkgs/applications/video/kodi/addons/libretro-gw/default.nix
index 412a80c4565b..57136ef46ec1 100644
--- a/pkgs/applications/video/kodi/addons/libretro-gw/default.nix
+++ b/pkgs/applications/video/kodi/addons/libretro-gw/default.nix
@@ -20,10 +20,10 @@ buildKodiBinaryAddon rec {
   };
 
   extraCMakeFlags = [
-    "-DGW_LIB=${gw}/lib/retroarch/cores/gw_libretro.so"
+    "-DGW_LIB=${lib.getLib gw}/lib/retroarch/cores/gw_libretro.so"
   ];
 
-  extraBuildInputs = [ gw ];
+  extraBuildInputs = [ (lib.getLib gw) ];
   propagatedBuildInputs = [
     libretro
   ];
diff --git a/pkgs/applications/video/kodi/addons/libretro-mgba/default.nix b/pkgs/applications/video/kodi/addons/libretro-mgba/default.nix
index 5186818320c7..5810cb405dd1 100644
--- a/pkgs/applications/video/kodi/addons/libretro-mgba/default.nix
+++ b/pkgs/applications/video/kodi/addons/libretro-mgba/default.nix
@@ -19,10 +19,10 @@ buildKodiBinaryAddon rec {
   };
 
   extraCMakeFlags = [
-    "-DMGBA_LIB=${mgba}/lib/retroarch/cores/mgba_libretro.so"
+    "-DMGBA_LIB=${lib.getLib mgba}/lib/retroarch/cores/mgba_libretro.so"
   ];
 
-  extraBuildInputs = [ mgba ];
+  extraBuildInputs = [ (lib.getLib mgba) ];
   propagatedBuildInputs = [
     libretro
   ];
diff --git a/pkgs/applications/video/kodi/addons/libretro-nestopia/default.nix b/pkgs/applications/video/kodi/addons/libretro-nestopia/default.nix
index ae27c7d69b6d..705a3d7ea6fd 100644
--- a/pkgs/applications/video/kodi/addons/libretro-nestopia/default.nix
+++ b/pkgs/applications/video/kodi/addons/libretro-nestopia/default.nix
@@ -20,10 +20,10 @@ buildKodiBinaryAddon rec {
   };
 
   extraCMakeFlags = [
-    "-DNESTOPIA_LIB=${nestopia}/lib/retroarch/cores/nestopia_libretro.so"
+    "-DNESTOPIA_LIB=${lib.getLib nestopia}/lib/retroarch/cores/nestopia_libretro.so"
   ];
 
-  extraBuildInputs = [ nestopia ];
+  extraBuildInputs = [ (lib.getLib nestopia) ];
   propagatedBuildInputs = [
     libretro
   ];
diff --git a/pkgs/applications/video/kodi/addons/libretro-snes9x/default.nix b/pkgs/applications/video/kodi/addons/libretro-snes9x/default.nix
index 3f7ef10b048d..9d79ef62a9dd 100644
--- a/pkgs/applications/video/kodi/addons/libretro-snes9x/default.nix
+++ b/pkgs/applications/video/kodi/addons/libretro-snes9x/default.nix
@@ -19,10 +19,10 @@ buildKodiBinaryAddon rec {
   };
 
   extraCMakeFlags = [
-    "-DSNES9X_LIB=${snes9x}/lib/retroarch/cores/snes9x_libretro.so"
+    "-DSNES9X_LIB=${lib.getLib snes9x}/lib/retroarch/cores/snes9x_libretro.so"
   ];
 
-  extraBuildInputs = [ snes9x ];
+  extraBuildInputs = [ (lib.getLib snes9x) ];
   propagatedBuildInputs = [
     libretro
   ];
diff --git a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
index 32e86ae98316..241b86f72eb8 100644
--- a/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
+++ b/pkgs/by-name/li/libretroPackages/mkLibretroCore.nix
@@ -43,7 +43,7 @@ lib.extendMkDerivation {
     }:
     let
       d2u = if normalizeCore then (lib.replaceStrings [ "-" ] [ "_" ]) else (x: x);
-      coreDir = placeholder "out" + libretroCore;
+      coreDir = placeholder (if finalAttrs.includeRetroArch then "lib" else "out") + libretroCore;
       coreFilename = "${d2u core}_libretro${stdenv.hostPlatform.extensions.sharedLibrary}";
       mainProgram = "retroarch-${core}";
     in
@@ -53,6 +53,8 @@ lib.extendMkDerivation {
       buildInputs = [ zlib ] ++ extraBuildInputs;
       nativeBuildInputs = lib.optional finalAttrs.includeRetroArch makeWrapper ++ extraNativeBuildInputs;
 
+      outputs = [ "out" ] ++ lib.optional finalAttrs.includeRetroArch "lib";
+
       inherit
         enableParallelBuilding
         includeRetroArch
