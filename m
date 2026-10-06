From: "Giovanni Bassi" <giggio@giggio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] nvitop: move to python3Packages
Date: Tue, 06 Oct 2026 03:41:32 +0000
Message-ID: <570735.patch.9815aa650098@nixpkgs.nixlore.dev>
In-Reply-To: <570735@nixpkgs.nixlore.dev>
References: <570735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570735/commits/9815aa650098f71b45ed1318f834865c6384006d
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lnxlink's gpu module imports nvitop as a library, which the by-name
application does not allow. Move the definition to python-modules and
make the by-name entry toPythonApplication of it, as the Python section
of the manual recommends for packages that are both. No change to the
package itself.
---
 pkgs/by-name/nv/nvitop/package.nix            | 44 +---------------
 .../python-modules/nvitop/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 56 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/development/python-modules/nvitop/default.nix

diff --git a/pkgs/by-name/nv/nvitop/package.nix b/pkgs/by-name/nv/nvitop/package.nix
index e35d65e2f82d..30e8c875cf8a 100644
--- a/pkgs/by-name/nv/nvitop/package.nix
+++ b/pkgs/by-name/nv/nvitop/package.nix
@@ -1,43 +1,3 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-  versionCheckHook,
-}:
+{ python3Packages }:
 
-python3Packages.buildPythonApplication (finalAttrs: {
-  pname = "nvitop";
-  version = "1.7.2";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "XuehaiPan";
-    repo = "nvitop";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Lwtp9VLLk+7hz9o3RBpKhdazacxsWBqkv30k7Fwxdoo=";
-  };
-
-  build-system = with python3Packages; [ setuptools ];
-
-  pythonRelaxDeps = [ "nvidia-ml-py" ];
-
-  dependencies = with python3Packages; [
-    psutil
-    nvidia-ml-py
-  ];
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-
-  pythonImportsCheck = [ "nvitop" ];
-
-  meta = {
-    description = "Interactive NVIDIA-GPU process viewer, the one-stop solution for GPU process management";
-    homepage = "https://github.com/XuehaiPan/nvitop";
-    changelog = "https://github.com/XuehaiPan/nvitop/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
-    platforms = with lib.platforms; linux;
-  };
-})
+python3Packages.toPythonApplication python3Packages.nvitop
diff --git a/pkgs/development/python-modules/nvitop/default.nix b/pkgs/development/python-modules/nvitop/default.nix
new file mode 100644
index 000000000000..eb4df6cfe725
--- /dev/null
+++ b/pkgs/development/python-modules/nvitop/default.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  versionCheckHook,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  nvidia-ml-py,
+  psutil,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "nvitop";
+  version = "1.7.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "XuehaiPan";
+    repo = "nvitop";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Lwtp9VLLk+7hz9o3RBpKhdazacxsWBqkv30k7Fwxdoo=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [ "nvidia-ml-py" ];
+
+  dependencies = [
+    psutil
+    nvidia-ml-py
+  ];
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+
+  pythonImportsCheck = [ "nvitop" ];
+
+  meta = {
+    description = "Interactive NVIDIA-GPU process viewer, the one-stop solution for GPU process management";
+    homepage = "https://github.com/XuehaiPan/nvitop";
+    changelog = "https://github.com/XuehaiPan/nvitop/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3;
+    mainProgram = "nvitop";
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = with lib.platforms; linux;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cf75a1d0119a..e1d12d7ac73f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12618,6 +12618,8 @@ self: super: with self; {
 
   nvidia-resiliency-ext = callPackage ../development/python-modules/nvidia-resiliency-ext { };
 
+  nvitop = callPackage ../development/python-modules/nvitop { };
+
   nvmath-python = callPackage ../development/python-modules/nvmath-python { };
 
   nvsmi = callPackage ../development/python-modules/nvsmi { };
