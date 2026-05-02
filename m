From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] python3Packages.comfyui-workflow-templates-json: init at 0.1.18
Date: Sat, 02 May 2026 04:53:03 +0000
Message-ID: <515744.patch.b9a722ed03d1@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/b9a722ed03d1e152f39e8b1c9bcc46448bc8d301
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates-json/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-json/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-json/default.nix
new file mode 100644
index 000000000000..c64930528544
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-json/default.nix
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
+  pname = "comfyui-workflow-templates-json";
+  version = "0.1.18";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comfyui_workflow_templates_json";
+    inherit (finalAttrs) version;
+    hash = "sha256-ukfUq3sFMzjQxHzK7rXVHuEU2nKrEbHkr84R8C9DZW0=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Package only ships static workflow JSON assets; no tests.
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfyui_workflow_templates_json" ];
+
+  meta = {
+    description = "Workflow template JSON definitions for ComfyUI";
+    homepage = "https://github.com/Comfy-Org/workflow_templates";
+    license = lib.licenses.mit;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 750e7e29e8b1..b6d5fffb1b1d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3471,6 +3471,10 @@ self: super: with self; {
     callPackage ../development/python-modules/comfyui-workflow-templates-core
       { };
 
+  comfyui-workflow-templates-json =
+    callPackage ../development/python-modules/comfyui-workflow-templates-json
+      { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
