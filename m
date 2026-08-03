From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.graph-tool: modernize
Date: Mon, 03 Aug 2026 12:29:54 +0000
Message-ID: <548805.patch.9fa923a074c8@nixpkgs.nixlore.dev>
In-Reply-To: <548805@nixpkgs.nixlore.dev>
References: <548805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548805/commits/9fa923a074c8357e1ad33fb548c6591aa52dc25c
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/graph-tool/default.nix      | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index f455258ea14b..2aa1d5737b71 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -24,6 +24,9 @@
   scipy,
   sparsehash,
   zstandard,
+
+  writableTmpDirAsHomeHook,
+
   gitUpdater,
 }:
 
@@ -43,13 +46,17 @@ let
     inherit python;
   };
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "graph-tool";
   version = "2.98";
   pyproject = false;
 
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://downloads.skewed.de/graph-tool/graph-tool-${version}.tar.bz2";
+    url = "https://downloads.skewed.de/graph-tool/graph-tool-${finalAttrs.version}.tar.bz2";
     hash = "sha256-7vGUi5N/XwQ3Se7nX+DG1+jwNlUdlF6dVeN4cLBsxSc=";
   };
 
@@ -109,10 +116,11 @@ buildPythonPackage rec {
 
   propagatedNativeBuildInputs = [ gobject-introspection ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   preInstallCheck =
     # avoid warnings about Matplotlib and Fontconfig configuration issues
     ''
-      export HOME=$(mktemp -d)
       export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
     '';
 
@@ -126,8 +134,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python module for manipulation and statistical analysis of graphs";
     homepage = "https://graph-tool.skewed.de";
-    changelog = "https://git.skewed.de/count0/graph-tool/commits/release-${version}";
+    changelog = "https://git.skewed.de/count0/graph-tool/commits/release-${finalAttrs.version}";
     license = lib.licenses.lgpl3Plus;
     maintainers = [ lib.maintainers.mjoerg ];
   };
-}
+})
