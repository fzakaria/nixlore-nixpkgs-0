From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/17] python3Packages.comfyui-workflow-templates-media-video: init at 0.3.101
Date: Sat, 02 May 2026 04:53:08 +0000
Message-ID: <515744.patch.2dbac4242bef@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/2dbac4242beff4db79afd531316756a439bbf3f4
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates-media-video/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-video/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-video/default.nix
new file mode 100644
index 000000000000..856eae8b86f5
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-video/default.nix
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
+  pname = "comfyui-workflow-templates-media-video";
+  version = "0.3.101";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comfyui_workflow_templates_media_video";
+    inherit (finalAttrs) version;
+    hash = "sha256-dlLtmfubsAs52JBZGdyBUJIB4zXd4jqXNroTiRmQhHY=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Package only ships static workflow JSON assets; no tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfyui_workflow_templates_media_video" ];
+
+  meta = {
+    description = "Video workflow templates for ComfyUI";
+    homepage = "https://github.com/Comfy-Org/workflow_templates";
+    license = lib.licenses.mit;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1b7fb2330f1c..683d1f5800a5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3491,6 +3491,10 @@ self: super: with self; {
     callPackage ../development/python-modules/comfyui-workflow-templates-media-other
       { };
 
+  comfyui-workflow-templates-media-video =
+    callPackage ../development/python-modules/comfyui-workflow-templates-media-video
+      { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
