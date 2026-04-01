From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-c-dlpack-ext: init at 0.1.9
Date: Wed, 01 Apr 2026 07:51:31 +0000
Message-ID: <505633.patch.0bf562b00cd8@nixpkgs.nixlore.dev>
In-Reply-To: <505633@nixpkgs.nixlore.dev>
References: <505633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505633/commits/0bf562b00cd8b1f635ee11c8901d1694de0cc8d2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../torch-c-dlpack-ext/default.nix            | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-c-dlpack-ext/default.nix

diff --git a/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix b/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix
new file mode 100644
index 000000000000..07d254591587
--- /dev/null
+++ b/pkgs/development/python-modules/torch-c-dlpack-ext/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  apache-tvm-ffi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  torch,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "torch-c-dlpack-ext";
+  inherit (apache-tvm-ffi) version src;
+  pyproject = true;
+
+  sourceRoot = "${finalAttrs.src.name}/addons/torch_c_dlpack_ext";
+
+  build-system = [
+    apache-tvm-ffi
+    setuptools
+  ];
+
+  dependencies = [
+    torch
+  ];
+
+  pythonImportsCheck = [ "torch_c_dlpack_ext" ];
+
+  # No tests
+  doCheck = false;
+
+  meta = {
+    description = "Ahead-Of-Time (AOT) compiled module to support faster DLPack conversion in DLPack";
+    homepage = "https://github.com/apache/tvm-ffi/tree/main/addons/torch_c_dlpack_ext";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 62f1694ede0a..fe1edee8e699 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19451,6 +19451,8 @@ self: super: with self; {
 
   torch-bin = callPackage ../development/python-modules/torch/bin { triton = self.triton-bin; };
 
+  torch-c-dlpack-ext = callPackage ../development/python-modules/torch-c-dlpack-ext { };
+
   torch-geometric = callPackage ../development/python-modules/torch-geometric { };
 
   # Required to test triton
