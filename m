From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.panel: include python-material-ui w/o circular dependency
Date: Thu, 12 Nov 2026 20:52:57 +0000
Message-ID: <587368.patch.938067a64762@nixpkgs.nixlore.dev>
In-Reply-To: <587368@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368/commits/938067a64762f37f2cbdd032896449c6b8d1d823
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/panel/default.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index 095923e5778b..3e344c9f0ede 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -6,18 +6,21 @@
   # dependencies
   bokeh,
   linkify-it-py,
-  markdown,
   markdown-it-py,
+  markdown,
   mdit-py-plugins,
   narwhals,
   nh3,
   packaging,
   pandas,
+  panel-material-ui,
   param,
   pyviz-comms,
   requests,
   tqdm,
   typing-extensions,
+
+  withMaterialUi ? true,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -37,7 +40,7 @@ buildPythonPackage (finalAttrs: {
 
   pythonRelaxDeps = [ "bokeh" ];
 
-  pythonRemoveDeps = [ "panel-material-ui" ];
+  pythonRemoveDeps = lib.optionals (!withMaterialUi) [ "panel-material-ui" ];
 
   dependencies = [
     bokeh
@@ -54,7 +57,8 @@ buildPythonPackage (finalAttrs: {
     requests
     tqdm
     typing-extensions
-  ];
+  ]
+  ++ lib.optionals withMaterialUi [ panel-material-ui ];
 
   pythonImportsCheck = [ "panel" ];
 
