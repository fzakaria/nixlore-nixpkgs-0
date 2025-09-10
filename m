From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/39] python3Packages.comfyui-workflow-templates: init at 0.1.75
Date: Wed, 10 Sep 2025 17:58:12 +0000
Message-ID: <441841.patch.b3fe87af421f@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/b3fe87af421f152db51dd4f827b91872cecace4b
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-workflow-templates/default.nix    | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
new file mode 100644
index 000000000000..5e2907a5d493
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  python,
+
+  setuptools,
+}:
+buildPythonPackage rec {
+  pname = "comfyui-workflow-templates";
+  version = "0.1.75";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Comfy-Org";
+    repo = "workflow_templates";
+    rev = "v${version}";
+    hash = "sha256-bRoNTH89DvxBWMOYaWdFfftFBlUXnMm8fkFTyOxxIvc=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "comfyui_workflow_templates" ];
+
+  # TODO: identify why this isn't already included by setuptools
+  postInstall = ''
+    mv ./templates $out/${python.sitePackages}/comfyui_workflow_templates/
+  '';
+
+  meta = {
+    description = "Official front-end implementation of ComfyUI";
+    homepage = "https://github.com/Comfy-Org/ComfyUI_frontend/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0646d9f1581a..fc8885b78cad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3124,6 +3124,8 @@ self: super: with self; {
 
   comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
 
+  comfyui-workflow-templates = callPackage ../development/python-modules/comfyui-workflow-templates { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
