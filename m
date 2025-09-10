From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/39] python3Packages.comfyui-workflow-templates: properly provide templates
Date: Wed, 10 Sep 2025 17:58:35 +0000
Message-ID: <441841.patch.03d50bce4eee@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/03d50bce4eeef4fcce51db60d83572e4fc332355
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-workflow-templates/default.nix           | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
index 955439811165..b8b28401999d 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -21,10 +21,18 @@ let
     inherit version src;
     pyproject = true;
 
-    build-system = [ setuptools ];
+    build-system = [
+      setuptools
+    ];
 
     sourceRoot = "${src.name}/packages/${subdir}";
 
+  # TODO: just copying all templates to all subpackages for now
+  # don't really want to provide nx javascript tool and faff about
+  postInstall = ''
+    cp -r ../../templates $out/${python.sitePackages}/comfyui_workflow_templates_${subdir}/
+  '';
+
     pythonImportsCheck = [ "comfyui_workflow_templates_${subdir}" ];
 
     meta = {
@@ -67,7 +75,7 @@ buildPythonPackage rec {
 
   # TODO: identify why this isn't already included by setuptools
   postInstall = ''
-    mv ./templates $out/${python.sitePackages}/comfyui_workflow_templates/
+    cp -r ./templates $out/${python.sitePackages}/comfyui_workflow_templates/
   '';
 
   meta = {
