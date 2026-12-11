From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] qgis-ltr: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:38:42 +0000
Message-ID: <600706.patch.76693136a795@nixpkgs.nixlore.dev>
In-Reply-To: <600706@nixpkgs.nixlore.dev>
References: <600706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600706/commits/76693136a7953736344eee9c71d5c038eb6688bc
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/ltr.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/gis/qgis/ltr.nix b/pkgs/applications/gis/qgis/ltr.nix
index 532ad7efc7d3..bf335fb38047 100644
--- a/pkgs/applications/gis/qgis/ltr.nix
+++ b/pkgs/applications/gis/qgis/ltr.nix
@@ -25,6 +25,9 @@ symlinkJoin {
 
   paths = [ qgis-ltr-unwrapped ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     makeWrapper
     qgis-ltr-unwrapped.py.pkgs.wrapPython
@@ -35,7 +38,7 @@ symlinkJoin {
     qgis-ltr-unwrapped.pythonBuildInputs ++ (extraPythonPackages qgis-ltr-unwrapped.py.pkgs);
 
   postBuild = ''
-    buildPythonPath "$pythonInputs"
+    buildPythonPath "''${pythonInputs[*]}"
 
     for program in $out/bin/*; do
       wrapProgram $program \
