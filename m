From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] picard: set pyproject & fix build with it
Date: Sat, 02 May 2026 18:36:14 +0000
Message-ID: <515936.patch.4a618733e77e@nixpkgs.nixlore.dev>
In-Reply-To: <515936@nixpkgs.nixlore.dev>
References: <515936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515936/commits/4a618733e77e86c82572357f87b108cedfa63d2f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picard/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index ac20983660dd..4a99ec7dac04 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -21,7 +21,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "picard";
   # nix-update --commit picard --version-regex 'release-(.*)'
   version = "2.13.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metabrainz";
@@ -33,6 +33,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   nativeBuildInputs = [
     gettext
     qt5.wrapQtAppsHook
+    pythonPackages.setuptools
   ]
   ++ lib.optionals (pyqt5.multimediaEnabled) [
     gst_all_1.gst-libav
@@ -51,6 +52,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   propagatedBuildInputs = with pythonPackages; [
+    charset-normalizer
     chromaprint
     discid
     fasteners
