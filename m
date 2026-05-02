From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] spandrel: init at 0.22.4
Date: Sat, 02 May 2026 04:52:56 +0000
Message-ID: <515744.patch.5626dc28aa59@nixpkgs.nixlore.dev>
In-Reply-To: <515744@nixpkgs.nixlore.dev>
References: <515744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515744/commits/5626dc28aa59e26117366ec7e7476141de6b4646
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/spandrel/default.nix       | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/development/python-modules/spandrel/default.nix

diff --git a/pkgs/development/python-modules/spandrel/default.nix b/pkgs/development/python-modules/spandrel/default.nix
new file mode 100644
index 000000000000..84745a46e9b4
--- /dev/null
+++ b/pkgs/development/python-modules/spandrel/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  einops,
+  numpy,
+  safetensors,
+  torch,
+  torchvision,
+  typing-extensions,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "spandrel";
+  version = "0.4.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-/vpOqWbGpbdyHc8k8+IGKlqWo5XIvty1cPtVlx/cvMs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    einops
+    numpy
+    safetensors
+    torch
+    torchvision
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "spandrel" ];
+
+  meta = {
+    description = "PyTorch architecture support for super-resolution, restoration, and inpainting models";
+    homepage = "https://github.com/chaiNNer-org/spandrel";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ caniko ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89cded2a4bcb..d3aa4d4a27d0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19028,6 +19028,8 @@ self: super: with self; {
 
   spake2 = callPackage ../development/python-modules/spake2 { };
 
+  spandrel = callPackage ../development/python-modules/spandrel { };
+
   spark-parser = callPackage ../development/python-modules/spark-parser { };
 
   sparklines = callPackage ../development/python-modules/sparklines { };
