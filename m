From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] python3Packages.comfyui-workflow-templates-media-api: init at 0.3.84
Date: Sat, 02 May 2026 04:53:04 +0000
Message-ID: <515744.patch.750518277976@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/75051827797690994ad88668cca14518555d64a0
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates-media-api/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-media-api/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-media-api/default.nix
new file mode 100644
index 000000000000..25cdbfc7a5c6
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-media-api/default.nix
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
+  pname = "comfyui-workflow-templates-media-api";
+  version = "0.3.84";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comfyui_workflow_templates_media_api";
+    inherit (finalAttrs) version;
+    hash = "sha256-a9XEluNo5eQN2H3+JfBm4k1X82AoiLo9+AATqI0GAlk=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Package only ships static workflow JSON assets; no tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfyui_workflow_templates_media_api" ];
+
+  meta = {
+    description = "API workflow templates for ComfyUI";
+    homepage = "https://github.com/Comfy-Org/workflow_templates";
+    license = lib.licenses.mit;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b6d5fffb1b1d..86d2d1722ec1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3475,6 +3475,10 @@ self: super: with self; {
     callPackage ../development/python-modules/comfyui-workflow-templates-json
       { };
 
+  comfyui-workflow-templates-media-api =
+    callPackage ../development/python-modules/comfyui-workflow-templates-media-api
+      { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
