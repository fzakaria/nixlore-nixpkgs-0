From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.graph-tool: perform more import checks
Date: Sun, 14 Dec 2025 11:37:28 +0000
Message-ID: <470704.patch.de17d7e807a1@nixpkgs.nixlore.dev>
In-Reply-To: <470704@nixpkgs.nixlore.dev>
References: <470704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470704/commits/de17d7e807a10b514f1abbbbfef4b930924a9556
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3692a637e7e80a8df86e92b09df0c0b4795871ed)
---
 pkgs/development/python-modules/graph-tool/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/graph-tool/default.nix b/pkgs/development/python-modules/graph-tool/default.nix
index d3342642ebdc..cf4b067f31d8 100644
--- a/pkgs/development/python-modules/graph-tool/default.nix
+++ b/pkgs/development/python-modules/graph-tool/default.nix
@@ -9,6 +9,7 @@
   cairomm,
   cgal,
   expat,
+  fontconfig,
   gobject-introspection,
   gtk3,
   llvmPackages,
@@ -99,7 +100,14 @@ buildPythonPackage rec {
 
   propagatedNativeBuildInputs = [ gobject-introspection ];
 
-  pythonImportsCheck = [ "graph_tool" ];
+  preInstallCheck =
+    # avoid warnings about Matplotlib and Fontconfig configuration issues
+    ''
+      export HOME=$(mktemp -d)
+      export FONTCONFIG_FILE=${fontconfig.out}/etc/fonts/fonts.conf
+    '';
+
+  pythonImportsCheck = [ "graph_tool.all" ];
 
   passthru.updateScript = gitUpdater {
     url = "https://git.skewed.de/count0/graph-tool";
