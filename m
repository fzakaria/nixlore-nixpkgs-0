From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.emsutil: init at 0.8.3
Date: Tue, 28 Jul 2026 11:23:42 +0000
Message-ID: <546633.patch.8933f835fecf@nixpkgs.nixlore.dev>
In-Reply-To: <546633@nixpkgs.nixlore.dev>
References: <546633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546633/commits/8933f835fecf35590555d185b8f46fff4ceb8277
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: nix-init
---
 .../python-modules/emsutil/default.nix        | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/development/python-modules/emsutil/default.nix

diff --git a/pkgs/development/python-modules/emsutil/default.nix b/pkgs/development/python-modules/emsutil/default.nix
new file mode 100644
index 000000000000..4d5f8328a0fe
--- /dev/null
+++ b/pkgs/development/python-modules/emsutil/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  loguru,
+  matplotlib,
+  msgpack,
+  msgpack-numpy,
+  numpy,
+  pyvista,
+  scipy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "emsutil";
+  version = "0.8.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "FennisRobert";
+    repo = "emsutil";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ca+nhaa9pMMsNy5p9Yg17bVJgFPPTnBFgz8vTFLCjVU=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    loguru
+    matplotlib
+    msgpack
+    msgpack-numpy
+    numpy
+    pyvista
+    scipy
+  ];
+
+  pythonRelaxDeps = [
+    "numpy"
+  ];
+
+  pythonImportsCheck = [
+    "emsutil"
+  ];
+
+  meta = {
+    description = "Utilities for the EMerge software suite";
+    homepage = "https://github.com/FennisRobert/emsutil";
+    license =
+      with lib.licenses;
+      AND [
+        cc0 # src/emsutil/lib.py
+        unfree # FIXME: https://github.com/FennisRobert/emsutil/issues/1
+      ];
+    maintainers = with lib.maintainers; [ eljamm ];
+    teams = with lib.teams; [ ngi ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 89cded2a4bcb..9c065827c42c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5417,6 +5417,8 @@ self: super: with self; {
 
   empy = callPackage ../development/python-modules/empy { };
 
+  emsutil = callPackage ../development/python-modules/emsutil { };
+
   emulated-roku = callPackage ../development/python-modules/emulated-roku { };
 
   emv = callPackage ../development/python-modules/emv { };
