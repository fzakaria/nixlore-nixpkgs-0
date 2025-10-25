From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] various: hardcode desktopName values and remove from let bindings
Date: Sat, 25 Oct 2025 15:34:53 +0000
Message-ID: <455567.patch.f92f8da179cd@nixpkgs.nixlore.dev>
In-Reply-To: <455567@nixpkgs.nixlore.dev>
References: <455567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455567/commits/f92f8da179cdc1fdb2ba291b460df965e2c6c098
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/opentrack/default.nix  |  4 +--
 .../video/anilibria-winmaclinux/default.nix   |  8 +++---
 pkgs/by-name/bo/boxflat/package.nix           |  6 ++---
 pkgs/by-name/fr/freefilesync/package.nix      | 16 ++++++------
 pkgs/by-name/fu/furmark/package.nix           | 12 ++++-----
 pkgs/by-name/hd/hdfview/package.nix           |  8 +++---
 pkgs/by-name/ip/ipmiview/package.nix          |  4 +--
 pkgs/by-name/jp/jprofiler/package.nix         | 26 +++++++++----------
 pkgs/by-name/sr/srb2/package.nix              |  8 +++---
 pkgs/by-name/sr/srb2kart/package.nix          |  6 ++---
 pkgs/by-name/tl/tlaplus-toolbox/package.nix   | 24 ++++++++---------
 .../appimage-run/default.nix                  | 21 +++++++--------
 12 files changed, 68 insertions(+), 75 deletions(-)

diff --git a/pkgs/applications/misc/opentrack/default.nix b/pkgs/applications/misc/opentrack/default.nix
index 097378626fe3..c58b556de962 100644
--- a/pkgs/applications/misc/opentrack/default.nix
+++ b/pkgs/applications/misc/opentrack/default.nix
@@ -87,14 +87,14 @@ mkDerivation {
   '';
 
   desktopItems = [
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       name = "opentrack";
       exec = "opentrack";
       icon = fetchurl {
         url = "https://github.com/opentrack/opentrack/raw/opentrack-${version}/gui/images/opentrack.png";
         hash = "sha256-9k3jToEpdW14ErbNGHM4c0x/LH7k14RmtvY4dOYnITQ=";
       };
-      desktopName = name;
+      desktopName = "opentrack";
       genericName = "Head tracking software";
       categories = [ "Utility" ];
     })
diff --git a/pkgs/applications/video/anilibria-winmaclinux/default.nix b/pkgs/applications/video/anilibria-winmaclinux/default.nix
index 5b1fa114902d..1b162bca57ee 100644
--- a/pkgs/applications/video/anilibria-winmaclinux/default.nix
+++ b/pkgs/applications/video/anilibria-winmaclinux/default.nix
@@ -87,11 +87,11 @@ mkDerivation rec {
   ++ lib.optionals withMPV [ mpv-unwrapped.dev ];
 
   desktopItems = [
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       name = "AniLibria";
-      desktopName = name;
+      desktopName = "AniLibria";
       icon = "anilibria";
-      comment = meta.description;
+      comment = "AniLibria cross platform desktop client";
       genericName = "AniLibria desktop client";
       categories = [
         "Qt"
@@ -99,7 +99,7 @@ mkDerivation rec {
         "Player"
       ];
       keywords = [ "anime" ];
-      exec = name;
+      exec = "AniLibria";
       terminal = false;
     })
   ];
diff --git a/pkgs/by-name/bo/boxflat/package.nix b/pkgs/by-name/bo/boxflat/package.nix
index 991bb43dc7f4..36e0465ab654 100644
--- a/pkgs/by-name/bo/boxflat/package.nix
+++ b/pkgs/by-name/bo/boxflat/package.nix
@@ -89,14 +89,14 @@ python3Packages.buildPythonPackage rec {
   '';
 
   desktopItems = [
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       name = "Boxflat";
-      desktopName = name;
+      desktopName = "Boxflat";
       genericName = "settings";
       comment = "Moza Racing settings app";
       exec = "boxflat";
       icon = "io.github.lawstorant.boxflat";
-      startupWMClass = icon;
+      startupWMClass = "io.github.lawstorant.boxflat";
       startupNotify = true;
       categories = [
         "Game"
diff --git a/pkgs/by-name/fr/freefilesync/package.nix b/pkgs/by-name/fr/freefilesync/package.nix
index f9ec4d5035f0..62e097c4bec1 100644
--- a/pkgs/by-name/fr/freefilesync/package.nix
+++ b/pkgs/by-name/fr/freefilesync/package.nix
@@ -113,23 +113,23 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   desktopItems = [
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       name = "FreeFileSync";
-      desktopName = name;
+      desktopName = "FreeFileSync";
       genericName = "Folder Comparison and Synchronization";
-      icon = name;
-      exec = name;
+      icon = "FreeFileSync";
+      exec = "FreeFileSync";
       categories = [
         "Utility"
         "FileTools"
       ];
     })
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       name = "RealTimeSync";
-      desktopName = name;
+      desktopName = "RealTimeSync";
       genericName = "Automated Synchronization";
-      icon = name;
-      exec = name;
+      icon = "RealTimeSync";
+      exec = "RealTimeSync";
       categories = [
         "Utility"
         "FileTools"
diff --git a/pkgs/by-name/fu/furmark/package.nix b/pkgs/by-name/fu/furmark/package.nix
index c4a4f2b18e62..c0371532f243 100644
--- a/pkgs/by-name/fu/furmark/package.nix
+++ b/pkgs/by-name/fu/furmark/package.nix
@@ -15,8 +15,6 @@
 }:
 
 let
-  description = "OpenGL and Vulkan Benchmark and Stress Test";
-
   versions = {
     "x86_64-linux" = "2.3.0.0";
     "aarch64-linux" = "2.3.0.0";
@@ -75,12 +73,12 @@ stdenv.mkDerivation (finalAttrs: {
   appendRunpaths = [ (lib.makeLibraryPath [ vulkan-loader ]) ];
 
   desktopItems = [
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       name = "FurMark";
       exec = "FurMark_GUI";
-      comment = description;
-      desktopName = name;
-      genericName = name;
+      comment = "OpenGL and Vulkan Benchmark and Stress Test";
+      desktopName = "FurMark";
+      genericName = "FurMark";
       icon = fetchurl {
         url = "https://www.geeks3d.com/furmark/i/20240220-furmark-logo-02.png";
         hash = "sha256-EqhWQgTEmF/2AcqDxgGtr2m5SMYup28hPEhI6ssFw7g=";
@@ -110,6 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    inherit description;
+    description = "OpenGL and Vulkan Benchmark and Stress Test";
   };
 })
diff --git a/pkgs/by-name/hd/hdfview/package.nix b/pkgs/by-name/hd/hdfview/package.nix
index d1a0a43f2c38..f83e830ffee7 100644
--- a/pkgs/by-name/hd/hdfview/package.nix
+++ b/pkgs/by-name/hd/hdfview/package.nix
@@ -55,11 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postBuild
     '';
 
-  desktopItem = makeDesktopItem rec {
+  desktopItem = makeDesktopItem {
     name = "HDFView";
-    desktopName = name;
-    exec = name;
-    icon = name;
+    desktopName = "HDFView";
+    exec = "HDFView";
+    icon = "HDFView";
     comment = finalAttrs.finalPackage.meta.description;
     categories = [
       "Science"
diff --git a/pkgs/by-name/ip/ipmiview/package.nix b/pkgs/by-name/ip/ipmiview/package.nix
index 82c1de7528b8..2d29ae1f9028 100644
--- a/pkgs/by-name/ip/ipmiview/package.nix
+++ b/pkgs/by-name/ip/ipmiview/package.nix
@@ -58,10 +58,10 @@ stdenv.mkDerivation rec {
       runHook postBuild
     '';
 
-  desktopItem = makeDesktopItem rec {
+  desktopItem = makeDesktopItem {
     name = "IPMIView";
     exec = "IPMIView";
-    desktopName = name;
+    desktopName = "IPMIView";
     genericName = "Supermicro BMC manager";
     categories = [ "Network" ];
   };
diff --git a/pkgs/by-name/jp/jprofiler/package.nix b/pkgs/by-name/jp/jprofiler/package.nix
index 3e380282639a..f426350d2999 100644
--- a/pkgs/by-name/jp/jprofiler/package.nix
+++ b/pkgs/by-name/jp/jprofiler/package.nix
@@ -10,12 +10,10 @@
 }:
 
 let
-  jdk = jdk11;
   pname = "jprofiler";
   version = "14.0.5";
-  nameApp = "JProfiler";
 
-  meta = {
+  baseMeta = {
     description = "Java profiler for deep JVM analysis";
     longDescription = ''
       JProfiler bridges high-level analytics and low-level JVM data,
@@ -46,11 +44,11 @@ let
 
   desktopItems = [
     (makeDesktopItem {
-      name = pname;
-      exec = pname;
-      icon = pname;
-      comment = meta.description;
-      desktopName = nameApp;
+      name = "jprofiler";
+      exec = "jprofiler";
+      icon = "jprofiler";
+      comment = "Java profiler for deep JVM analysis";
+      desktopName = "JProfiler";
       genericName = "Java Profiler Tool";
       categories = [ "Development" ];
     })
@@ -80,7 +78,7 @@ let
       rm -rf $out/bin/linux-musl*
 
       for f in $(find $out/bin -type f -executable); do
-        wrapProgram $f --set JAVA_HOME "${jdk.home}"
+        wrapProgram $f --set JAVA_HOME "${jdk11.home}"
       done
 
       install -Dm644 "./.install4j/i4j_extf_7_1u09tly_16qtnph.png" \
@@ -89,7 +87,7 @@ let
       runHook postInstall
     '';
 
-    meta = meta // {
+    meta = baseMeta // {
       platforms = lib.platforms.linux;
     };
   };
@@ -110,19 +108,19 @@ let
       runHook postUnpack
     '';
 
-    sourceRoot = nameApp;
+    sourceRoot = "JProfiler";
 
     installPhase = ''
       runHook preInstall
 
       mkdir -p $out/{Applications,bin}
-      cp -R ${nameApp}.app $out/Applications/
-      makeWrapper $out/Applications/${nameApp}.app/Contents/MacOS/JavaApplicationStub $out/bin/${pname}
+      cp -R JProfiler.app $out/Applications/
+      makeWrapper $out/Applications/JProfiler.app/Contents/MacOS/JavaApplicationStub $out/bin/jprofiler
 
       runHook postInstall
     '';
 
-    meta = meta // {
+    meta = baseMeta // {
       platforms = lib.platforms.darwin;
     };
   };
diff --git a/pkgs/by-name/sr/srb2/package.nix b/pkgs/by-name/sr/srb2/package.nix
index 855ad6be86bb..8af5204ca775 100644
--- a/pkgs/by-name/sr/srb2/package.nix
+++ b/pkgs/by-name/sr/srb2/package.nix
@@ -79,13 +79,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   desktopItems = [
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       name = "Sonic Robo Blast 2";
       exec = "srb2";
       icon = "srb2";
-      comment = finalAttrs.meta.description;
-      desktopName = name;
-      genericName = name;
+      comment = "Sonic Robo Blast 2 is a 3D Sonic the Hedgehog fangame based on a modified version of Doom Legacy";
+      desktopName = "Sonic Robo Blast 2";
+      genericName = "Sonic Robo Blast 2";
       categories = [ "Game" ];
       startupWMClass = ".srb2-wrapped";
     })
diff --git a/pkgs/by-name/sr/srb2kart/package.nix b/pkgs/by-name/sr/srb2kart/package.nix
index adfb3aff654d..b3ef7d1c4302 100644
--- a/pkgs/by-name/sr/srb2kart/package.nix
+++ b/pkgs/by-name/sr/srb2kart/package.nix
@@ -71,13 +71,13 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   desktopItems = [
-    (makeDesktopItem rec {
+    (makeDesktopItem {
       name = "Sonic Robo Blast 2 Kart";
       exec = "srb2kart";
       icon = "srb2kart";
       comment = "Kart racing mod based on SRB2";
-      desktopName = name;
-      genericName = name;
+      desktopName = "Sonic Robo Blast 2 Kart";
+      genericName = "Sonic Robo Blast 2 Kart";
       startupWMClass = ".srb2kart-wrapped";
       categories = [ "Game" ];
     })
diff --git a/pkgs/by-name/tl/tlaplus-toolbox/package.nix b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
index 15e9e1857a14..e5bb235414c0 100644
--- a/pkgs/by-name/tl/tlaplus-toolbox/package.nix
+++ b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
@@ -11,19 +11,6 @@
   wrapGAppsHook3,
 }:
 
-let
-  desktopItem = makeDesktopItem rec {
-    name = "TLA+Toolbox";
-    exec = "tla-toolbox";
-    icon = "tla-toolbox";
-    comment = "IDE for TLA+";
-    desktopName = name;
-    genericName = comment;
-    categories = [ "Development" ];
-    startupWMClass = "TLA+ Toolbox";
-  };
-
-in
 stdenv.mkDerivation rec {
   pname = "tla-toolbox";
   version = "1.7.1";
@@ -41,6 +28,17 @@ stdenv.mkDerivation rec {
 
   dontWrapGApps = true;
 
+  desktopItem = makeDesktopItem {
+    name = "TLA+Toolbox";
+    exec = "tla-toolbox";
+    icon = "tla-toolbox";
+    comment = "IDE for TLA+";
+    desktopName = "TLA+Toolbox";
+    genericName = "IDE for TLA+";
+    categories = [ "Development" ];
+    startupWMClass = "TLA+ Toolbox";
+  };
+
   installPhase = ''
     runHook preInstall
 
diff --git a/pkgs/tools/package-management/appimage-run/default.nix b/pkgs/tools/package-management/appimage-run/default.nix
index 107da1eb8842..b71bf275e3d3 100644
--- a/pkgs/tools/package-management/appimage-run/default.nix
+++ b/pkgs/tools/package-management/appimage-run/default.nix
@@ -3,19 +3,15 @@
   appimageTools,
   buildFHSEnv,
   makeDesktopItem,
-  extraPkgs ? pkgs: [ ],
+  extraPkgs ? [ ],
   appimage-run-tests ? null,
 }:
 
 let
-  name = "appimage-run";
-
-  fhsArgs = appimageTools.defaultFhsEnvArgs;
-
   desktopItem = makeDesktopItem {
-    inherit name;
-    exec = name;
-    desktopName = name;
+    name = "appimage-run";
+    exec = "appimage-run";
+    desktopName = "appimage-run";
     genericName = "AppImage runner";
     noDisplay = true;
     mimeTypes = [
@@ -29,10 +25,13 @@ let
   };
 in
 buildFHSEnv (
-  lib.recursiveUpdate fhsArgs {
-    inherit name;
+  lib.recursiveUpdate appimageTools.defaultFhsEnvArgs {
+    name = "appimage-run";
+
+    targetPkgs =
+      pkgs:
+      [ appimageTools.appimage-exec ] ++ appimageTools.defaultFhsEnvArgs.targetPkgs pkgs ++ extraPkgs;
 
-    targetPkgs = pkgs: [ appimageTools.appimage-exec ] ++ fhsArgs.targetPkgs pkgs ++ extraPkgs pkgs;
     runScript = "appimage-exec.sh";
 
     extraInstallCommands = ''
