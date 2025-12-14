From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.graph-tool: fix dependency categories
Date: Sun, 14 Dec 2025 11:37:27 +0000
Message-ID: <470704.patch.e3af634f0c4f@nixpkgs.nixlore.dev>
In-Reply-To: <470704@nixpkgs.nixlore.dev>
References: <470704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470704/commits/e3af634f0c4f2b7c28593e1893ab4374e15d1d41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a5a31d13fa7ef8738a7ccb62ef6ed5037c27c252)
---
 .../python-modules/graph-tool/default.nix     | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 948522337165..d3342642ebdc 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -9,7 +9,6 @@
   cairomm,
   cgal,
   expat,
-  gmp,
   gobject-introspection,
   gtk3,
   llvmPackages,
@@ -22,6 +21,7 @@
   python,
   scipy,
   sparsehash,
+  zstandard,
   gitUpdater,
 }:
 
@@ -74,26 +74,30 @@ buildPythonPackage rec {
 
   enableParallelBuilding = true;
 
-  build-system = [ pkg-config ];
+  nativeBuildInputs = [ pkg-config ];
 
   # https://graph-tool.skewed.de/installation.html#manual-compilation
-  dependencies = [
+  buildInputs = [
     boost'
     cairomm
     cgal
     expat
-    gmp
-    gobject-introspection
+    mpfr
+    sparsehash
+  ]
+  ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+
+  dependencies = [
     gtk3
     matplotlib
-    mpfr
     numpy
     pycairo
     pygobject3
     scipy
-    sparsehash
-  ]
-  ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+    zstandard
+  ];
+
+  propagatedNativeBuildInputs = [ gobject-introspection ];
 
   pythonImportsCheck = [ "graph_tool" ];
 
