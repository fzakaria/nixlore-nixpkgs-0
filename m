From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nvidia-cutlass-operators: init at 0.3.0
Date: Mon, 12 Oct 2026 21:30:41 +0000
Message-ID: <573384.patch.c9db78400c2b@nixpkgs.nixlore.dev>
In-Reply-To: <573384@nixpkgs.nixlore.dev>
References: <573384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573384/commits/c9db78400c2b15add9052fc14fc67663bea63593
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

High-level discover/compile/execute API for CUTLASS Python kernels
(cutlass.operators), from the CUTLASS repository's operators/ directory.
PyTorch Inductor's NVGEMM GEMM backend uses it.

The source is cudaPackages.cutlass's, so that Nixpkgs has one CUTLASS.
This needs cudaPackages.cutlass 4.8.1: at 4.7.1, `__version__` is 0.2.0.

Two open upstream PRs are vendored:
- https://github.com/NVIDIA/cutlass/pull/3768 makes `import
  cutlass.operators` work without the torch extra.
- https://github.com/NVIDIA/cutlass/pull/3744 makes CUTLASS's
  test_sharding pytest plugin, which passthru.gpuCheck loads, work with
  pytest 9.

The package is versioned independently of CUTLASS: `version` is the
`__version__` of cutlass.operators, which setuptools writes into the
wheel's metadata, so pythonMetadataCheckHook fails the build when a
cudaPackages.cutlass update changes it. The update script sets `version`
from the source.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../nvidia-cutlass-operators/default.nix      | 186 ++++++++++++++
 .../import-torch-only-where-needed.patch      | 229 ++++++++++++++++++
 .../test-sharding-pytest-9.patch              |  36 +++
 3 files changed, 451 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
 create mode 100644 pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch
 create mode 100644 pkgs/development/python-modules/nvidia-cutlass-operators/test-sharding-pytest-9.patch

diff --git a/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix b/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
new file mode 100644
index 000000000000..8e261b91d597
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-cutlass-operators/default.nix
@@ -0,0 +1,186 @@
+{
+  lib,
+  buildPythonPackage,
+  cudaPackages,
+  writeShellApplication,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  apache-tvm-ffi,
+  networkx,
+  nvidia-cutlass-dsl,
+
+  # optional-dependencies
+  nvidia-matmul-heuristics,
+  torch,
+  torch-c-dlpack-ext,
+
+  # tests
+  pytestCheckHook,
+}:
+
+let
+  # Import jax, which is left out of the optional-dependencies
+  jaxTestPaths = [
+    "test/unit/test_reference_check.py"
+    "test/integration/test_gemm_jax.py"
+  ];
+
+  # Unit tests needing a GPU; passthru.gpuCheck runs them, along with the integration tests
+  gpuTests = [
+    # test/unit/test_allocation.py: allocate CUDA tensors
+    "test_distinct_operands_do_not_share_storage"
+    "test_distinct_operands_hold_different_data"
+    "test_operands_are_uncorrelated_enough_for_exact_accumulation"
+    "test_buffer_over_allocates_by_the_offset_bound_not_by_double"
+    "test_random_offset_is_bounded_but_still_varies"
+    "test_buffer_spans_the_tensor_without_double_counting"
+    "test_seed_collision_is_reported_not_silently_accepted"
+    # test/unit/test_metadata.py: allocate CUDA tensors
+    "test_perfectly_aligned"
+    "test_overaligned"
+    "test_underaligned"
+    "test_ptr_misaligned"
+    # test/unit/test_heuristics_nvmatmul.py: queries the CUDA device
+    "TestEndToEndRank"
+  ];
+in
+buildPythonPackage (finalAttrs: {
+  pname = "nvidia-cutlass-operators";
+  # `__version__` of cutlass.operators, which is versioned independently of CUTLASS. A cudaPackages.cutlass update that
+  # changes `__version__` breaks this package (pythonMetadataCheckHook) until passthru.updateScript is run, so run it in
+  # the same change.
+  version = "0.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # cudaPackages.cutlass's source, so that Nixpkgs has one CUTLASS
+  inherit (cudaPackages.cutlass) src;
+
+  # Both are open upstream PRs, so they are vendored: each is the `git format-patch -1` of its PR's commit. Drop them
+  # once a CUTLASS release includes them.
+  patches = [
+    # Import torch only where the blockscaled GEMM kernels need it, so `import cutlass.operators` works without the torch
+    # extra
+    # https://github.com/NVIDIA/cutlass/pull/3768 (open, a draft), commit 795b006d4afb17228d837a984a3921e3a8b225e6
+    ./import-torch-only-where-needed.patch
+    # pytest 9 moved running_on_ci from _pytest.assertion.util to _pytest.compat (test/utils, used by passthru.gpuCheck)
+    # https://github.com/NVIDIA/cutlass/pull/3744 (open), commit 0da587a179827cec76a44a51e01fa37b5aa526d2
+    ./test-sharding-pytest-9.patch
+  ];
+
+  # The patches apply to the CUTLASS tree; the package is in operators/.
+  postPatch = "cd operators";
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    apache-tvm-ffi
+    networkx
+    nvidia-cutlass-dsl
+  ];
+
+  # The jax extra is left out: jax is a large dependency for an alternative frontend.
+  optional-dependencies = {
+    heuristics = [ nvidia-matmul-heuristics ];
+    torch = [
+      torch
+      torch-c-dlpack-ext
+    ];
+  };
+
+  # The tests exercise both extras.
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  # `cutlass.operators` is reached through `nvidia-cutlass-dsl`'s `cutlass` package, which adds this
+  # distribution's `cutlass/` directory to `cutlass.__path__` (`_APPROVED_CUTLASS_SIBLINGS`).
+  pythonImportsCheck = [ "cutlass.operators" ];
+
+  enabledTestPaths = [ "test/unit" ];
+  disabledTestPaths = jaxTestPaths;
+  disabledTests = gpuTests;
+
+  passthru = {
+    # Sets `version` to the `__version__` of cutlass.operators in the source, which cudaPackages.cutlass's updateScript
+    # updates. (The default, nix-update, would set `version` to the CUTLASS release.) The file is an argument so that
+    # maintainers/scripts/update.py can redirect it to its worktree.
+    updateScript = [
+      (lib.getExe (writeShellApplication {
+        name = "nvidia-cutlass-operators-updater";
+        text = ''
+          init=${finalAttrs.src}/operators/cutlass/operators/__init__.py
+          version="$(sed -nE 's/^__version__ = "(.+)"$/\1/p' "$init")"
+          if [[ -z $version ]]; then
+            echo "error: no __version__ in $init" >&2
+            exit 1
+          fi
+          sed -i "s|^  version = \"${finalAttrs.version}\";$|  version = \"$version\";|" "$1"
+          if ! grep -q "^  version = \"$version\";$" "$1"; then
+            echo "error: could not set version = \"$version\" in $1" >&2
+            exit 1
+          fi
+        '';
+      }))
+      (toString ./default.nix)
+    ];
+  }
+  // lib.optionalAttrs torch.cudaSupport {
+    gpuCheck = finalAttrs.finalPackage.overrideAttrs (prevAttrs: {
+      requiredSystemFeatures = [ "cuda" ];
+
+      # Load CUTLASS's own test_sharding plugin (test/utils at the root of the CUTLASS tree, outside sourceRoot), which
+      # the operators conftest expects: it implements the `arch` marks, skipping kernels built for other SMs, such as the
+      # sm100 block-scaled GEMMs on other GPUs. Without it, the arch marks are unknown and every test runs on every GPU.
+      pytestFlags = [
+        "-p"
+        "test_sharding"
+        # test/unit and test/integration both contain test_heuristics.py; upstream's CI uses importlib mode as well.
+        "--import-mode=importlib"
+      ];
+
+      preCheck =
+        (prevAttrs.preCheck or "")
+        + (
+          ''
+            export PYTHONPATH="$PWD/../test/utils''${PYTHONPATH:+:$PYTHONPATH}"
+          ''
+          # The plugin selects tests for the GPU's compute capability; the device_info module it would otherwise query
+          # isn't part of the release.
+          + ''
+            appendToVar pytestFlags "--target-cc=$(python -c 'import torch; print("%d%d" % torch.cuda.get_device_capability())')"
+          ''
+        );
+
+      enabledTestPaths = [
+        "test/unit"
+        "test/integration"
+      ];
+      disabledTestPaths = jaxTestPaths ++ [
+        # Executes the example notebooks with Jupyter
+        "test/integration/test_notebooks.py"
+
+        # Asserts host-side launch overhead stays under wall-clock thresholds
+        "test/integration/test_overhead.py"
+      ];
+      disabledTests = [ ];
+    });
+  };
+
+  meta = {
+    description = "High-level discover/compile/execute API for CUTLASS Python kernels";
+    homepage = "https://github.com/NVIDIA/cutlass/tree/main/operators";
+    changelog = "https://github.com/NVIDIA/cutlass/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      connorbaker
+    ];
+    teams = [ lib.teams.cuda ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch b/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch
new file mode 100644
index 000000000000..66954e0b190f
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-cutlass-operators/import-torch-only-where-needed.patch
@@ -0,0 +1,229 @@
+From 795b006d4afb17228d837a984a3921e3a8b225e6 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Wed, 21 Oct 2026 19:52:00 -0700
+Subject: [PATCH] [Operators] Import torch only where the blockscaled GEMM
+ kernels need it
+
+nvidia-cutlass-operators makes torch an optional dependency (the "torch"
+extra), and the operators package checks is_torch_available() before
+importing it. But importing cutlass.operators loads the CuTe DSL GEMM
+provider, which imports the sm107 dense blockscaled GEMM kernels, and their
+modules import torch and cutlass.torch unconditionally. Without torch,
+`import cutlass.operators` fails with "CuTeDSLProvider is unavailable".
+
+Only the reference implementations and the test harness in these modules use
+torch, not the kernels, so import torch and cutlass.torch only when torch is
+installed, as find_spec, which is_torch_available() uses, reports. Quote the
+torch.Tensor annotations of those helpers, which are evaluated when the
+functions are defined.
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+---
+ ...kwell_blockscaled_dense_gemm_persistent.py | 51 +++++++++++--------
+ .../base/dense_blockscaled_gemm_persistent.py | 17 +++++--
+ .../gemm/dense_blockscaled_gemm_universal.py  | 11 +++-
+ 3 files changed, 50 insertions(+), 29 deletions(-)
+
+diff --git a/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py b/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py
+index bbc2a67..3f1b534 100644
+--- a/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py
++++ b/operators/cutlass/kernels/rubin/gemm/base/blackwell_blockscaled_dense_gemm_persistent.py
+@@ -27,16 +27,15 @@
+ # OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
+ 
+ import argparse
++import importlib.util
+ from typing import Type, Tuple, Union, Literal
+ 
+ import cuda.bindings.driver as cuda
+-import torch
+ 
+ import cutlass
+ import cutlass.cute as cute
+ from cutlass import testing
+ from cutlass.cute.nvgpu import cpasync, tcgen05, OperandMajorMode
+-import cutlass.torch as cutlass_torch
+ import cutlass.utils as utils
+ import cutlass.pipeline as pipeline
+ from cutlass.pipeline import pipeline_init_arrive, pipeline_init_wait
+@@ -44,6 +43,14 @@ import cutlass.utils.blackwell_helpers as sm100_utils
+ import cutlass.utils.blockscaled_layout as blockscaled_utils
+ from cutlass.cute.runtime import make_ptr
+ 
++# Only the reference implementation and the test harness in this file use torch; the
++# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
++# torch.
++if importlib.util.find_spec("torch") is not None:
++    import torch
++
++    import cutlass.torch as cutlass_torch
++
+ 
+ """
+ This example provides an experimental implementation of the SM100 batched dense blockscaled GEMM kernel, please note that the APIs and implementation details related to this kernel may change in future releases.
+@@ -2412,11 +2419,11 @@ def to_blocked(input_matrix):
+ 
+ # Reference implementation of the persistent dense blockscaled GEMM operation (emulated version)
+ def reference_scaled_mm_emulated(
+-    a: torch.Tensor,
+-    b: torch.Tensor,
+-    sfa: torch.Tensor,
+-    sfb: torch.Tensor,
+-    c: torch.Tensor,
++    a: "torch.Tensor",
++    b: "torch.Tensor",
++    sfa: "torch.Tensor",
++    sfb: "torch.Tensor",
++    c: "torch.Tensor",
+     mnkl: Tuple[int, int, int, int],
+     sf_vec_size: int,
+     c_dtype: Type[cutlass.Numeric],
+@@ -2442,11 +2449,11 @@ def reference_scaled_mm_emulated(
+ 
+ # Reference implementation of the persistent dense blockscaled GEMM operation (non-emulated version)
+ def reference_scaled_mm(
+-    a: torch.Tensor,
+-    b: torch.Tensor,
+-    sfa: torch.Tensor,
+-    sfb: torch.Tensor,
+-    c: torch.Tensor,
++    a: "torch.Tensor",
++    b: "torch.Tensor",
++    sfa: "torch.Tensor",
++    sfb: "torch.Tensor",
++    c: "torch.Tensor",
+     mnkl: Tuple[int, int, int, int],
+     c_dtype: Type[cutlass.Numeric],
+ ):
+@@ -2475,11 +2482,11 @@ def reference_scaled_mm(
+ 
+ # Construct CuTe Pointers for the persistent dense blockscaled GEMM operation (emulated version)
+ def construct_cute_pointers_emulated(
+-    a: torch.Tensor,
+-    b: torch.Tensor,
+-    sfa: torch.Tensor,
+-    sfb: torch.Tensor,
+-    c: torch.Tensor,
++    a: "torch.Tensor",
++    b: "torch.Tensor",
++    sfa: "torch.Tensor",
++    sfb: "torch.Tensor",
++    c: "torch.Tensor",
+     a_dtype: Type[cutlass.Numeric],
+     b_dtype: Type[cutlass.Numeric],
+     sf_dtype: Type[cutlass.Numeric],
+@@ -2524,11 +2531,11 @@ def construct_cute_pointers_emulated(
+ 
+ # Construct CuTe Pointers for the persistent dense blockscaled GEMM operation (non-emulated version)
+ def construct_cute_pointers(
+-    a: torch.Tensor,
+-    b: torch.Tensor,
+-    sfa: torch.Tensor,
+-    sfb: torch.Tensor,
+-    c: torch.Tensor,
++    a: "torch.Tensor",
++    b: "torch.Tensor",
++    sfa: "torch.Tensor",
++    sfb: "torch.Tensor",
++    c: "torch.Tensor",
+     a_dtype: Type[cutlass.Numeric],
+     b_dtype: Type[cutlass.Numeric],
+     sf_dtype: Type[cutlass.Numeric],
+diff --git a/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py b/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
+index ba56bc4..b7cc66e 100644
+--- a/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
++++ b/operators/cutlass/kernels/rubin/gemm/base/dense_blockscaled_gemm_persistent.py
+@@ -28,13 +28,13 @@
+ 
+ 
+ import argparse
++import importlib.util
+ import os
+ import sys
+ from pathlib import Path
+ from typing import Tuple, Type, Union, Literal, Optional, NamedTuple
+ 
+ import cuda.bindings.driver as cuda
+-import torch
+ 
+ import cutlass
+ import cutlass.cute as cute
+@@ -42,7 +42,6 @@ from cutlass import testing
+ from cutlass.cute.runtime import from_dlpack, make_ptr
+ from cutlass.cute.nvgpu import cpasync, tcgen05, OperandMajorMode
+ from cutlass.cute.nvgpu.tcgen05.mma import CollectorOp
+-import cutlass.torch as cutlass_torch
+ import cutlass.utils as utils
+ import cutlass.pipeline as pipeline
+ from cutlass.pipeline import pipeline_init_arrive, pipeline_init_wait
+@@ -50,6 +49,14 @@ import cutlass.utils.blackwell_helpers as sm100_utils
+ import cutlass.utils.rubin_helpers as sm107_utils
+ import cutlass.utils.blockscaled_layout as blockscaled_utils
+ 
++# Only the reference implementation and the test harness in this file use torch; the
++# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
++# torch.
++if importlib.util.find_spec("torch") is not None:
++    import torch
++
++    import cutlass.torch as cutlass_torch
++
+ if __name__ == "__main__":
+     current_dir = Path(__file__).resolve().parent
+     sys.path.insert(0, str(current_dir / "../../../../../"))
+@@ -2463,9 +2470,9 @@ def create_scale_factor_tensor(l, mn, k, sf_vec_size, dtype, torch_tensor_f32):
+ 
+ # Construct CuTe Pointers for the persistent dense blockscaled GEMM operation (emulated version)
+ def construct_abc_cute_pointers_emulated(
+-    a: torch.Tensor,
+-    b: torch.Tensor,
+-    c: torch.Tensor,
++    a: "torch.Tensor",
++    b: "torch.Tensor",
++    c: "torch.Tensor",
+     a_dtype: Type[cutlass.Numeric],
+     b_dtype: Type[cutlass.Numeric],
+     c_dtype: Type[cutlass.Numeric],
+diff --git a/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py b/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
+index 02baaeb..2fa826e 100644
+--- a/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
++++ b/operators/cutlass/kernels/rubin/gemm/dense_blockscaled_gemm_universal.py
+@@ -28,13 +28,13 @@
+ 
+ 
+ import argparse
++import importlib.util
+ import os
+ import sys
+ from pathlib import Path
+ from typing import Tuple, Type, Union, Literal, Optional
+ 
+ import cuda.bindings.driver as cuda
+-import torch
+ 
+ import cutlass
+ import cutlass.cute as cute
+@@ -42,12 +42,19 @@ from cutlass import testing
+ from cutlass.cute.runtime import make_ptr
+ from cutlass.cute.nvgpu import cpasync, tcgen05, OperandMajorMode
+ from cutlass.cute.nvgpu.tcgen05.mma import CollectorOp
+-import cutlass.torch as cutlass_torch
+ import cutlass.utils as utils
+ import cutlass.utils.blackwell_helpers as sm100_utils
+ import cutlass.utils.rubin_helpers as sm107_utils
+ import cutlass.utils.blockscaled_layout as blockscaled_utils
+ 
++# Only the reference implementation and the test harness in this file use torch; the
++# kernel doesn't, so importing it (e.g. through cutlass.operators) doesn't need
++# torch.
++if importlib.util.find_spec("torch") is not None:
++    import torch
++
++    import cutlass.torch as cutlass_torch
++
+ if __name__ == "__main__":
+     current_dir = Path(__file__).resolve().parent
+     sys.path.insert(0, str(current_dir / "../../../../"))
+-- 
+2.43.0
+
diff --git a/pkgs/development/python-modules/nvidia-cutlass-operators/test-sharding-pytest-9.patch b/pkgs/development/python-modules/nvidia-cutlass-operators/test-sharding-pytest-9.patch
new file mode 100644
index 000000000000..dcf3d76abd5a
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-cutlass-operators/test-sharding-pytest-9.patch
@@ -0,0 +1,36 @@
+From 0da587a179827cec76a44a51e01fa37b5aa526d2 Mon Sep 17 00:00:00 2001
+From: Connor Baker <ConnorBaker01@gmail.com>
+Date: Tue, 13 Oct 2026 20:14:50 -0700
+Subject: [PATCH] [Tests] Import running_on_ci from where pytest 9 defines it
+
+pytest 9 moved running_on_ci from _pytest.assertion.util to _pytest.compat,
+so importing test/utils/test_sharding.py fails with pytest 9 (for example
+when test/examples/CuTeDSL/conftest.py loads it). The copy in
+cutlass_cicd/pytest/plugins already imports it from _pytest.compat, but it
+requires pytest >= 9; this copy has no such requirement, so try the pytest 9
+location first and fall back to the old one.
+
+Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
+---
+ test/utils/test_sharding.py | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/test/utils/test_sharding.py b/test/utils/test_sharding.py
+index ab2f05f..20025ee 100644
+--- a/test/utils/test_sharding.py
++++ b/test/utils/test_sharding.py
+@@ -37,7 +37,10 @@ import re
+ import sys
+ 
+ import pytest
+-from _pytest.assertion.util import running_on_ci
++try:
++    from _pytest.compat import running_on_ci  # pytest >= 9
++except ImportError:
++    from _pytest.assertion.util import running_on_ci
+ 
+ 
+ # The dict class to record the default SMs for all subtests under certain directory.
+-- 
+2.43.0
+
