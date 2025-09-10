From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/39] python3Packages.comfyui-workflow-templates: include subackages
Date: Wed, 10 Sep 2025 17:58:27 +0000
Message-ID: <441841.patch.b7c910484a93@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/b7c910484a93b344fb6438484e373c2443848408
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-workflow-templates/default.nix    | 41 ++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
index 66cbb73989c2..a537163c5819 100644
--- a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -6,6 +6,45 @@
 
   setuptools,
 }:
+let
+  version = "0.9.4";
+  src = fetchFromGitHub {
+    owner = "Comfy-Org";
+    repo = "workflow_templates";
+    rev = "v${version}";
+    hash = "sha256-d78HMrQtKzUHGsYfaaJbIrIe/FhV3VBxFR4g8cQC5vE=";
+  };
+
+  # TODO: cleanup, de-dupe
+  mkWorkflow = suffix: subdir: buildPythonPackage rec {
+    pname = "comfyui-workflow-templates-${suffix}";
+    inherit version src;
+    pyproject = true;
+
+    build-system = [ setuptools ];
+
+    sourceRoot = "${src.name}/packages/${subdir}";
+
+    pythonImportsCheck = [ "comfyui_workflow_templates_${subdir}" ];
+
+    meta = {
+      # description = "Official front-end implementation of ComfyUI";
+      # homepage = "https://github.com/Comfy-Org/ComfyUI_frontend/";
+      license = lib.licenses.gpl3Only;
+      maintainers = with lib.maintainers; [
+        jk
+      ];
+    };
+  };
+
+  subPackages = {
+    "core" = mkWorkflow "core" "core";
+    "media_api" = mkWorkflow "media_api" "media_api";
+    "media_image" = mkWorkflow "media_image" "media_image";
+    "media_video" = mkWorkflow "media_video" "media_video";
+    "media_other" = mkWorkflow "media_other" "media_other";
+  };
+in
 buildPythonPackage rec {
   pname = "comfyui-workflow-templates";
   version = "0.9.4";
@@ -18,7 +57,7 @@ buildPythonPackage rec {
     hash = "sha256-d78HMrQtKzUHGsYfaaJbIrIe/FhV3VBxFR4g8cQC5vE=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ setuptools ] ++ lib.attrValues subPackages;
 
   pythonImportsCheck = [ "comfyui_workflow_templates" ];
 
