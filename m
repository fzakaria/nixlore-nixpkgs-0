From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/17] python3Packages.comfyui-workflow-templates: init at 0.11.19
Date: Sat, 02 May 2026 04:53:09 +0000
Message-ID: <515744.patch.85fcef180047@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/85fcef180047121f12bcde90b75d00086a17682f
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-workflow-templates/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
new file mode 100644
index 000000000000..36cb59b390e4
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  comfyui,
+  comfyui-workflow-templates-core,
+  comfyui-workflow-templates-json,
+  comfyui-workflow-templates-media-api,
+  comfyui-workflow-templates-media-assets-01,
+  comfyui-workflow-templates-media-video,
+  comfyui-workflow-templates-media-image,
+  comfyui-workflow-templates-media-other,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comfyui-workflow-templates";
+  version = "0.11.19";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comfyui_workflow_templates";
+    inherit (finalAttrs) version;
+    hash = "sha256-m+CuTEisHzMDvceaVesYLA5cDuNxpwR/ftunKkv4uj8=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    comfyui-workflow-templates-core
+    comfyui-workflow-templates-json
+    comfyui-workflow-templates-media-api
+    comfyui-workflow-templates-media-assets-01
+    comfyui-workflow-templates-media-image
+    comfyui-workflow-templates-media-other
+    comfyui-workflow-templates-media-video
+  ];
+
+  # Package only ships static workflow JSON assets; no tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfyui_workflow_templates" ];
+
+  meta = {
+    description = "Workflow templates for ComfyUI";
+    homepage = "https://github.com/Comfy-Org/workflow_templates";
+    license = lib.licenses.mit;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 683d1f5800a5..5cc312df00de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3467,6 +3467,10 @@ self: super: with self; {
 
   comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
 
+  comfyui-workflow-templates =
+    callPackage ../development/python-modules/comfyui-workflow-templates
+      { };
+
   comfyui-workflow-templates-core =
     callPackage ../development/python-modules/comfyui-workflow-templates-core
       { };
