From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.fla-core: init at 0.6.0
Date: Mon, 26 Oct 2026 20:41:08 +0000
Message-ID: <579386.patch.eb976ddede8f@nixpkgs.nixlore.dev>
In-Reply-To: <579386@nixpkgs.nixlore.dev>
References: <579386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579386/commits/eb976ddede8f648b1b591370650393638e834109
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/fla-core/default.nix       | 98 +++++++++++++++++++
 .../flash-linear-attention/default.nix        | 40 +++-----
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 115 insertions(+), 25 deletions(-)
 create mode 100644 pkgs/development/python-modules/fla-core/default.nix

diff --git a/pkgs/development/python-modules/fla-core/default.nix b/pkgs/development/python-modules/fla-core/default.nix
new file mode 100644
index 000000000000..fea47539016f
--- /dev/null
+++ b/pkgs/development/python-modules/fla-core/default.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  einops,
+  torch,
+
+  # tests
+  pytestCheckHook,
+  transformers,
+  writableTmpDirAsHomeHook,
+
+  # passthru
+  fla-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fla-core";
+  version = "0.6.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "fla-org";
+    repo = "flash-linear-attention";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S09FoA3t1xnFKLimzqqcUKOJpuWHLXwq6dk3SIO1q9c=";
+  };
+
+  # Upstream publishes two packages from the same repo: fla-core (fla/{ops,modules,utils}) and
+  # flash-linear-attention (fla/{layers,models}). scripts/build_packages.py generates both trees.
+  postPatch = ''
+    python -c "import sys; sys.path.insert(0, 'scripts'); import build_packages; build_packages.build_split_packages('split')"
+    cd split/fla-core
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    einops
+    # Upstream only lists torch (and triton) in backend-specific extras (cuda, cpu, etc.).
+    # triton is propagated by torch.
+    torch
+  ];
+
+  pythonImportsCheck = [
+    "fla"
+    "fla.ops"
+    "fla.modules"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    transformers
+    # PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
+    writableTmpDirAsHomeHook
+  ];
+
+  # Run the tests from the repo root against the installed package
+  preCheck = ''
+    cd "$NIX_BUILD_TOP/$sourceRoot"
+    rm -rf fla split
+  '';
+
+  # The full test suite takes hours: only run a few representative tests.
+  # Note: tests requiring fla.layers / fla.models (e.g. tests/ops/test_deltaformer.py, as
+  # fla.ops.deltaformer imports fla.layers.utils) can only run in flash-linear-attention.
+  enabledTestPaths = [
+    "tests/modules/test_l2norm.py::test_l2norm"
+    "tests/modules/test_layernorm.py::test_rmsnorm"
+    "tests/modules/test_rotary.py::test_rotary"
+    "tests/ops/test_gdn.py::test_chunk_varlen"
+    "tests/ops/test_gla.py::test_chunk_varlen"
+    "tests/ops/test_simple_gla.py::test_chunk_varlen"
+    "tests/utils/test_import.py"
+  ];
+
+  # Tests require a GPU
+  doCheck = false;
+  passthru.gpuCheck = fla-core.overridePythonAttrs {
+    requiredSystemFeatures = [ "cuda" ];
+    doCheck = true;
+  };
+
+  meta = {
+    description = "Core operations for flash-linear-attention";
+    homepage = "https://github.com/fla-org/flash-linear-attention";
+    changelog = "https://github.com/fla-org/flash-linear-attention/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    teams = [ lib.teams.cuda ];
+  };
+})
diff --git a/pkgs/development/python-modules/flash-linear-attention/default.nix b/pkgs/development/python-modules/flash-linear-attention/default.nix
index e8ea968b3be0..31db5cfe724e 100644
--- a/pkgs/development/python-modules/flash-linear-attention/default.nix
+++ b/pkgs/development/python-modules/flash-linear-attention/default.nix
@@ -1,52 +1,42 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
 
   # build-system
   setuptools,
 
   # dependencies
-  einops,
-  torch,
+  fla-core,
   transformers,
 
   # optional-dependencies
   tilelang,
   causal-conv1d,
   pandas,
-  pytest-xdist,
   matplotlib,
   datasets,
-  pytest,
-  triton,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "flash-linear-attention";
-  version = "0.5.2";
+  inherit (fla-core) version src;
   pyproject = true;
-
   __structuredAttrs = true;
 
-  src = fetchFromGitHub {
-    owner = "fla-org";
-    repo = "flash-linear-attention";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Z4TEy8ycUA9NNw/yA4uIJHooqsmXUF2EIG0Lo454NXg=";
-  };
+  # Only ships fla/{layers,models}. The rest of `fla` is provided by fla-core.
+  postPatch = ''
+    python -c "import sys; sys.path.insert(0, 'scripts'); import build_packages; build_packages.build_split_packages('split')"
+    cd split/flash-linear-attention
+  '';
 
   build-system = [ setuptools ];
 
   dependencies = [
-    einops
-    torch # Requires torch to function
+    fla-core
     transformers
   ];
 
   optional-dependencies = {
-    cuda = [ triton ];
-    cpu = [ triton ];
     tilelang = [ tilelang ];
     conv1d = [ causal-conv1d ];
     benchmark = [
@@ -54,21 +44,21 @@ buildPythonPackage (finalAttrs: {
       pandas
       datasets
     ];
-    test = [
-      pytest
-      pytest-xdist
-    ];
   };
 
+  pythonImportsCheck = [
+    "fla"
+    "fla.layers"
+    "fla.models"
+  ];
+
   # Tests require a GPU
   doCheck = false;
 
-  pythonImportsCheck = [ "fla" ];
-
   meta = {
     description = "Triton-based implementations of causal linear attention";
     homepage = "https://github.com/fla-org/flash-linear-attention";
-    changelog = "https://github.com/fla-org/flash-linear-attention/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/fla-org/flash-linear-attention/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ BatteredBunny ];
   };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36a7f6e438be..b20e5c08dadb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6217,6 +6217,8 @@ self: super: with self; {
 
   fjaraskupan = callPackage ../development/python-modules/fjaraskupan { };
 
+  fla-core = callPackage ../development/python-modules/fla-core { };
+
   flake8 = callPackage ../development/python-modules/flake8 { };
 
   flake8-blind-except = callPackage ../development/python-modules/flake8-blind-except { };
