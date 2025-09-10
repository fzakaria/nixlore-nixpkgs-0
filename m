From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/39] python3Packages.comfy-aimdo: init at 0.2.4
Date: Wed, 10 Sep 2025 17:58:30 +0000
Message-ID: <441841.patch.2abc6e95f429@nixpkgs.nixlore.dev>
In-Reply-To: <441841@nixpkgs.nixlore.dev>
References: <441841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441841/commits/2abc6e95f429a6384b36bcf869006e986d314013
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comfy-aimdo/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/comfy-aimdo/default.nix

diff --git a/pkgs/development/python-modules/comfy-aimdo/default.nix b/pkgs/development/python-modules/comfy-aimdo/default.nix
new file mode 100644
index 000000000000..ced88cc5c9d3
--- /dev/null
+++ b/pkgs/development/python-modules/comfy-aimdo/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  setuptools,
+  setuptools-scm,
+
+  unittestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "comfy-aimdo";
+  version = "0.2.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Comfy-Org";
+    repo = "comfy-aimdo";
+    tag = "v${version}";
+    hash = "sha256-Swn6uzWCVjGoPuyHSTANNKDy9IrTAFSHbDxi/abP+5c=";
+  };
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  # TODO: build libs for cuda aimdo
+
+  pythonImportsCheck = [ "comfy_aimdo" ];
+
+  meta = {
+    description = "AI Model Demand Offloading Allocator";
+    homepage = "https://github.com/Comfy-Org/comfy-aimdo/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      jk
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fc8885b78cad..33b9668cdef7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3120,6 +3120,8 @@ self: super: with self; {
 
   cometx = callPackage ../development/python-modules/cometx { };
 
+  comfy-aimdo = callPackage ../development/python-modules/comfy-aimdo { };
+
   comfyui-embedded-docs = callPackage ../development/python-modules/comfyui-embedded-docs { };
 
   comfyui-frontend-package = callPackage ../development/python-modules/comfyui-frontend-package { };
