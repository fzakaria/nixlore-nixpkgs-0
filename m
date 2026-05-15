From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pikepdf: 10.5.1 -> 10.6.0
Date: Fri, 15 May 2026 18:16:00 +0000
Message-ID: <520579.patch.bd16818ef0c7@nixpkgs.nixlore.dev>
In-Reply-To: <520579@nixpkgs.nixlore.dev>
References: <520579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520579/commits/bd16818ef0c73f12f3743d65c995da9129e89566
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pikepdf/pikepdf/compare/v10.5.1...v10.6.0

Changelog: https://github.com/pikepdf/pikepdf/blob/v10.6.0/docs/releasenotes/version10.md
---
 .../python-modules/pikepdf/default.nix        | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index cb7214e768fb..43e519ca3a96 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -2,6 +2,7 @@
   lib,
   attrs,
   buildPythonPackage,
+  cmake,
   fetchFromGitHub,
   hypothesis,
   jbig2dec,
@@ -9,23 +10,24 @@
   lxml,
   withMupdf ? false,
   mupdf-headless,
+  nanobind,
+  ninja,
   numpy,
   packaging,
   pillow,
   psutil,
-  pybind11,
   pytest-xdist,
   pytestCheckHook,
   python-dateutil,
   python-xmp-toolkit,
   qpdf,
-  setuptools,
   replaceVars,
+  scikit-build-core,
 }:
 
 buildPythonPackage rec {
   pname = "pikepdf";
-  version = "10.5.1";
+  version = "10.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -38,7 +40,7 @@ buildPythonPackage rec {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-x17cRef8rB5UQQws48G/IqeSp4B3CaLzIoUIQ8fJeUg=";
+    hash = "sha256-COEAY9/H9KZ1Tyj89CFMBl9ydTro82qk1XYWbaI9AFY=";
   };
 
   patches = [
@@ -54,18 +56,17 @@ buildPythonPackage rec {
     })
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "shims_enabled = not cflags_defined" "shims_enabled = False"
-  '';
-
   buildInputs = [ qpdf ];
 
   build-system = [
-    pybind11
-    setuptools
+    cmake
+    nanobind
+    ninja
+    scikit-build-core
   ];
 
+  dontUseCmakeConfigure = true;
+
   nativeCheckInputs = [
     attrs
     hypothesis
