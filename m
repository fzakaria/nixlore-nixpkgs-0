From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.graph-tool: 2.98 -> 3.6
Date: Mon, 03 Aug 2026 12:29:56 +0000
Message-ID: <548805.patch.22d6ce82c329@nixpkgs.nixlore.dev>
In-Reply-To: <548805@nixpkgs.nixlore.dev>
References: <548805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548805/commits/22d6ce82c3291bbd4cd03a347c5055c196ef9a42
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.skewed.de/count0/graph-tool/-/compare/refs/tags/release-2.98..refs/tags/release-3.6
---
 .../python-modules/graph-tool/default.nix        | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index 2f49c1e56803..e58456161e71 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -21,7 +21,6 @@
   pygobject3,
   python,
   scipy,
-  sparsehash,
   zstandard,
 
   writableTmpDirAsHomeHook,
@@ -37,7 +36,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "graph-tool";
-  version = "2.98";
+  version = "3.6";
   pyproject = false;
 
   strictDeps = true;
@@ -46,7 +45,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-7vGUi5N/XwQ3Se7nX+DG1+jwNlUdlF6dVeN4cLBsxSc=";
+    hash = "sha256-KFKitvz3zFEQAi8hkvIBC0c5QTRmOJRamdV0cyMbejU=";
   };
 
   postPatch =
@@ -71,6 +70,16 @@ buildPythonPackage (finalAttrs: {
       cgal = lib.getDev cgal;
       python-module-path = "$(out)/${python.sitePackages}";
     }
+    ++ [
+      # CXXFLAGS defaults to "-g -O2", if unset.
+      # "-g" produces debugging information, which significantly increases
+      # resource requirements during compilation, but is not necessary as we
+      # subsequently strip the binaries.
+      # "-ftemplate-backtrace-limit=1" reduces the number of template
+      # instantiation notes per warning in order to reduce the log file size.
+      # "-O3" is also used by upstream.
+      "CXXFLAGS=-ftemplate-backtrace-limit=1 -O3"
+    ]
     ++
       lib.optionals stdenv.cc.isGNU
         # enable GCC's link-time optimizer in order to reduce compilation time and memory usage during compilation
@@ -89,7 +98,6 @@ buildPythonPackage (finalAttrs: {
     cgal
     expat
     mpfr
-    sparsehash
   ]
   ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
 
