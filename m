From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.drawsvg: modernize
Date: Sun, 04 Jan 2026 22:34:24 +0000
Message-ID: <476975.patch.53b415a9873e@nixpkgs.nixlore.dev>
In-Reply-To: <476975@nixpkgs.nixlore.dev>
References: <476975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476975/commits/53b415a9873e0d2e4053e596dce37887f429c2af
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/drawsvg/default.nix        | 21 ++++++++-----------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/drawsvg/default.nix b/pkgs/development/python-modules/drawsvg/default.nix
index 2360b947dee7..2d1755dbc2f0 100644
--- a/pkgs/development/python-modules/drawsvg/default.nix
+++ b/pkgs/development/python-modules/drawsvg/default.nix
@@ -1,14 +1,13 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  pythonOlder,
-  numpy,
-  imageio,
   cairosvg,
+  fetchFromGitHub,
   imageio-ffmpeg,
+  imageio,
+  numpy,
   pwkit,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -16,8 +15,6 @@ buildPythonPackage rec {
   version = "2.4.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "cduck";
     repo = "drawsvg";
@@ -29,21 +26,21 @@ buildPythonPackage rec {
 
   optional-dependencies = {
     all = [
-      numpy
-      imageio
       cairosvg
+      imageio
       imageio-ffmpeg
+      numpy
       pwkit
     ];
     raster = [
-      numpy
-      imageio
       cairosvg
+      imageio
       imageio-ffmpeg
+      numpy
     ];
     color = [
-      pwkit
       numpy
+      pwkit
     ];
   };
 
