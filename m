From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pyface: add optional-dependencies
Date: Wed, 07 Jan 2026 11:08:25 +0000
Message-ID: <477702.patch.9ab47fd22086@nixpkgs.nixlore.dev>
In-Reply-To: <477702@nixpkgs.nixlore.dev>
References: <477702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477702/commits/9ab47fd22086b6024c28b6f213ecddd6bbd6b954
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyface/default.nix         | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/pkgs/development/python-modules/pyface/default.nix b/pkgs/development/python-modules/pyface/default.nix
index cbf153701731..0ac23c85c6d7 100644
--- a/pkgs/development/python-modules/pyface/default.nix
+++ b/pkgs/development/python-modules/pyface/default.nix
@@ -2,8 +2,17 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+  numpy,
+  pillow,
+  pygments,
+  pyqt5,
+  pyqt6,
+  pyside2,
+  pyside6,
   setuptools,
   traits,
+  traitsui,
+  wxpython,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -24,6 +33,32 @@ buildPythonPackage (finalAttrs: {
     traits
   ];
 
+  optional-dependencies = {
+    pillow = [ pillow ];
+    pyqt5 = [
+      pygments
+      pyqt5
+    ];
+    pyqt6 = [
+      pygments
+      pyqt6
+    ];
+    pyside2 = [
+      pygments
+      pyside2
+    ];
+    pyside6 = [
+      pygments
+      pyside6
+    ];
+    numpy = [ numpy ];
+    traitsui = [ traitsui ];
+    wx = [
+      wxpython
+      numpy
+    ];
+  };
+
   doCheck = false; # Needs X server
 
   pythonImportsCheck = [ "pyface" ];
