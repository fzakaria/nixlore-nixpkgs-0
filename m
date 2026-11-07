From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pikepdf: reduce dependencies
Date: Sat, 07 Nov 2026 02:52:42 +0000
Message-ID: <584252.patch.69fadda1792a@nixpkgs.nixlore.dev>
In-Reply-To: <584252@nixpkgs.nixlore.dev>
References: <584252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584252/commits/69fadda1792a065a18f488ecbbc257e435563ea6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pikepdf/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index 5386df35f539..8140831a56bd 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   stdenv,
-  attrs,
   buildPythonPackage,
   clang-tools,
   cmake,
@@ -10,20 +9,15 @@
   hypothesis,
   jbig2dec,
   jsonschema,
-  deprecated,
   lxml,
   withMupdf ? false,
   mupdf-headless,
   nanobind,
   ninja,
-  numpy,
   packaging,
   pillow,
-  psutil,
   pytest-xdist,
   pytestCheckHook,
-  python-dateutil,
-  python-xmp-toolkit,
   qpdf,
   referencing,
   replaceVars,
@@ -80,19 +74,13 @@ buildPythonPackage (finalAttrs: {
   dontUseCmakeConfigure = true;
 
   nativeCheckInputs = [
-    attrs
     hypothesis
-    numpy
     pytest-xdist
-    psutil
     pytestCheckHook
-    python-dateutil
-    python-xmp-toolkit
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   dependencies = [
-    deprecated
     lxml
     packaging
     pillow
