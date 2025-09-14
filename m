From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] various: fix invalid meta attrs stemming from 'lib' scope creep
Date: Sun, 14 Sep 2025 03:19:17 +0000
Message-ID: <442800.patch.a781e6b6f3fc@nixpkgs.nixlore.dev>
In-Reply-To: <442800@nixpkgs.nixlore.dev>
References: <442800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442800/commits/a781e6b6f3fcb3d98141744d493c5552248d2abb
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maphosts/package.nix               | 14 +++++++-------
 pkgs/by-name/me/mercurial/package.nix              | 10 +++++-----
 pkgs/by-name/pg/pgf2/package.nix                   | 10 +++++-----
 pkgs/by-name/pg/pgf3/package.nix                   | 10 +++++-----
 pkgs/desktops/xfce/applications/xfmpc/default.nix  | 10 +++++-----
 pkgs/development/libraries/quarto/default.nix      | 12 ++++++------
 pkgs/development/python-modules/flask/default.nix  | 11 +++++------
 .../python-modules/motmetrics/default.nix          | 11 +++++++----
 .../python-modules/scikit-learn/default.nix        | 12 ++++++------
 .../sphinx-version-warning/default.nix             | 11 ++++-------
 pkgs/development/python-modules/textx/tests.nix    |  5 ++---
 .../custom-sidebar/package.nix                     |  6 +++---
 12 files changed, 60 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/ma/maphosts/package.nix b/pkgs/by-name/ma/maphosts/package.nix
index 4b9e75c311ee..b62176f5f9e5 100644
--- a/pkgs/by-name/ma/maphosts/package.nix
+++ b/pkgs/by-name/ma/maphosts/package.nix
@@ -13,7 +13,7 @@ let
     gemdir = ./.;
   };
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "maphosts";
   version = env.gems.maphosts.version;
 
@@ -26,16 +26,16 @@ stdenv.mkDerivation {
 
   passthru.updateScript = bundlerUpdateScript "maphosts";
 
-  meta = with lib; {
+  meta = {
     description = "Small command line application for keeping your project hostnames in sync with /etc/hosts";
     homepage = "https://github.com/mpscholten/maphosts";
-    changelog = "https://github.com/mpscholten/maphosts/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/mpscholten/maphosts/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       mpscholten
       nicknovitski
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
     mainProgram = "maphosts";
   };
-}
+})
diff --git a/pkgs/by-name/me/mercurial/package.nix b/pkgs/by-name/me/mercurial/package.nix
index 1b2fae4ac84a..7339be6b5e8b 100644
--- a/pkgs/by-name/me/mercurial/package.nix
+++ b/pkgs/by-name/me/mercurial/package.nix
@@ -113,18 +113,18 @@ let
       mercurial-tests = makeTests { flags = "--with-hg=$MERCURIAL_BASE/bin/hg"; };
     };
 
-    meta = with lib; {
+    meta = {
       description = "Fast, lightweight SCM system for very large distributed projects";
       homepage = "https://www.mercurial-scm.org";
       downloadPage = "https://www.mercurial-scm.org/release/";
-      changelog = "https://wiki.mercurial-scm.org/Release${versions.majorMinor version}";
-      license = licenses.gpl2Plus;
-      maintainers = with maintainers; [
+      changelog = "https://wiki.mercurial-scm.org/Release${lib.versions.majorMinor version}";
+      license = lib.licenses.gpl2Plus;
+      maintainers = with lib.maintainers; [
         lukegb
         euxane
         techknowlogick
       ];
-      platforms = platforms.unix;
+      platforms = lib.platforms.unix;
       mainProgram = "hg";
     };
   };
diff --git a/pkgs/by-name/pg/pgf2/package.nix b/pkgs/by-name/pg/pgf2/package.nix
index c966046a7f09..53723754cddc 100644
--- a/pkgs/by-name/pg/pgf2/package.nix
+++ b/pkgs/by-name/pg/pgf2/package.nix
@@ -27,12 +27,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pgf-tikz/pgf";
     description = "Portable Graphic Format for TeX";
-    branch = lib.versions.major version;
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.unix;
+    branch = lib.versions.major finalAttrs.version;
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/pg/pgf3/package.nix b/pkgs/by-name/pg/pgf3/package.nix
index 2ee9301d60b0..7f9a96a1ab60 100644
--- a/pkgs/by-name/pg/pgf3/package.nix
+++ b/pkgs/by-name/pg/pgf3/package.nix
@@ -27,12 +27,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/pgf-tikz/pgf";
     description = "Portable Graphic Format for TeX - version ${finalAttrs.version}";
-    branch = lib.versions.major version;
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ ];
-    platforms = platforms.unix;
+    branch = lib.versions.major finalAttrs.version;
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/desktops/xfce/applications/xfmpc/default.nix b/pkgs/desktops/xfce/applications/xfmpc/default.nix
index 697ae6453a50..aba98e9c99b1 100644
--- a/pkgs/desktops/xfce/applications/xfmpc/default.nix
+++ b/pkgs/desktops/xfce/applications/xfmpc/default.nix
@@ -55,13 +55,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = gitUpdater { rev-prefix = "xfmpc-"; };
 
-  meta = with lib; {
+  meta = {
     description = "MPD client written in GTK";
     homepage = "https://docs.xfce.org/apps/xfmpc/start";
-    changelog = "https://gitlab.xfce.org/apps/xfmpc/-/blob/xfmpc-${version}/NEWS";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ doronbehar ];
-    teams = [ teams.xfce ];
+    changelog = "https://gitlab.xfce.org/apps/xfmpc/-/blob/xfmpc-${finalAttrs.version}/NEWS";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+    teams = [ lib.teams.xfce ];
     mainProgram = "xfmpc";
   };
 })
diff --git a/pkgs/development/libraries/quarto/default.nix b/pkgs/development/libraries/quarto/default.nix
index cc79e821bd78..e9474573fa6f 100644
--- a/pkgs/development/libraries/quarto/default.nix
+++ b/pkgs/development/libraries/quarto/default.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (final: {
         '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "Open-source scientific and technical publishing system built on Pandoc";
     mainProgram = "quarto";
     longDescription = ''
@@ -104,14 +104,14 @@ stdenv.mkDerivation (final: {
       Quarto documents are authored using markdown, an easy to write plain text format.
     '';
     homepage = "https://quarto.org/";
-    changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${version}";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/quarto-dev/quarto-cli/releases/tag/v${final.version}";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [
       minijackson
       mrtarantoga
     ];
-    platforms = platforms.all;
-    sourceProvenance = with sourceTypes; [
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [
       binaryNativeCode
       binaryBytecode
     ];
diff --git a/pkgs/development/python-modules/flask/default.nix b/pkgs/development/python-modules/flask/default.nix
index 75e72fd18d4f..4e0fcab1f48b 100644
--- a/pkgs/development/python-modules/flask/default.nix
+++ b/pkgs/development/python-modules/flask/default.nix
@@ -20,7 +20,6 @@
   python-dotenv,
 
   # tests
-  greenlet,
   pytestCheckHook,
 
   # reverse dependencies
@@ -67,9 +66,9 @@ buildPythonPackage rec {
       ;
   };
 
-  meta = with lib; {
-    changelog = "https://flask.palletsprojects.com/en/${versions.majorMinor version}.x/changes/#version-${
-      replaceStrings [ "." ] [ "-" ] version
+  meta = {
+    changelog = "https://flask.palletsprojects.com/en/${lib.versions.majorMinor version}.x/changes/#version-${
+      lib.replaceStrings [ "." ] [ "-" ] version
     }";
     homepage = "https://flask.palletsprojects.com/";
     description = "Python micro framework for building web applications";
@@ -81,7 +80,7 @@ buildPythonPackage rec {
       around Werkzeug and Jinja and has become one of the most popular
       Python web application frameworks.
     '';
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ nickcao ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nickcao ];
   };
 }
diff --git a/pkgs/development/python-modules/motmetrics/default.nix b/pkgs/development/python-modules/motmetrics/default.nix
index b29ed9b00602..cfec99005e8f 100644
--- a/pkgs/development/python-modules/motmetrics/default.nix
+++ b/pkgs/development/python-modules/motmetrics/default.nix
@@ -17,9 +17,12 @@
   pytest-benchmark,
 }:
 
+let
+  version = "1.4.0";
+in
 buildPythonPackage {
   pname = "motmetrics";
-  version = "1.4.0-unstable-2025-01-14";
+  version = "${version}-unstable-2025-01-14";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -48,11 +51,11 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "motmetrics" ];
 
-  meta = with lib; {
+  meta = {
     description = "Benchmark multiple object trackers (MOT) in Python";
     homepage = "https://github.com/cheind/py-motmetrics";
-    changelog = "https://github.com/cheind/py-motmetrics/releases/tag/${version}";
-    license = licenses.mit;
+    changelog = "https://github.com/cheind/py-motmetrics/releases/tag/v${version}";
+    license = lib.licenses.mit;
     maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 9ebbffd136c2..1aae2aafb6f9 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -123,17 +123,17 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sklearn" ];
 
-  meta = with lib; {
+  meta = {
     description = "Set of python modules for machine learning and data mining";
     changelog =
       let
-        major = versions.major version;
-        minor = versions.minor version;
-        dashVer = replaceStrings [ "." ] [ "-" ] version;
+        major = lib.versions.major version;
+        minor = lib.versions.minor version;
+        dashVer = lib.replaceStrings [ "." ] [ "-" ] version;
       in
       "https://scikit-learn.org/stable/whats_new/v${major}.${minor}.html#version-${dashVer}";
     homepage = "https://scikit-learn.org";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ davhau ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ davhau ];
   };
 }
diff --git a/pkgs/development/python-modules/sphinx-version-warning/default.nix b/pkgs/development/python-modules/sphinx-version-warning/default.nix
index f7f2863a3310..faa4c72d6287 100644
--- a/pkgs/development/python-modules/sphinx-version-warning/default.nix
+++ b/pkgs/development/python-modules/sphinx-version-warning/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
-  pythonOlder,
   setuptools,
   sphinx,
   sphinx-autoapi,
@@ -22,8 +21,6 @@ buildPythonPackage {
   version = "unstable-2019-08-10";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   outputs = [
     "out"
     "doc"
@@ -63,11 +60,11 @@ buildPythonPackage {
 
   pythonImportsCheck = [ "versionwarning" ];
 
-  meta = with lib; {
+  meta = {
     description = "Sphinx extension to show a warning banner at the top of your documentation";
     homepage = "https://github.com/humitos/sphinx-version-warning";
-    changelog = "https://github.com/humitos/sphinx-version-warning/blob/${version}/CHANGELOG.rst";
-    license = licenses.mit;
-    maintainers = with maintainers; [ kaction ];
+    changelog = "https://github.com/humitos/sphinx-version-warning/blob/master/CHANGELOG.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kaction ];
   };
 }
diff --git a/pkgs/development/python-modules/textx/tests.nix b/pkgs/development/python-modules/textx/tests.nix
index 00223ee6ac8f..fd45831d116a 100644
--- a/pkgs/development/python-modules/textx/tests.nix
+++ b/pkgs/development/python-modules/textx/tests.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   buildPythonPackage,
   attrs,
   click,
@@ -50,9 +49,9 @@ buildPythonPackage {
     "test_examples" # assertion error: 0 == 12
   ];
 
-  meta = with lib; {
+  meta = {
     inherit (textx.meta) license maintainers;
     description = "passthru.tests for textx";
-    homepage = textx.homepage + "tree/${version}/" + "tests/";
+    homepage = textx.homepage + "tree/${textx.version}/" + "tests/";
   };
 }
diff --git a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
index 91730f0e0e13..e4c888ab6c60 100644
--- a/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
+++ b/pkgs/servers/home-assistant/custom-lovelace-modules/custom-sidebar/package.nix
@@ -47,12 +47,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru.entrypoint = "custom-sidebar-yaml.js";
 
-  meta = with lib; {
+  meta = {
     description = "Custom plugin that allows you to personalise the Home Assistant's sidebar per user or device basis";
     homepage = "https://elchininet.github.io/custom-sidebar";
     downloadPage = "https://github.com/elchininet/custom-sidebar";
-    changelog = "https://github.com/elchininet/custom-sidebar/releases/tag/v${version}";
+    changelog = "https://github.com/elchininet/custom-sidebar/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with maintainers; [ kranzes ];
+    maintainers = with lib.maintainers; [ kranzes ];
   };
 })
