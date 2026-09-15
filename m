From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.mujoco-warp: init at 3.11.0
Date: Tue, 15 Sep 2026 20:35:11 +0000
Message-ID: <563697.patch.069963412cb2@nixpkgs.nixlore.dev>
In-Reply-To: <563697@nixpkgs.nixlore.dev>
References: <563697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563697/commits/069963412cb2d0a652890f7b57f81c46c0863670
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/mujoco-warp/default.nix    | 102 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/python-modules/mujoco-warp/default.nix

diff --git a/pkgs/development/python-modules/mujoco-warp/default.nix b/pkgs/development/python-modules/mujoco-warp/default.nix
new file mode 100644
index 000000000000..59d40d85bc19
--- /dev/null
+++ b/pkgs/development/python-modules/mujoco-warp/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  absl-py,
+  etils,
+  mujoco,
+  numpy,
+  warp-lang,
+  jax,
+  lsprotocol,
+  mjviser,
+  pillow,
+  pre-commit,
+  pygls,
+  pytest,
+  pytest-xdist,
+  ruff,
+  nix-update-script,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "mujoco-warp";
+  version = "3.11.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "google-deepmind";
+    repo = "mujoco_warp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g5GuGRkBJ3pTRgpzyEI/skB164XeL/ZOdceGPO/hw8M=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    absl-py
+    etils
+    mujoco
+    numpy
+    warp-lang
+  ];
+
+  optional-dependencies = {
+    cpu = [
+      jax
+    ];
+    cuda = [
+      jax
+    ];
+    dev = [
+      lsprotocol
+      mjviser
+      mujoco
+      pillow
+      pre-commit
+      pygls
+      pytest
+      pytest-xdist
+      ruff
+      warp-lang
+    ];
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [
+    "mujoco_warp"
+  ];
+
+  disabledTests = [
+    # XML Error: plugin mujoco.sdf.nut not found
+    "test_make_put_data_dims_match1"
+    "test_put_data_nworld_array1"
+    "test_types_match_annotations1"
+  ];
+
+  disabledTestPaths = [
+    # XML Error: plugin mujoco.sdf.nut not found
+    "mujoco_warp/_src/collision_driver_test.py"
+    "mujoco_warp/_src/io_test.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "GPU-optimized version of the MuJoCo physics simulator, designed for NVIDIA hardware";
+    homepage = "https://github.com/google-deepmind/mujoco_warp";
+    changelog = "https://github.com/google-deepmind/mujoco_warp/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e550724e6a0a..c8ec5e03fddc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11323,6 +11323,8 @@ self: super: with self; {
 
   mujoco-mjx = callPackage ../development/python-modules/mujoco-mjx { mujoco-main = pkgs.mujoco; };
 
+  mujoco-warp = callPackage ../development/python-modules/mujoco-warp { };
+
   mujson = callPackage ../development/python-modules/mujson { };
 
   mullvad-api = callPackage ../development/python-modules/mullvad-api { };
