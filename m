From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] python3Packages.comfyui-workflow-templates-media-assets-01: init at 0.1.12
Date: Sat, 02 May 2026 04:53:05 +0000
Message-ID: <515744.patch.c0935b54e9eb@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/c0935b54e9eb671b1fd21736cf2e1ac70f9a1f9f
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 32 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates-media-assets-01/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-01/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-01/default.nix
new file mode 100644
index 000000000000..4702bea8ef5c
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-assets-01/default.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  comfyui,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comfyui-workflow-templates-media-assets-01";
+  version = "0.1.12";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comfyui_workflow_templates_media_assets_01";
+    inherit (finalAttrs) version;
+    hash = "sha256-tacQwHCXNgBbG3POe7bAER3asMZxVj2YVSzuRH1W92A=";
+  };
+
+  build-system = [ setuptools ];
+
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfyui_workflow_templates_media_assets_01" ];
+
+  meta = {
+    description = "Media assets bundle 01 for ComfyUI workflow templates";
+    homepage = "https://github.com/Comfy-Org/workflow_templates";
+    license = lib.licenses.mit;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 86d2d1722ec1..d59d4f487c3e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3479,6 +3479,10 @@ self: super: with self; {
     callPackage ../development/python-modules/comfyui-workflow-templates-media-api
       { };
 
+  comfyui-workflow-templates-media-assets-01 =
+    callPackage ../development/python-modules/comfyui-workflow-templates-media-assets-01
+      { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
