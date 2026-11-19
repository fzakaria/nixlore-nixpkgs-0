From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmt32emu: 2.8.5 -> 2.8.6
Date: Thu, 19 Nov 2026 20:48:11 +0000
Message-ID: <590590.patch.6010913ea438@nixpkgs.nixlore.dev>
In-Reply-To: <590590@nixpkgs.nixlore.dev>
References: <590590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590590/commits/6010913ea4388d0fa73c2ad0c9dad09a2ed970b7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OPNA2608 <opna2608@protonmail.com>
---
 pkgs/by-name/li/libmt32emu/package.nix | 48 +++++++++++++++++++++-----
 1 file changed, 39 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/libmt32emu/package.nix b/pkgs/by-name/li/libmt32emu/package.nix
index 2324cb20d378..a34bd446058f 100644
--- a/pkgs/by-name/li/libmt32emu/package.nix
+++ b/pkgs/by-name/li/libmt32emu/package.nix
@@ -4,20 +4,22 @@
   fetchFromGitHub,
   gitUpdater,
   nix,
+  testers,
   writeShellApplication,
   _experimental-update-script-combinators,
   cmake,
+  doctest,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libmt32emu";
-  version = "2.8.5";
+  version = "2.8.6";
 
   src = fetchFromGitHub {
     owner = "munt";
     repo = "munt";
     tag = "libmt32emu_${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
-    hash = "sha256-4OgDQ018K4RolmvDnpteZFQoqkWS7n9/o/MziifGDdQ=";
+    hash = "sha256-vCOec3DwYeQqSDpvGGON5IxI1lueuJM9d8XAufgCL9w=";
   };
 
   outputs = [
@@ -25,22 +27,48 @@ stdenv.mkDerivation (finalAttrs: {
     "dev"
   ];
 
+  postPatch = ''
+    substituteInPlace mt32emu/src/mt32emu.pc.in \
+      --replace-fail \
+        'libdir=''${exec_prefix}/@CMAKE_INSTALL_LIBDIR@' \
+        'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
+      --replace-fail \
+        'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' \
+        'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     cmake
   ];
 
+  checkInputs = [
+    doctest
+  ];
+
   cmakeFlags = [
-    "-Dmunt_WITH_MT32EMU_SMF2WAV=OFF"
-    "-Dmunt_WITH_MT32EMU_QT=OFF"
+    (lib.strings.cmakeBool "munt_WITH_MT32EMU_SMF2WAV" false)
+    (lib.strings.cmakeBool "munt_WITH_MT32EMU_QT" false)
+    (lib.strings.cmakeFeature "libmt32emu_MATH_TYPE_FOR_FLOAT_RENDERER" "Standard") # best accuracy
+    (lib.strings.cmakeBool "libmt32emu_TESTS_DETAILED" true)
   ];
 
-  postFixup = ''
-    substituteInPlace "$dev"/lib/pkgconfig/mt32emu.pc \
-      --replace '=''${exec_prefix}//' '=/' \
-      --replace "$dev/$dev/" "$dev/"
-  '';
+  doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   passthru = {
+    tests = {
+      cmake = testers.hasCmakeConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        versionCheck = true;
+      };
+    };
+
     # Otherwise x.y.z in version != x_y_z in tag, and bump to same version is attempted
     unfixVersionScript = writeShellApplication {
       name = "unfix-libmt32emu-version";
@@ -98,5 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [ OPNA2608 ];
     platforms = lib.platforms.unix; # Not tested on ReactOS yet :)
+    cmakeConfigModules = [ "MT32Emu" ];
+    pkgConfigModules = [ "mt32emu" ];
   };
 })
