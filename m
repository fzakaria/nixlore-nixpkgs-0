From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python3Packages.emcad: init at 0.2.0-unstable-2026-10-15
Date: Tue, 17 Nov 2026 11:13:51 +0000
Message-ID: <589464.patch.9a36aa3dcdc1@nixpkgs.nixlore.dev>
In-Reply-To: <589464@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464/commits/9a36aa3dcdc1a74d33e3be14e454fe7377d0cc48
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 .../python-modules/emcad/default.nix          | 73 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/python-modules/emcad/default.nix

diff --git a/pkgs/development/python-modules/emcad/default.nix b/pkgs/development/python-modules/emcad/default.nix
new file mode 100644
index 000000000000..e0799505598a
--- /dev/null
+++ b/pkgs/development/python-modules/emcad/default.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  writableTmpDirAsHomeHook,
+  loguru,
+  matplotlib,
+  msgpack,
+  numpy,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "emcad";
+  version = "0.2.0-unstable-2026-10-15";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "FennisRobert";
+    repo = "emcad";
+    rev = "350b7a53be16dae9b5fdb6fde7c6e88354a199cc";
+    hash = "sha256-w+SLfd4Ckt77cMQFHjj6dirKvPxuod19S0pAawlDmDA=";
+  };
+
+  cargoRoot = "rust";
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      cargoRoot
+      ;
+    hash = "sha256-FclwPqDXzv1y1W8FJndijn2nDx6jxC9oOBMcvXG+v98=";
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
+    loguru
+    matplotlib
+    msgpack
+    numpy
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "emcad"
+  ];
+
+  meta = {
+    description = "2D polygon/CAD geometry kernel and ODB++ PCB format parser";
+    homepage = "https://github.com/FennisRobert/emcad";
+    license = lib.licenses.mit;
+    # dependency of emerge
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f6d97e1ca600..5011311e170b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5627,6 +5627,8 @@ self: super: with self; {
 
   embreex = callPackage ../development/python-modules/embreex { };
 
+  emcad = callPackage ../development/python-modules/emcad { };
+
   emcee = callPackage ../development/python-modules/emcee { };
 
   emerge = callPackage ../development/python-modules/emerge { };
