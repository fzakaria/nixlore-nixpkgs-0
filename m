From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.jupyterlab-widgets: add missing build component
Date: Mon, 05 Oct 2026 01:52:26 +0000
Message-ID: <570347.patch.2f1a71e8038e@nixpkgs.nixlore.dev>
In-Reply-To: <570347@nixpkgs.nixlore.dev>
References: <570347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570347/commits/2f1a71e8038eaf3fbd93fd6915fa3d915a096bc6
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jupyterlab-widgets/default.nix   | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlab-widgets/default.nix b/pkgs/development/python-modules/jupyterlab-widgets/default.nix
index c569773f5a7c..932af0ae4278 100644
--- a/pkgs/development/python-modules/jupyterlab-widgets/default.nix
+++ b/pkgs/development/python-modules/jupyterlab-widgets/default.nix
@@ -2,18 +2,19 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  hatchling,
   hatch-jupyter-builder,
+  hatchling,
+  jupyter-builder,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "jupyterlab-widgets";
   version = "3.0.17";
   pyproject = true;
 
   src = fetchPypi {
     pname = "jupyterlab_widgets";
-    inherit version;
+    inherit (finalAttrs) version;
     hash = "sha256-bmH+IcqKZgORgKXMUqQz4HJ50v7nnIvpY+ANVRk/F6g=";
   };
 
@@ -24,8 +25,9 @@ buildPythonPackage rec {
   '';
 
   build-system = [
-    hatchling
     hatch-jupyter-builder
+    hatchling
+    jupyter-builder
   ];
 
   # has no tests
@@ -36,7 +38,8 @@ buildPythonPackage rec {
   meta = {
     description = "Jupyter Widgets JupyterLab Extension";
     homepage = "https://github.com/jupyter-widgets/ipywidgets";
+    changelog = "https://github.com/jupyter-widgets/ipywidgets/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
-}
+})
