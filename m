From: "osbm" <osbm@osbm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnxsim: init at 0.4.36
Date: Mon, 22 Sep 2025 06:39:06 +0000
Message-ID: <445155.patch.72de354de190@nixpkgs.nixlore.dev>
In-Reply-To: <445155@nixpkgs.nixlore.dev>
References: <445155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445155/commits/72de354de19098f3d44dca3010b73c69ac44567b
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onnxsim/default.nix        | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnxsim/default.nix

diff --git a/pkgs/development/python-modules/onnxsim/default.nix b/pkgs/development/python-modules/onnxsim/default.nix
new file mode 100644
index 000000000000..b75d054b4ecf
--- /dev/null
+++ b/pkgs/development/python-modules/onnxsim/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  cmake,
+  versionCheckHook,
+  setuptools,
+
+  # dependencies
+  onnxruntime,
+  onnx,
+  rich,
+}:
+
+buildPythonPackage rec {
+  pname = "onnxsim";
+  version = "0.4.36";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "onnxsim";
+    inherit version;
+    hash = "sha256-bg7p1tSoMEK973MZ++WDUtn9pfJTOGvismfHwn8GOO4=";
+  };
+
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    onnx
+    onnxruntime
+    rich
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "setup_requires.append('pytest-runner')" ""
+    
+    substituteInPlace third_party/onnx-optimizer/third_party/onnx/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.1)" "cmake_minimum_required(VERSION 3.5)"
+    
+    substituteInPlace third_party/pybind11/CMakeLists.txt \
+      --replace-fail "cmake_minimum_required(VERSION 3.4)" "cmake_minimum_required(VERSION 3.5)"
+  '';
+
+  pythonImportsCheck = [ "onnxsim" ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  versionCheckProgramArg = "-v";
+
+  meta = {
+    description = "Simplify your ONNX model";
+    homepage = "https://github.com/daquexian/onnx-simplifier";
+    license = lib.licenses.asl20;
+    mainProgram = "onnxsim";
+    maintainers = with lib.maintainers; [
+      osbm
+      acairncross
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 05ae537ebe0e..ee1b041d3005 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10906,6 +10906,8 @@ self: super: with self; {
 
   onnxruntime-tools = callPackage ../development/python-modules/onnxruntime-tools { };
 
+  onnxsim = callPackage ../development/python-modules/onnxsim { };
+
   onnxslim = callPackage ../development/python-modules/onnxslim { };
 
   onvif-zeep = callPackage ../development/python-modules/onvif-zeep { };
