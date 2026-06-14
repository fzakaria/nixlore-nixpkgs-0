From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] irrlicht: switch to finalAttrs, strictDeps, and structuredAttrs, move top-level attribute out of top-level
Date: Sun, 14 Jun 2026 16:07:40 +0000
Message-ID: <531705.patch.cda0ea74e366@nixpkgs.nixlore.dev>
In-Reply-To: <531705@nixpkgs.nixlore.dev>
References: <531705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531705/commits/cda0ea74e3666174b1135fb8aaf45e6bc544d5ca
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor Composer 2.5
---
 .../development/libraries/irrlicht/common.nix |  11 --
 .../libraries/irrlicht/default.nix            | 108 ++++++++++--------
 pkgs/development/libraries/irrlicht/mac.nix   |  18 +--
 pkgs/top-level/all-packages.nix               |   7 +-
 4 files changed, 70 insertions(+), 74 deletions(-)
 delete mode 100644 pkgs/development/libraries/irrlicht/common.nix

diff --git a/pkgs/development/libraries/irrlicht/common.nix b/pkgs/development/libraries/irrlicht/common.nix
deleted file mode 100644
index becfde842993..000000000000
--- a/pkgs/development/libraries/irrlicht/common.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ fetchzip }:
-
-rec {
-  pname = "irrlicht";
-  version = "1.8.5";
-
-  src = fetchzip {
-    url = "mirror://sourceforge/irrlicht/${pname}-${version}.zip";
-    hash = "sha256-cTkzxquMLl84/cSDZnSSQsmXRX/htV8M5NUTbnQuHoM=";
-  };
-}
diff --git a/pkgs/development/libraries/irrlicht/default.nix b/pkgs/development/libraries/irrlicht/default.nix
index b494459c245a..f191ed8e801b 100644
--- a/pkgs/development/libraries/irrlicht/default.nix
+++ b/pkgs/development/libraries/irrlicht/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  callPackage,
   fetchzip,
   libGLU,
   libGL,
@@ -11,53 +12,64 @@
 }:
 
 let
-  common = import ./common.nix { inherit fetchzip; };
-in
+  version = "1.8.5";
 
-stdenv.mkDerivation {
-  pname = common.pname;
-  version = common.version;
-
-  src = common.src;
-
-  postPatch = ''
-    sed -i -e '/sys\/sysctl.h/d' source/Irrlicht/COSOperator.cpp
-  ''
-  + lib.optionalString stdenv.hostPlatform.isAarch64 ''
-    substituteInPlace source/Irrlicht/Makefile \
-      --replace "-DIRRLICHT_EXPORTS=1" "-DIRRLICHT_EXPORTS=1 -DPNG_ARM_NEON_OPT=0"
-  '';
-
-  preConfigure = ''
-    cd source/Irrlicht
-  '';
-
-  preBuild = ''
-    makeFlagsArray+=(sharedlib NDEBUG=1 LDFLAGS="-lX11 -lGL -lXxf86vm")
-  '';
-
-  enableParallelBuilding = true;
-
-  preInstall = ''
-    sed -i s,/usr/local/lib,$out/lib, Makefile
-    mkdir -p $out/lib
-  '';
-
-  buildInputs = [
-    libGLU
-    libGL
-    libxrandr
-    libx11
-    libxxf86vm
-  ]
-  ++ lib.optional stdenv.hostPlatform.isAarch64 zlib;
-
-  meta = {
-    homepage = "https://irrlicht.sourceforge.io/";
-    license = lib.licenses.zlib;
-    description = "Open source high performance realtime 3D engine written in C++";
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    # The last successful Darwin Hydra build was in 2023
-    broken = stdenv.hostPlatform.isDarwin;
+  linuxSrc = fetchzip {
+    url = "mirror://sourceforge/irrlicht/irrlicht-${version}.zip";
+    hash = "sha256-cTkzxquMLl84/cSDZnSSQsmXRX/htV8M5NUTbnQuHoM=";
   };
-}
+in
+
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./mac.nix {
+    inherit version linuxSrc;
+  }
+else
+  stdenv.mkDerivation (finalAttrs: {
+    pname = "irrlicht";
+    inherit version;
+
+    src = linuxSrc;
+
+    __structuredAttrs = true;
+    strictDeps = true;
+
+    postPatch = ''
+      sed -i -e '/sys\/sysctl.h/d' source/Irrlicht/COSOperator.cpp
+    ''
+    + lib.optionalString stdenv.hostPlatform.isAarch64 ''
+      substituteInPlace source/Irrlicht/Makefile \
+        --replace "-DIRRLICHT_EXPORTS=1" "-DIRRLICHT_EXPORTS=1 -DPNG_ARM_NEON_OPT=0"
+    '';
+
+    preConfigure = ''
+      cd source/Irrlicht
+    '';
+
+    preBuild = ''
+      makeFlagsArray+=(sharedlib NDEBUG=1 LDFLAGS="-lX11 -lGL -lXxf86vm")
+    '';
+
+    enableParallelBuilding = true;
+
+    preInstall = ''
+      sed -i s,/usr/local/lib,$out/lib, Makefile
+      mkdir -p $out/lib
+    '';
+
+    buildInputs = [
+      libGLU
+      libGL
+      libxrandr
+      libx11
+      libxxf86vm
+    ]
+    ++ lib.optional stdenv.hostPlatform.isAarch64 zlib;
+
+    meta = {
+      homepage = "https://irrlicht.sourceforge.io/";
+      license = lib.licenses.zlib;
+      description = "Open source high performance realtime 3D engine written in C++";
+      platforms = lib.platforms.linux;
+    };
+  })
diff --git a/pkgs/development/libraries/irrlicht/mac.nix b/pkgs/development/libraries/irrlicht/mac.nix
index 2a1d8d7b0667..32d47fcaaee4 100644
--- a/pkgs/development/libraries/irrlicht/mac.nix
+++ b/pkgs/development/libraries/irrlicht/mac.nix
@@ -1,18 +1,15 @@
 {
   lib,
   stdenv,
-  fetchzip,
   fetchFromGitHub,
   cmake,
+  version,
+  linuxSrc,
 }:
 
-let
-  common = import ./common.nix { inherit fetchzip; };
-in
-
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "irrlicht-mac";
-  version = common.version;
+  inherit version;
 
   src = fetchFromGitHub {
     owner = "quiark";
@@ -21,8 +18,11 @@ stdenv.mkDerivation {
     hash = "sha256-scV1eiLWG1aTUNwW528hAzCjN+xvDKHh5cTQL3y2UIE=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   postUnpack = ''
-    cp -r ${common.src}/* $sourceRoot/
+    cp -r ${linuxSrc}/* $sourceRoot/
     chmod -R 777 $sourceRoot
   '';
 
@@ -45,4 +45,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.darwin;
     broken = true;
   };
-}
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 979e2f3bd7d1..550d620c402c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5551,12 +5551,7 @@ with pkgs;
 
   ios-cross-compile = callPackage ../development/compilers/ios-cross-compile/9.2.nix { };
 
-  irrlicht =
-    if !stdenv.hostPlatform.isDarwin then
-      callPackage ../development/libraries/irrlicht { }
-    else
-      callPackage ../development/libraries/irrlicht/mac.nix {
-      };
+  irrlicht = callPackage ../development/libraries/irrlicht { };
 
   iso-flags-png-320x240 = iso-flags.overrideAttrs (oldAttrs: {
     buildFlags = [ "png-country-320x240-fancy" ];
