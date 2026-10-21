From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.waymax: clean, fix build
Date: Wed, 21 Oct 2026 17:05:20 +0000
Message-ID: <576923.patch.0d2008fd14d7@nixpkgs.nixlore.dev>
In-Reply-To: <576923@nixpkgs.nixlore.dev>
References: <576923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576923/commits/0d2008fd14d73da0be24b534b6003fb8aeafaf41
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/waymax/default.nix         | 46 +++++++++----------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/waymax/default.nix b/pkgs/development/python-modules/waymax/default.nix
index 3eb6f4a18278..6854193d72d1 100644
--- a/pkgs/development/python-modules/waymax/default.nix
+++ b/pkgs/development/python-modules/waymax/default.nix
@@ -1,34 +1,41 @@
 {
-  absl-py,
+  lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  absl-py,
   chex,
   dm-env,
   dm-tree,
-  fetchFromGitHub,
   flax,
   immutabledict,
   jax,
-  lib,
   matplotlib,
   mediapy,
   numpy,
   pillow,
-  pytestCheckHook,
-  setuptools,
   tensorflow,
   tqdm,
+
+  # tests
+  pytestCheckHook,
 }:
 
-buildPythonPackage {
-  pname = "waymax";
-  version = "0-unstable-2025-05-30";
+buildPythonPackage (finalAttrs: {
+  pname = "waymo-waymax";
+  version = "0.1.0-unstable-2025-10-23";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "waymo-research";
     repo = "waymax";
-    rev = "48b33d71aac20a22db7d25f2d3220596899d944a";
-    hash = "sha256-YV0KI0UrFXO3HvKjqJE+K+hJJuYI4GiIR4l1fZNnl/E=";
+    rev = "a64dfec9be8576b60d9cecc94f406d9812d4a7d0";
+    hash = "sha256-vS0ZxLPKcjRzu5QaFApOVYNO5LBNQjop8wzmdEVdMC8=";
   };
 
   build-system = [ setuptools ];
@@ -49,29 +56,22 @@ buildPythonPackage {
     tqdm
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
-
   pythonImportsCheck = [ "waymax" ];
 
-  disabledTests = [
-    # AssertionError: Not equal to tolerance rtol=1e-07, atol=0
-    "test_obs_from_state_for_different_coordinate_system0"
-    "test_obs_from_state_for_different_coordinate_system1"
+  nativeCheckInputs = [
+    pytestCheckHook
   ];
 
   disabledTestPaths = [
-    # Disable visualization tests that require a GUI
-    # waymax/visualization/viz_test.py Fatal Python error: Aborted
+    # Fatal Python error: Aborted (requires a GUI)
     "waymax/visualization/viz_test.py"
   ];
 
   meta = {
     description = "JAX-based simulator for autonomous driving research";
     homepage = "https://github.com/waymo-research/waymax";
-    changelog = "https://github.com/waymo-research/waymax/blob/main/CHANGELOG.md";
-    maintainers = with lib.maintainers; [ samuela ];
+    changelog = "https://github.com/waymo-research/waymax/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ samuela ];
   };
-}
+})
