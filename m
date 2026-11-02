From: "Samuel Grayson" <sam@samgrayson.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.panel: 1.9.4 -> 1.10.0
Date: Mon, 02 Nov 2026 18:17:40 +0000
Message-ID: <582341.patch.f87451f4a321@nixpkgs.nixlore.dev>
In-Reply-To: <582341@nixpkgs.nixlore.dev>
References: <582341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582341/commits/f87451f4a32174d3880257ae4bf5809cea12ef33
X-GitHub-Login: charmoniumQ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Opencode DeepSeek V4.1
---
 .../python-modules/panel/default.nix          | 26 ++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index 622c9d99df47..bff33aa5b82e 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -9,10 +9,14 @@
   markdown-it-py,
   mdit-py-plugins,
   narwhals,
+  nh3,
+  packaging,
   pandas,
+  panel-material-ui,
   param,
   pyviz-comms,
   pyct,
+  pythonOlder,
   requests,
   setuptools,
   tqdm,
@@ -21,7 +25,9 @@
 
 buildPythonPackage rec {
   pname = "panel";
-  version = "1.9.4";
+  version = "1.10.0";
+
+  disabled = pythonOlder "3.12";
 
   format = "wheel";
 
@@ -31,13 +37,22 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit pname version;
     format = "wheel";
-    hash = "sha256-yJxMHnKCl9rwYo6lBw+w2orXd4HioxQtMCR5U3wd5qQ=";
+    hash = "sha256-Fcnyu1hWep42oiOWyzh3bfd+sMxSzZqZzrt4QksDY8A=";
     dist = "py3";
     python = "py3";
   };
 
   pythonRelaxDeps = [ "bokeh" ];
 
+  # There is a cycle between panel and panel-material-ui.
+  # panel-material-ui is only needed for the ``panel.ui`` namespace.
+  # We break the cycle by making panel-material-ui an optional dependency of panel.
+  pythonRemoveDeps = [ "panel-material-ui" ];
+
+  optional-dependencies = {
+    material-ui = [ panel-material-ui ];
+  };
+
   propagatedBuildInputs = [
     bleach
     bokeh
@@ -46,6 +61,8 @@ buildPythonPackage rec {
     markdown-it-py
     mdit-py-plugins
     narwhals
+    nh3
+    packaging
     pandas
     param
     pyct
@@ -67,6 +84,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/holoviz/panel";
     changelog = "https://github.com/holoviz/panel/releases/tag/v${version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ locnide ];
+    maintainers = with lib.maintainers; [
+      locnide
+      charmoniumQ
+    ];
   };
 }
