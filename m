From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] picard: set strictDeps
Date: Sat, 02 May 2026 18:36:15 +0000
Message-ID: <515936.patch.17ccbbfa87cd@nixpkgs.nixlore.dev>
In-Reply-To: <515936@nixpkgs.nixlore.dev>
References: <515936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515936/commits/17ccbbfa87cd43a739f01b88adb63f184b5b0764
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 4a99ec7dac04..1448d4fe04ea 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -22,6 +22,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   # nix-update --commit picard --version-regex 'release-(.*)'
   version = "2.13.3";
   pyproject = true;
+  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "metabrainz";
@@ -34,13 +35,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     gettext
     qt5.wrapQtAppsHook
     pythonPackages.setuptools
-  ]
-  ++ lib.optionals (pyqt5.multimediaEnabled) [
-    gst_all_1.gst-libav
-    gst_all_1.gst-plugins-base
-    gst_all_1.gst-plugins-good
-    gst_all_1.gst-vaapi
-    gst_all_1.gstreamer
   ];
 
   buildInputs = [
@@ -49,6 +43,10 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ]
   ++ lib.optionals (pyqt5.multimediaEnabled) [
     qt5.qtmultimedia.bin
+    gst_all_1.gst-libav
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-vaapi
   ];
 
   propagatedBuildInputs = with pythonPackages; [
