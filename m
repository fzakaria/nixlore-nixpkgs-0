From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove with lib; from meta
Date: Fri, 17 Apr 2026 21:27:00 +0000
Message-ID: <511012.patch.608ba397ea80@nixpkgs.nixlore.dev>
In-Reply-To: <511012@nixpkgs.nixlore.dev>
References: <511012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511012/commits/608ba397ea80440668baafca12bef95185398f24
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/371862
Link: https://github.com/NixOS/nixpkgs/issues/208242

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ap/apidog/package.nix                        | 8 ++++----
 pkgs/by-name/au/audio-mirroring/package.nix               | 8 ++++----
 pkgs/by-name/fc/fcitx5-black-simplicity/package.nix       | 8 ++++----
 pkgs/by-name/gr/groovy-language-server/package.nix        | 8 ++++----
 pkgs/by-name/li/libtypec/package.nix                      | 8 ++++----
 pkgs/by-name/ni/nice-dcv-client/package.nix               | 8 ++++----
 pkgs/by-name/nv/nvibrant/package.nix                      | 6 +++---
 pkgs/by-name/ug/ugdb/package.nix                          | 8 ++++----
 pkgs/development/coq-modules/CakeMLExtraction/default.nix | 4 ++--
 .../coq-modules/verified-extraction/default.nix           | 4 ++--
 pkgs/development/python-modules/django-valkey/default.nix | 4 ++--
 pkgs/development/python-modules/django/6.nix              | 6 +++---
 pkgs/development/python-modules/vegafusion/default.nix    | 4 ++--
 .../custom-components/scheduler/package.nix               | 6 +++---
 .../custom-lovelace-modules/scheduler-card/package.nix    | 6 +++---
 15 files changed, 48 insertions(+), 48 deletions(-)

diff --git a/pkgs/by-name/ap/apidog/package.nix b/pkgs/by-name/ap/apidog/package.nix
index b0b73272c95c..6a61f91c51f6 100644
--- a/pkgs/by-name/ap/apidog/package.nix
+++ b/pkgs/by-name/ap/apidog/package.nix
@@ -56,13 +56,13 @@ appimageTools.wrapType2 {
 
   desktopItems = [ desktopItem ];
 
-  meta = with lib; {
+  meta = {
     description = "All-in-one API design, test, mock and documentation platform";
     homepage = "https://apidog.com";
-    license = licenses.unfree;
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "apidog";
-    maintainers = with maintainers; [ DomagojAlaber ];
+    maintainers = with lib.maintainers; [ DomagojAlaber ];
   };
 }
diff --git a/pkgs/by-name/au/audio-mirroring/package.nix b/pkgs/by-name/au/audio-mirroring/package.nix
index 975a56206512..0b76c6e66fef 100644
--- a/pkgs/by-name/au/audio-mirroring/package.nix
+++ b/pkgs/by-name/au/audio-mirroring/package.nix
@@ -51,12 +51,12 @@ stdenv.mkDerivation rec {
     pipewire
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Audio Mirroring for Linux";
     homepage = "https://github.com/mkg20001/audio-mirroring";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ mkg20001 ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ mkg20001 ];
+    platforms = lib.platforms.linux;
     mainProgram = "audio-mirroring";
   };
 }
diff --git a/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix b/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix
index 7aaf641ee0dc..e5a3b42a9e60 100644
--- a/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix
+++ b/pkgs/by-name/fc/fcitx5-black-simplicity/package.nix
@@ -29,11 +29,11 @@ stdenvNoCC.mkDerivation {
 
   passthru.updateScript = unstableGitUpdater { };
 
-  meta = with lib; {
+  meta = {
     description = "Monochrome skin that gives a simpler look to fcitx5";
     homepage = "https://github.com/fuzakebito/fcitx5-Black-Simplicity";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ alexandrutocar ];
-    platforms = platforms.all;
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ alexandrutocar ];
+    platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/gr/groovy-language-server/package.nix b/pkgs/by-name/gr/groovy-language-server/package.nix
index e8052422f7d1..74a031be08be 100644
--- a/pkgs/by-name/gr/groovy-language-server/package.nix
+++ b/pkgs/by-name/gr/groovy-language-server/package.nix
@@ -55,12 +55,12 @@ stdenv.mkDerivation (finalAttrs: rec {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/GroovyLanguageServer/groovy-language-server";
     description = "Groovy Language Server";
     longDescription = "Groovy Language Server";
-    license = licenses.asl20;
-    platforms = platforms.all;
-    maintainers = [ maintainers.guilvareux ];
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.all;
+    maintainers = [ lib.maintainers.guilvareux ];
   };
 })
diff --git a/pkgs/by-name/li/libtypec/package.nix b/pkgs/by-name/li/libtypec/package.nix
index 74f6dea699a4..5c112d896b87 100644
--- a/pkgs/by-name/li/libtypec/package.nix
+++ b/pkgs/by-name/li/libtypec/package.nix
@@ -49,15 +49,15 @@ stdenv.mkDerivation rec {
   # Don't propagate out to the dev output to avoid pulling in GUI dependencies
   propagatedBuildOutputs = [ "lib" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/libtypec/libtypec";
     description = "generic diagnostic tool interface for usb-c ports";
     longDescription = "libtypec is aimed to provide a generic interface abstracting all platform complexity for user space to develop tools for efficient USB-C port management. The library can also enable development of diagnostic and debug tools to debug system issues around USB-C/USB PD topology.";
-    platforms = platforms.linux;
-    license = with licenses; [
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
       mit
       gpl2Only
     ];
-    maintainers = with maintainers; [ johnazoidberg ];
+    maintainers = with lib.maintainers; [ johnazoidberg ];
   };
 }
diff --git a/pkgs/by-name/ni/nice-dcv-client/package.nix b/pkgs/by-name/ni/nice-dcv-client/package.nix
index 49ad07072120..3bbf19da8a80 100644
--- a/pkgs/by-name/ni/nice-dcv-client/package.nix
+++ b/pkgs/by-name/ni/nice-dcv-client/package.nix
@@ -106,13 +106,13 @@ stdenv.mkDerivation {
       ${glib.dev}/bin/glib-compile-schemas $out/share/glib-2.0/schemas
     '';
 
-  meta = with lib; {
+  meta = {
     description = "High-performance remote display protocol";
     homepage = "https://aws.amazon.com/hpc/dcv/";
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    license = licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       rmcgibbo
       jhol
     ];
diff --git a/pkgs/by-name/nv/nvibrant/package.nix b/pkgs/by-name/nv/nvibrant/package.nix
index afabbff94736..9da33462f7cb 100644
--- a/pkgs/by-name/nv/nvibrant/package.nix
+++ b/pkgs/by-name/nv/nvibrant/package.nix
@@ -27,11 +27,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   mesonBuildType = "release";
 
-  meta = with lib; {
+  meta = {
     description = "Configure NVIDIA's Digital Vibrance on Wayland";
     homepage = "https://github.com/Tremeschin/nvibrant";
-    license = licenses.gpl3Only;
-    maintainers = [ maintainers.mikaeladev ];
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.mikaeladev ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "nvibrant";
   };
diff --git a/pkgs/by-name/ug/ugdb/package.nix b/pkgs/by-name/ug/ugdb/package.nix
index dfaf43225f4f..bc31bdef1b25 100644
--- a/pkgs/by-name/ug/ugdb/package.nix
+++ b/pkgs/by-name/ug/ugdb/package.nix
@@ -28,13 +28,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Upstream has a failing test :<
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Alternative TUI for gdb";
     homepage = "https://github.com/ftilde/ugdb";
     changelog = "https://github.com/ftilde/ugdb/blob/master/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = [ maintainers.justdeeevin ];
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.justdeeevin ];
     mainProgram = "ugdb";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/development/coq-modules/CakeMLExtraction/default.nix b/pkgs/development/coq-modules/CakeMLExtraction/default.nix
index 320af5310043..5f5bd3b223f1 100644
--- a/pkgs/development/coq-modules/CakeMLExtraction/default.nix
+++ b/pkgs/development/coq-modules/CakeMLExtraction/default.nix
@@ -50,9 +50,9 @@
   ];
   propagatedBuildInputs = [ coq.ocamlPackages.findlib ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://peregrine-project.github.io/";
     description = "CakeML backend for Peregrine";
-    maintainers = with maintainers; [ _4ever2 ];
+    maintainers = with lib.maintainers; [ _4ever2 ];
   };
 })
diff --git a/pkgs/development/coq-modules/verified-extraction/default.nix b/pkgs/development/coq-modules/verified-extraction/default.nix
index fbe3610c9815..116128063e86 100644
--- a/pkgs/development/coq-modules/verified-extraction/default.nix
+++ b/pkgs/development/coq-modules/verified-extraction/default.nix
@@ -55,10 +55,10 @@ mkCoqDerivation {
     patchShebangs plugin/plugin/clean_extraction.sh
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://metarocq.github.io/";
     description = "Verified Extraction from Rocq to OCaml. Including a bootstrapped extraction plugin";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       _4ever2
     ];
   };
diff --git a/pkgs/development/python-modules/django-valkey/default.nix b/pkgs/development/python-modules/django-valkey/default.nix
index f5740bb9954c..18accdc2d0c2 100644
--- a/pkgs/development/python-modules/django-valkey/default.nix
+++ b/pkgs/development/python-modules/django-valkey/default.nix
@@ -82,11 +82,11 @@ buildPythonPackage rec {
 
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Valkey backend for django";
     homepage = "https://github.com/django-commons/django-valkey";
     changelog = "https://github.com/django-commons/django-valkey/releases/tag/${version}";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/django/6.nix b/pkgs/development/python-modules/django/6.nix
index e4c49a9fb19f..369373ecc05a 100644
--- a/pkgs/development/python-modules/django/6.nix
+++ b/pkgs/development/python-modules/django/6.nix
@@ -133,11 +133,11 @@ buildPythonPackage (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     changelog = "https://docs.djangoproject.com/en/${lib.versions.majorMinor finalAttrs.version}/releases/${finalAttrs.version}/";
     description = "High-level Python Web framework that encourages rapid development and clean, pragmatic design";
     homepage = "https://www.djangoproject.com";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ hexa ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hexa ];
   };
 })
diff --git a/pkgs/development/python-modules/vegafusion/default.nix b/pkgs/development/python-modules/vegafusion/default.nix
index c53d97e00fdc..4344559ddc90 100644
--- a/pkgs/development/python-modules/vegafusion/default.nix
+++ b/pkgs/development/python-modules/vegafusion/default.nix
@@ -92,10 +92,10 @@ buildPythonPackage rec {
     "test_jupyter_widget"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Core tools for using VegaFusion from Python";
     homepage = "https://github.com/hex-inc/vegafusion";
     license = lib.licenses.bsd3;
-    maintainers = with maintainers; [ wariuccio ];
+    maintainers = with lib.maintainers; [ wariuccio ];
   };
 }
diff --git a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
index 4994b5586f8e..011a8bb99885 100644
--- a/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/scheduler/package.nix
@@ -21,11 +21,11 @@ buildHomeAssistantComponent rec {
   # has no tests
   doCheck = false;
 
-  meta = with lib; {
+  meta = {
     description = "Custom component for HA that enables the creation of scheduler entities";
     homepage = "https://github.com/nielsfaber/scheduler-component";
     changelog = "https://github.com/nielsfaber/scheduler-component/releases/tag/v${version}";
-    maintainers = with maintainers; [ SuperSandro2000 ];
-    license = licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.gpl3Plus;
   };
 }
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
index ff130ee44711..e89d39563a2f 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/scheduler-card/package.nix
@@ -34,11 +34,11 @@ buildNpmPackage rec {
 
   passthru.entrypoint = "scheduler-card.js";
 
-  meta = with lib; {
+  meta = {
     description = "HA Lovelace card for control of scheduler entities";
     homepage = "https://github.com/nielsfaber/scheduler-card";
     changelog = "https://github.com/nielsfaber/scheduler-card/releases/tag/v${version}";
-    maintainers = with maintainers; [ SuperSandro2000 ];
-    license = licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+    license = lib.licenses.gpl3Plus;
   };
 }
