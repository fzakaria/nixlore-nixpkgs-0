From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] python3Packages.comfyui-workflow-templates-core: init at 0.3.284
Date: Sat, 02 May 2026 04:53:02 +0000
Message-ID: <515744.patch.0dd5be15bc2d@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/0dd5be15bc2d9a80ae0a10a50bbf8a40d1ab1813
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix

diff --git a/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix b/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix
new file mode 100644
index 000000000000..5c39bc189ac8
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-workflow-templates-core/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  comfyui,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comfyui-workflow-templates-core";
+  version = "0.3.284";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comfyui_workflow_templates_core";
+    inherit (finalAttrs) version;
+    hash = "sha256-KNw2OqMz3AhK+kVpTjABIqGz9jDwqimN3xjs0w2jCfI=";
+  };
+
+  build-system = [ setuptools ];
+
+  # Upstream ships a `tests/` suite that resolves sibling packages by
+  # walking up to the source monorepo (`packages/{core,meta,media_*}/src`).
+  # That layout is not part of the published sdist, so the suite cannot
+  # run from a PyPI source checkout.
+  doCheck = false;
+
+  pythonImportsCheck = [ "comfyui_workflow_templates_core" ];
+
+  meta = {
+    description = "Core loader for ComfyUI workflow templates";
+    homepage = "https://github.com/Comfy-Org/workflow_templates";
+    license = lib.licenses.mit;
+    inherit (comfyui.meta) maintainers;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0b7305573a29..750e7e29e8b1 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3467,6 +3467,10 @@ self: super: with self; {
 
   comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
 
+  comfyui-workflow-templates-core =
+    callPackage ../development/python-modules/comfyui-workflow-templates-core
+      { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
   comicon = callPackage ../development/python-modules/comicon { };
