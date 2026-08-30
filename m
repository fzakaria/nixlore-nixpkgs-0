From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.graph-tool: 3.6 -> 3.7
Date: Sun, 30 Aug 2026 09:40:43 +0000
Message-ID: <557952.patch.1fa37338f2e5@nixpkgs.nixlore.dev>
In-Reply-To: <557952@nixpkgs.nixlore.dev>
References: <557952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557952/commits/1fa37338f2e52dca29e7862ad6a5790c018973b5
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://git.skewed.de/count0/graph-tool/-/compare/refs/tags/release-3.6..refs/tags/release-3.7
---
 .../python-modules/graph-tool/default.nix       | 17 ++++-------------
 pkgs/top-level/python-packages.nix              |  2 +-
 2 files changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index a0ab49d3c478..f53a433299a1 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -5,12 +5,11 @@
   stdenv,
 
   boost191,
-  cairomm_1_0,
+  cairomm_1_16,
   cgal,
   expat,
   fontconfig,
   gobject-introspection,
-  graphviz,
   gtk3,
   llvmPackages,
   matplotlib,
@@ -36,7 +35,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "graph-tool";
-  version = "3.6";
+  version = "3.7";
   pyproject = false;
 
   strictDeps = true;
@@ -45,7 +44,7 @@ buildPythonPackage (finalAttrs: {
 
   src = fetchurl {
     url = "https://downloads.skewed.de/graph-tool/graph-tool-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-KFKitvz3zFEQAi8hkvIBC0c5QTRmOJRamdV0cyMbejU=";
+    hash = "sha256-oEupn8h0X0QPx326ygfaTQXNjUqW5qr6vfXFfjgJhn0=";
   };
 
   postPatch =
@@ -54,14 +53,6 @@ buildPythonPackage (finalAttrs: {
       substituteInPlace configure \
         --replace-fail 'tput setaf $1' : \
         --replace-fail 'tput sgr0' :
-    ''
-    +
-    # hardcode path to graphviz library to avoid find_library, which would require setting LD_LIBRARY_PATH
-    ''
-      substituteInPlace src/graph_tool/draw/graphviz_draw.py \
-        --replace-fail \
-          'ctypes.util.find_library("gvc")' \
-          '"${lib.getLib graphviz}/lib/libgvc${stdenv.hostPlatform.extensions.sharedLibrary}"'
     '';
 
   configureFlags =
@@ -94,7 +85,7 @@ buildPythonPackage (finalAttrs: {
   # https://graph-tool.skewed.de/installation.html#manual-compilation
   buildInputs = [
     boost'
-    cairomm_1_0
+    cairomm_1_16
     cgal
     expat
     mpfr
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7903bf483d65..37987a7bcea0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7220,7 +7220,7 @@ self: super: with self; {
 
   granian = callPackage ../development/python-modules/granian { };
 
-  graph-tool = callPackage ../development/python-modules/graph-tool { inherit (pkgs) cgal graphviz; };
+  graph-tool = callPackage ../development/python-modules/graph-tool { inherit (pkgs) cgal; };
 
   graphemeu = callPackage ../development/python-modules/graphemeu { };
 
