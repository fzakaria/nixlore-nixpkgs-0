From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] python3Packages.sparta-solver: init at 0.3.9
Date: Tue, 17 Nov 2026 11:13:48 +0000
Message-ID: <589464.patch.91552e0a8a18@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464/commits/91552e0a8a189d356d232eb49439e5b46c70d205
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/sparta-solver/default.nix  | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/sparta-solver/default.nix

diff --git a/pkgs/development/python-modules/sparta-solver/default.nix b/pkgs/development/python-modules/sparta-solver/default.nix
new file mode 100644
index 000000000000..6b2ca51c96eb
--- /dev/null
+++ b/pkgs/development/python-modules/sparta-solver/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  writableTmpDirAsHomeHook,
+  numpy,
+  scipy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "sparta-solver";
+  version = "0.3.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FennisRobert";
+    repo = "SPARTA";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jONxtT8aiuujfAG6yT2iAj+YGhvSGBAuoIvbWK3OFFQ=";
+  };
+
+  cargoRoot = "python";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-Us3ufIqQ78j9IddL3A3tcXytF4NEUG7WCw/RSSH9KCg=";
+  };
+
+  nativeBuildInputs = [
+    writableTmpDirAsHomeHook
+  ];
+
+  build-system = [
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "sparta"
+  ];
+
+  meta = {
+    description = "Sparse direct solver for finite-element problems";
+    homepage = "https://github.com/FennisRobert/SPARTA";
+    license = lib.licenses.agpl3Plus;
+    # dependency of emerge
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b9527ef113b7..aeec3666a548 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19897,6 +19897,8 @@ self: super: with self; {
 
   sparsediffpy = callPackage ../development/python-modules/sparsediffpy { };
 
+  sparta-solver = callPackage ../development/python-modules/sparta-solver { };
+
   spatial-image = callPackage ../development/python-modules/spatial-image { };
 
   spatialmath-python = callPackage ../development/python-modules/spatialmath-python { };
