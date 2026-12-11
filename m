From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] qgis: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:38:41 +0000
Message-ID: <600706.patch.b6329d511806@nixpkgs.nixlore.dev>
In-Reply-To: <600706@nixpkgs.nixlore.dev>
References: <600706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600706/commits/b6329d511806d17a1818e76ed9bd90a9591c4d89
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/qgis/default.nix b/pkgs/applications/gis/qgis/default.nix
index e81a51956d53..9974481c480e 100644
--- a/pkgs/applications/gis/qgis/default.nix
+++ b/pkgs/applications/gis/qgis/default.nix
@@ -26,6 +26,9 @@ symlinkJoin {
 
   paths = [ qgis-unwrapped ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     qgis-unwrapped.py.pkgs.wrapPython
@@ -35,7 +38,7 @@ symlinkJoin {
   pythonInputs = qgis-unwrapped.pythonBuildInputs ++ (extraPythonPackages qgis-unwrapped.py.pkgs);
 
   postBuild = ''
-    buildPythonPath "$pythonInputs"
+    buildPythonPath "''${pythonInputs[*]}"
 
     for program in $out/bin/*; do
       wrapProgram $program \
