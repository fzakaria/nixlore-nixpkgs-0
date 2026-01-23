From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.inkex: Fix schematron tests
Date: Fri, 23 Jan 2026 17:16:02 +0000
Message-ID: <483120.patch.21c4a8b1db68@nixpkgs.nixlore.dev>
In-Reply-To: <483120@nixpkgs.nixlore.dev>
References: <483120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483120/commits/21c4a8b1db68021bca41c2b9ff488e5fa30c5b98
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxml2 2.15 disables schematron support by default, using upstream patch that switches to lxml-specific implementation.
---
 pkgs/development/python-modules/inkex/default.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/inkex/default.nix b/pkgs/development/python-modules/inkex/default.nix
index 2a77286bd94d..0ea95ed65750 100644
--- a/pkgs/development/python-modules/inkex/default.nix
+++ b/pkgs/development/python-modules/inkex/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   buildPythonPackage,
+  fetchpatch,
   inkscape,
   poetry-core,
   cssselect,
@@ -25,6 +26,17 @@ buildPythonPackage {
 
   inherit (inkscape) src;
 
+  patches = [
+    # Fix tests with newer libxml2
+    # https://gitlab.com/inkscape/extensions/-/merge_requests/712
+    (fetchpatch {
+      url = "https://gitlab.com/inkscape/extensions/-/commit/b04ab718b400778a264f2085bbc779faebc08368.patch";
+      hash = "sha256-BXRcfoeX7X8+x6CuKKBhrnzUHIwgnPay22Z8+rPZS54=";
+      stripLen = 1;
+      extraPrefix = "share/extensions/";
+    })
+  ];
+
   build-system = [ poetry-core ];
 
   pythonRelaxDeps = [
@@ -72,9 +84,6 @@ buildPythonPackage {
     "tests/test_inkex_gui_window.py"
     # Failed to find pixmap 'image-missing' in /build/source/tests/data/
     "tests/test_inkex_gui_pixmaps.py"
-    # Fails with libxml2 >= 2.15 with "lxml.etree was compiled without Schematron support"
-    "inkex/tester/test_inx_file.py"
-    "tests/test_inkex_inx.py"
   ];
 
   postPatch = ''
