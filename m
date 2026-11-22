From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python314Packages.mlarray: init at 1.0.0
Date: Sun, 22 Nov 2026 22:55:41 +0000
Message-ID: <591895.patch.082b52db7350@nixpkgs.nixlore.dev>
In-Reply-To: <591895@nixpkgs.nixlore.dev>
References: <591895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591895/commits/082b52db7350ca7d944aaeb8f2e7e480b222b0f1
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mlarray/default.nix        | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/mlarray/default.nix

diff --git a/pkgs/development/python-modules/mlarray/default.nix b/pkgs/development/python-modules/mlarray/default.nix
new file mode 100644
index 000000000000..d45f33a1f307
--- /dev/null
+++ b/pkgs/development/python-modules/mlarray/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  blosc2,
+  msgpack,
+  numpy,
+  xxhash,
+  medvol,
+  jsonschema,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mlarray";
+  version = "1.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "MIC-DKFZ";
+    repo = "mlarray";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+FEYWBQGs73cFX7SaXdPa7Q1wKNZXauBGkSWpdmLUzc=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    blosc2
+    msgpack
+    numpy
+    xxhash
+  ];
+
+  optional-dependencies = {
+    all = [
+      medvol
+    ];
+  };
+
+  pythonImportsCheck = [
+    "mlarray"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    jsonschema
+  ];
+
+  meta = {
+    description = "Array format specialized for Machine Learning with Blosc2 backend and standardized metadata";
+    homepage = "https://github.com/MIC-DKFZ/mlarray";
+    changelog = "https://github.com/MIC-DKFZ/mlarray/tags/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..3637e4fb7e3d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11244,6 +11244,8 @@ self: super: with self; {
 
   ml-dtypes = callPackage ../development/python-modules/ml-dtypes { };
 
+  mlarray = callPackage ../development/python-modules/mlarray { };
+
   mlcroissant = callPackage ../development/python-modules/mlcroissant { };
 
   mlflow = callPackage ../development/python-modules/mlflow { };
