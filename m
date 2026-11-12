From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.panel: 1.9.4 -> 1.10.0
Date: Thu, 12 Nov 2026 20:52:55 +0000
Message-ID: <587368.patch.9e750e5a1fbe@nixpkgs.nixlore.dev>
In-Reply-To: <587368@nixpkgs.nixlore.dev>
References: <587368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587368/commits/9e750e5a1fbe4a9f0db2f8cc2e9115284445d699
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: fetchFromGithub -> fetchFromPyPi due to ~75 bundled resources not
in nixpkgs
---
 .../python-modules/panel/default.nix          | 30 +++++++++++--------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/panel/default.nix b/pkgs/development/python-modules/panel/default.nix
index e465ead04272..095923e5778b 100644
--- a/pkgs/development/python-modules/panel/default.nix
+++ b/pkgs/development/python-modules/panel/default.nix
@@ -2,56 +2,56 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  bleach,
+
+  # dependencies
   bokeh,
   linkify-it-py,
   markdown,
   markdown-it-py,
   mdit-py-plugins,
   narwhals,
+  nh3,
+  packaging,
   pandas,
   param,
   pyviz-comms,
-  pyct,
   requests,
-  setuptools,
   tqdm,
   typing-extensions,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "panel";
-  version = "1.9.4";
-
+  version = "1.10.0";
   format = "wheel";
 
-  # We fetch a wheel because while we can fetch the node
-  # artifacts using npm, the bundling invoked in setup.py
-  # tries to fetch even more artifacts
+  # We fetch a wheel because it contains ~75 pre-built javascript dependencies
+  # pinned to specific versions (and included in their filenames).
   src = fetchPypi {
     inherit (finalAttrs) pname version;
     format = "wheel";
-    hash = "sha256-yJxMHnKCl9rwYo6lBw+w2orXd4HioxQtMCR5U3wd5qQ=";
+    hash = "sha256-Fcnyu1hWep42oiOWyzh3bfd+sMxSzZqZzrt4QksDY8A=";
     dist = "py3";
     python = "py3";
   };
 
   pythonRelaxDeps = [ "bokeh" ];
 
-  propagatedBuildInputs = [
-    bleach
+  pythonRemoveDeps = [ "panel-material-ui" ];
+
+  dependencies = [
     bokeh
     linkify-it-py
     markdown
     markdown-it-py
     mdit-py-plugins
     narwhals
+    nh3
+    packaging
     pandas
     param
-    pyct
     pyviz-comms
     requests
-    setuptools
     tqdm
     typing-extensions
   ];
@@ -67,6 +67,10 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/holoviz/panel";
     changelog = "https://github.com/holoviz/panel/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode # built python files
+      fromSource # bundled javascript dependencies
+    ];
     maintainers = with lib.maintainers; [
       locnide
       sarahec
