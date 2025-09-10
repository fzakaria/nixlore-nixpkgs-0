From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/39] python3Packages.comfyui-embedded-docs: init at 0.2.6
Date: Wed, 10 Sep 2025 17:58:10 +0000
Message-ID: <441841.patch.ea20c76e4c12@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/ea20c76e4c128de37de43775997e16cc880a7725
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../comfyui-embedded-docs/default.nix         | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfyui-embedded-docs/default.nix

diff --git a/pkgs/development/python-modules/comfyui-embedded-docs/default.nix b/pkgs/development/python-modules/comfyui-embedded-docs/default.nix
new file mode 100644
index 000000000000..b6b7696afad4
--- /dev/null
+++ b/pkgs/development/python-modules/comfyui-embedded-docs/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  setuptools,
+
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "comfyui-embedded-docs";
+  version = "0.2.6";
+  pyproject = true;
+
+  # no tags on github
+  src = fetchPypi {
+    pname = "comfyui_embedded_docs";
+    inherit version;
+    hash = "sha256-ild/PuIWvo3NbAjpZYxvJX/7np6B9A8NNt6bSZJJdWo=";
+  };
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "comfyui_embedded_docs" ];
+
+  meta = {
+    description = "Embedded documentation for ComfyUI nodes";
+    homepage = "https://github.com/Comfy-Org/embedded-docs/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8f79ff937edf..70fe5ea6a915 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3120,8 +3120,12 @@ self: super: with self; {
 
   cometx = callPackage ../development/python-modules/cometx { };
 
+  comfyui-embedded-docs = callPackage ../development/python-modules/comfyui-embedded-docs { };
+
   comicapi = callPackage ../development/python-modules/comicapi { };
 
+  comfyui-workflow-templates = callPackage ../development/python-modules/comfyui-workflow-templates { };
+
   comicon = callPackage ../development/python-modules/comicon { };
 
   comm = callPackage ../development/python-modules/comm { };
