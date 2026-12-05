From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.sphinx-gallery: 0.21.0 -> 0.22.1
Date: Sat, 05 Dec 2026 10:00:53 +0000
Message-ID: <597870.patch.b05740aa7b75@nixpkgs.nixlore.dev>
In-Reply-To: <597870@nixpkgs.nixlore.dev>
References: <597870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597870/commits/b05740aa7b7566596a59f546f79125e0d0994307
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/sphinx-gallery/default.nix     | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-gallery/default.nix b/pkgs/development/python-modules/sphinx-gallery/default.nix
index ba6cdb4501b1..c393c33c2583 100644
--- a/pkgs/development/python-modules/sphinx-gallery/default.nix
+++ b/pkgs/development/python-modules/sphinx-gallery/default.nix
@@ -27,27 +27,30 @@
   pydata-sphinx-theme,
   pytest,
   pytest-cov,
+  pytest-xdist,
   seaborn,
   sphinx-design,
+  sphinxcontrib-video,
   statsmodels,
   types-docutils,
   types-pillow,
   memory-profiler,
 
   # tests
+  ffmpeg,
   pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinx-gallery";
-  version = "0.21.0";
+  version = "0.22.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sphinx-gallery";
     repo = "sphinx-gallery";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eWU2xNnguyXi2AZ/PpBp0Pv3IsgL9wQMyPuQpNbn9cY=";
+    hash = "sha256-uZMKmbmfjf33mUEO/oC1Q61h/EiPQMm5x+6DxeFoX80=";
   };
 
   build-system = [
@@ -62,7 +65,7 @@ buildPythonPackage (finalAttrs: {
 
   optional-dependencies = {
     animations = [
-      #sphinxcontrib-video
+      sphinxcontrib-video
     ];
     dev = [
       absl-py
@@ -80,9 +83,9 @@ buildPythonPackage (finalAttrs: {
       pydata-sphinx-theme
       pytest
       pytest-cov
+      pytest-xdist
       seaborn
       sphinx-design
-      #sphinxcontrib-video
       statsmodels
       types-docutils
       types-pillow
@@ -106,9 +109,11 @@ buildPythonPackage (finalAttrs: {
   };
 
   nativeCheckInputs = [
+    ffmpeg
     pytestCheckHook
   ]
-  ++ finalAttrs.passthru.optional-dependencies.dev;
+  ++ finalAttrs.passthru.optional-dependencies.dev
+  ++ finalAttrs.passthru.optional-dependencies.animations;
 
   # TODO:
   disabledTests = [
