From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] python3Packages.comfyui-workflow-templates-media-image: init at 0.3.160
Date: Sat, 02 May 2026 04:53:06 +0000
Message-ID: <515744.patch.1a0e2e8e992e@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/1a0e2e8e992e7bf1cee3d4c70c757957e4d69544
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates-media-image/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-image/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-image/default.nix
new file mode 100644
index 000000000000..631a707567e6
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-image/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  comfyui,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comfyui-workflow-templates-media-image";
+  version = "0.3.160";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comfyui_workflow_templates_media_image";
+    inherit (finalAttrs) version;
+    hash = "sha256-iNz3STAsahL1uAPftGcktMiswx0RF87P9RZy2b2F6xg=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Package only ships static workflow JSON assets; no tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfyui_workflow_templates_media_image" ];
+
+  meta = {
+    description = "Image workflow templates for ComfyUI";
+    homepage = "https://github.com/Comfy-Org/workflow_templates";
+    license = lib.licenses.mit;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d59d4f487c3e..c899ca9c50e0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3483,6 +3483,10 @@ self: super: with self; {
     callPackage ../development/python-modules/comfyui-workflow-templates-media-assets-01
       { };
 
+  comfyui-workflow-templates-media-image =
+    callPackage ../development/python-modules/comfyui-workflow-templates-media-image
+      { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
