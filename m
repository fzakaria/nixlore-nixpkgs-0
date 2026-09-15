From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] comfyui-workflow-templates-media-assets-02: init at 0.1.3
Date: Tue, 15 Sep 2026 15:54:12 +0000
Message-ID: <563618.patch.dd03043fef51@nixpkgs.nixlore.dev>
In-Reply-To: <563618@nixpkgs.nixlore.dev>
References: <563618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563618/commits/dd03043fef513f60d6e4cf82222e4c85904e9655
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically copied from the *-01 pkg. Needed for newer comfyui.
---
 .../default.nix                               | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates-media-assets-02/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-02/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-02/default.nix
new file mode 100644
index 000000000000..03d5dda3424b
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-02/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  comfyui,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comfyui-workflow-templates-media-assets-02";
+  version = "0.1.3";
+  pyproject = true;
+
+  # nixpkgs-update: no auto update
+  # updated via comfyui
+  src = fetchPypi {
+    pname = "comfyui_workflow_templates_media_assets_02";
+    inherit (finalAttrs) version;
+    hash = "sha256-VqEUtsbYFoySosWw7RySa09aFVkAr3+Bzcf9Bf1flCQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfyui_workflow_templates_media_assets_02" ];
+
+  meta = {
+    description = "Media assets bundle 02 for ComfyUI workflow templates";
+    homepage = "https://github.com/Comfy-Org/workflow_templates";
+    license = lib.licenses.mit;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3692876325cf..c9f7b89ee3f8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3531,6 +3531,10 @@ self: super: with self; {
     callPackage ../development/python-modules/comfyui-workflow-templates-media-assets-01
       { };
 
+  comfyui-workflow-templates-media-assets-02 =
+    callPackage ../development/python-modules/comfyui-workflow-templates-media-assets-02
+      { };
+
   comfyui-workflow-templates-media-image =
     callPackage ../development/python-modules/comfyui-workflow-templates-media-image
       { };
