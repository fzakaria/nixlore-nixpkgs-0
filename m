From: "Domenic Marcelli" <spartanxd31@vt.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fix: ran nix fmt to bring omnissa-horizon-client up to standard
Date: Wed, 27 May 2026 00:41:00 +0000
Message-ID: <524650.patch.519287b922bb@nixpkgs.nixlore.dev>
In-Reply-To: <524650@nixpkgs.nixlore.dev>
References: <524650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524650/commits/519287b922bb0ddf77c2c7b0c5fd24d3594610fd
X-GitHub-Login: spartanxd31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../om/omnissa-horizon-client/package.nix     | 54 +++++++++++--------
 1 file changed, 32 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index fb9ca3b93400..9f9f09450b71 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -1,13 +1,24 @@
-{ stdenv, lib, buildFHSEnv, copyDesktopItems, fetchurl
-, gsettings-desktop-schemas, makeDesktopItem, makeWrapper, opensc, writeTextDir
-, configText ? "", }:
+{
+  stdenv,
+  lib,
+  buildFHSEnv,
+  copyDesktopItems,
+  fetchurl,
+  gsettings-desktop-schemas,
+  makeDesktopItem,
+  makeWrapper,
+  opensc,
+  writeTextDir,
+  configText ? "",
+}:
 let
   version = "2605";
 
-  sysArch = if stdenv.hostPlatform.system == "x86_64-linux" then
-    "x64"
-  else
-    throw "Unsupported system: ${stdenv.hostPlatform.system}";
+  sysArch =
+    if stdenv.hostPlatform.system == "x86_64-linux" then
+      "x64"
+    else
+      throw "Unsupported system: ${stdenv.hostPlatform.system}";
   # The downloaded archive also contains ARM binaries, but these have not been tested.
 
   # For USB support, ensure that /var/run/omnissa/<YOUR-UID>
@@ -28,10 +39,8 @@ let
     pname = "omnissa-horizon-files";
     inherit version;
     src = fetchurl {
-      url =
-        "https://download3.omnissa.com/software/CART27FQ1_LIN_2603_TARBALL/Omnissa-Horizon-Client-Linux-2603-8.18.0-24120621798.tar.gz";
-      hash =
-        "sha256:acd30479cec91ee693bbd685880fa3834f3678f8dd336511bb9d732f134f71d7";
+      url = "https://download3.omnissa.com/software/CART27FQ1_LIN_2603_TARBALL/Omnissa-Horizon-Client-Linux-2603-8.18.0-24120621798.tar.gz";
+      hash = "sha256:acd30479cec91ee693bbd685880fa3834f3678f8dd336511bb9d732f134f71d7";
 
     };
     nativeBuildInputs = [ makeWrapper ];
@@ -60,14 +69,15 @@ let
     '';
   };
 
-  omnissaFHSUserEnv = pname:
+  omnissaFHSUserEnv =
+    pname:
     buildFHSEnv {
       inherit pname version;
 
       runScript = "${omnissaHorizonClientFiles}/bin/${pname}_wrapper";
 
-      targetPkgs = pkgs:
-        with pkgs; [
+      targetPkgs =
+        pkgs: with pkgs; [
           at-spi2-atk
           atk
           cairo
@@ -116,11 +126,14 @@ let
     desktopName = "Omnissa Horizon Client";
     icon = "${omnissaHorizonClientFiles}/share/icons/horizon-client.png";
     exec = "${omnissaFHSUserEnv mainProgram}/bin/${mainProgram} %u";
-    mimeTypes =
-      [ "x-scheme-handler/horizon-client" "x-scheme-handler/vmware-view" ];
+    mimeTypes = [
+      "x-scheme-handler/horizon-client"
+      "x-scheme-handler/vmware-view"
+    ];
   };
 
-in stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
   pname = "omnissa-horizon-client";
   inherit version;
 
@@ -134,9 +147,7 @@ in stdenv.mkDerivation {
     runHook preInstall
     mkdir -p $out/bin
     ln -s ${omnissaFHSUserEnv "horizon-client"}/bin/horizon-client $out/bin/
-    ln -s ${
-      omnissaFHSUserEnv "omnissa-usbarbitrator"
-    }/bin/omnissa-usbarbitrator $out/bin/
+    ln -s ${omnissaFHSUserEnv "omnissa-usbarbitrator"}/bin/omnissa-usbarbitrator $out/bin/
     runHook postInstall
   '';
 
@@ -146,8 +157,7 @@ in stdenv.mkDerivation {
 
   meta = {
     inherit mainProgram;
-    description =
-      "Allows you to connect to your Omnissa Horizon virtual desktop";
+    description = "Allows you to connect to your Omnissa Horizon virtual desktop";
     homepage = "https://www.omnissa.com/products/horizon-8/";
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
