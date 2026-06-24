From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "maintainers: drop Scriptkiddi"
Date: Wed, 24 Jun 2026 05:41:19 +0000
Message-ID: <534823.patch.55e63e16a856@nixpkgs.nixlore.dev>
In-Reply-To: <534823@nixpkgs.nixlore.dev>
References: <534823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534823/commits/55e63e16a85614321429add4e45cd1428367e6d9
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit f9f2df411aa530cad7c32f4048664766201d3c64.
---
 maintainers/maintainer-list.nix                            | 7 +++++++
 pkgs/by-name/fe/febio-studio/package.nix                   | 2 +-
 pkgs/by-name/fe/febio/package.nix                          | 2 +-
 pkgs/by-name/gi/gif-for-cli/package.nix                    | 5 ++++-
 pkgs/by-name/gi/github-changelog-generator/package.nix     | 1 +
 pkgs/by-name/li/litecli/package.nix                        | 5 ++++-
 pkgs/by-name/pr/precice-config-visualizer/package.nix      | 2 +-
 pkgs/by-name/pr/precice/package.nix                        | 2 +-
 pkgs/development/python-modules/googlemaps/default.nix     | 2 +-
 pkgs/development/python-modules/hass-nabucasa/default.nix  | 1 +
 pkgs/development/python-modules/m3u8/default.nix           | 2 +-
 pkgs/development/python-modules/nutils/default.nix         | 2 +-
 .../python-modules/openrouteservice/default.nix            | 2 +-
 pkgs/development/python-modules/pyprecice/default.nix      | 2 +-
 pkgs/development/python-modules/snitun/default.nix         | 2 +-
 pkgs/development/python-modules/stringly/default.nix       | 2 +-
 pkgs/development/python-modules/treelog/default.nix        | 2 +-
 pkgs/development/python-modules/x256/default.nix           | 2 +-
 pkgs/tools/misc/gams/default.nix                           | 2 +-
 19 files changed, 31 insertions(+), 16 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 26d7e7fa77b5..45fec8fb434f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -24892,6 +24892,13 @@
     githubId = 149248;
     name = "Christian Rackerseder";
   };
+  Scriptkiddi = {
+    email = "nixos@scriptkiddi.de";
+    matrix = "@fritz.otlinghaus:helsinki-systems.de";
+    github = "Scriptkiddi";
+    githubId = 3598650;
+    name = "Fritz Otlinghaus";
+  };
   Scrumplex = {
     name = "Sefa Eyeoglu";
     email = "contact@scrumplex.net";
diff --git a/pkgs/by-name/fe/febio-studio/package.nix b/pkgs/by-name/fe/febio-studio/package.nix
index 4b96436c4fbb..09613f96e9b3 100644
--- a/pkgs/by-name/fe/febio-studio/package.nix
+++ b/pkgs/by-name/fe/febio-studio/package.nix
@@ -80,6 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mit ];
     homepage = "https://febio.org/";
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
   };
 })
diff --git a/pkgs/by-name/fe/febio/package.nix b/pkgs/by-name/fe/febio/package.nix
index c7c2604d7ed1..28427d15792b 100644
--- a/pkgs/by-name/fe/febio/package.nix
+++ b/pkgs/by-name/fe/febio/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = with lib.licenses; [ mit ];
     homepage = "https://febio.org/";
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
   };
 })
diff --git a/pkgs/by-name/gi/gif-for-cli/package.nix b/pkgs/by-name/gi/gif-for-cli/package.nix
index 8c8e5ac307f1..ed278a90506d 100644
--- a/pkgs/by-name/gi/gif-for-cli/package.nix
+++ b/pkgs/by-name/gi/gif-for-cli/package.nix
@@ -57,7 +57,10 @@ python3Packages.buildPythonApplication {
     longDescription = "Takes in a GIF, short video, or a query to the Tenor GIF API and converts it to animated ASCII art.";
     homepage = "https://github.com/google/gif-for-cli";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ ambossmann ];
+    maintainers = with lib.maintainers; [
+      ambossmann
+      Scriptkiddi
+    ];
     mainProgram = "gif-for-cli";
   };
 }
diff --git a/pkgs/by-name/gi/github-changelog-generator/package.nix b/pkgs/by-name/gi/github-changelog-generator/package.nix
index b1d59ddf4c2d..6df22424bca2 100644
--- a/pkgs/by-name/gi/github-changelog-generator/package.nix
+++ b/pkgs/by-name/gi/github-changelog-generator/package.nix
@@ -16,6 +16,7 @@ bundlerApp {
     homepage = "https://github.com/github-changelog-generator/github-changelog-generator";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      Scriptkiddi
       nicknovitski
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/li/litecli/package.nix b/pkgs/by-name/li/litecli/package.nix
index 844ced7b232e..1cfbd9d5e9d3 100644
--- a/pkgs/by-name/li/litecli/package.nix
+++ b/pkgs/by-name/li/litecli/package.nix
@@ -53,7 +53,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://litecli.com";
     changelog = "https://github.com/dbcli/litecli/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ iamanaws ];
+    maintainers = with lib.maintainers; [
+      iamanaws
+      Scriptkiddi
+    ];
     mainProgram = "litecli";
   };
 })
diff --git a/pkgs/by-name/pr/precice-config-visualizer/package.nix b/pkgs/by-name/pr/precice-config-visualizer/package.nix
index f9965d1261bc..8a4d02bbc1fa 100644
--- a/pkgs/by-name/pr/precice-config-visualizer/package.nix
+++ b/pkgs/by-name/pr/precice-config-visualizer/package.nix
@@ -29,7 +29,7 @@ python3Packages.buildPythonApplication {
     homepage = "https://github.com/precice/config-visualizer";
     description = "Small python tool for visualizing the preCICE xml configuration";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
     mainProgram = "precice-config-visualizer";
   };
 }
diff --git a/pkgs/by-name/pr/precice/package.nix b/pkgs/by-name/pr/precice/package.nix
index 24ad02ae18e8..b1b215d4afe8 100644
--- a/pkgs/by-name/pr/precice/package.nix
+++ b/pkgs/by-name/pr/precice/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PreCICE stands for Precise Code Interaction Coupling Environment";
     homepage = "https://precice.org/";
     license = with lib.licenses; [ lgpl3Only ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
     mainProgram = "precice-tools";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/development/python-modules/googlemaps/default.nix b/pkgs/development/python-modules/googlemaps/default.nix
index 5a2f2ad9e866..504a45d1fefe 100644
--- a/pkgs/development/python-modules/googlemaps/default.nix
+++ b/pkgs/development/python-modules/googlemaps/default.nix
@@ -46,6 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/googlemaps/google-maps-services-python";
     changelog = "https://github.com/googlemaps/google-maps-services-python/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
   };
 }
diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 07485d536e1d..82d3b959c4a3 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -88,6 +88,7 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       fab
+      Scriptkiddi
     ];
   };
 })
diff --git a/pkgs/development/python-modules/m3u8/default.nix b/pkgs/development/python-modules/m3u8/default.nix
index bc5cc6f7fecf..a70d819080c5 100644
--- a/pkgs/development/python-modules/m3u8/default.nix
+++ b/pkgs/development/python-modules/m3u8/default.nix
@@ -44,6 +44,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/globocom/m3u8";
     changelog = "https://github.com/globocom/m3u8/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
   };
 }
diff --git a/pkgs/development/python-modules/nutils/default.nix b/pkgs/development/python-modules/nutils/default.nix
index 0cc278f75824..67478567e2d4 100644
--- a/pkgs/development/python-modules/nutils/default.nix
+++ b/pkgs/development/python-modules/nutils/default.nix
@@ -69,6 +69,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/evalf/nutils/releases/tag/${src.tag}";
     homepage = "https://www.nutils.org/";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
   };
 }
diff --git a/pkgs/development/python-modules/openrouteservice/default.nix b/pkgs/development/python-modules/openrouteservice/default.nix
index 8c41636cfbb1..fd4ebb3b805b 100644
--- a/pkgs/development/python-modules/openrouteservice/default.nix
+++ b/pkgs/development/python-modules/openrouteservice/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/GIScience/openrouteservice-py";
     description = "Python API to consume openrouteservice(s) painlessly";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
   };
 }
diff --git a/pkgs/development/python-modules/pyprecice/default.nix b/pkgs/development/python-modules/pyprecice/default.nix
index 9a6ce873d33d..135af007cd07 100644
--- a/pkgs/development/python-modules/pyprecice/default.nix
+++ b/pkgs/development/python-modules/pyprecice/default.nix
@@ -55,6 +55,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/precice/python-bindings";
     changelog = "https://github.com/precice/python-bindings/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.lgpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
   };
 }
diff --git a/pkgs/development/python-modules/snitun/default.nix b/pkgs/development/python-modules/snitun/default.nix
index fc764f2c55ec..1540fcaec9de 100644
--- a/pkgs/development/python-modules/snitun/default.nix
+++ b/pkgs/development/python-modules/snitun/default.nix
@@ -62,7 +62,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/NabuCasa/snitun/releases/tag/${src.tag}";
     homepage = "https://github.com/nabucasa/snitun";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/stringly/default.nix b/pkgs/development/python-modules/stringly/default.nix
index a642f441a3ee..37245f948f91 100644
--- a/pkgs/development/python-modules/stringly/default.nix
+++ b/pkgs/development/python-modules/stringly/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
     description = "Stringly: Human Readable Object Serialization";
     homepage = "https://github.com/evalf/stringly";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.Scriptkiddi ];
   };
 }
diff --git a/pkgs/development/python-modules/treelog/default.nix b/pkgs/development/python-modules/treelog/default.nix
index f4d6ffbd9901..c3140c16f81c 100644
--- a/pkgs/development/python-modules/treelog/default.nix
+++ b/pkgs/development/python-modules/treelog/default.nix
@@ -26,6 +26,6 @@ buildPythonPackage (finalAttrs: {
     description = "Logging framework that organizes messages in a tree structure";
     homepage = "https://github.com/evalf/treelog";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.Scriptkiddi ];
   };
 })
diff --git a/pkgs/development/python-modules/x256/default.nix b/pkgs/development/python-modules/x256/default.nix
index 96e26ec68afa..d055ee8a96f7 100644
--- a/pkgs/development/python-modules/x256/default.nix
+++ b/pkgs/development/python-modules/x256/default.nix
@@ -27,6 +27,6 @@ buildPythonPackage (finalAttrs: {
     description = "Find the nearest xterm 256 color index for an RGB";
     homepage = "https://github.com/magarcia/python-x256";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ Scriptkiddi ];
   };
 })
diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
index 7c5b78e89d64..9c4c9f976d2f 100644
--- a/pkgs/tools/misc/gams/default.nix
+++ b/pkgs/tools/misc/gams/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.gams.com/";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.Scriptkiddi ];
     platforms = lib.platforms.linux;
   };
 }
