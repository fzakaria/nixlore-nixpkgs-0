From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nvidia-matmul-heuristics: init at 0.1.0.27
Date: Mon, 12 Oct 2026 21:30:40 +0000
Message-ID: <573384.patch.b180918170cd@nixpkgs.nixlore.dev>
In-Reply-To: <573384@nixpkgs.nixlore.dev>
References: <573384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573384/commits/b180918170cdd05b329f4fe0af75c1f97fc0ed05
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvMatmulHeuristics: an analytical model for choosing GEMM kernel
meta-parameters (tile shapes, cluster shapes, stages, split-K) and
ranking candidate configurations. It is the optional heuristic backend
of cutlass.operators (its `heuristics` extra).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../nvidia-matmul-heuristics/default.nix      | 94 +++++++++++++++++++
 .../test_nvmatmulheuristics.py                | 45 +++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 143 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix
 create mode 100644 pkgs/development/python-modules/nvidia-matmul-heuristics/test_nvmatmulheuristics.py

diff --git a/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix b/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix
new file mode 100644
index 000000000000..96633856c270
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchPypi,
+  nix-update-script,
+
+  # nativeBuildInputs
+  autoPatchelfHook,
+
+  # tests
+  pytestCheckHook,
+}:
+
+let
+  version = "0.1.0.27";
+
+  # One wheel per system, exposed as passthru.srcs so the update script refreshes every hash.
+  srcs =
+    lib.mapAttrs
+      (
+        _:
+        { platform, hash }:
+        fetchPypi {
+          pname = "nvidia_matmul_heuristics";
+          inherit version platform hash;
+          format = "wheel";
+          python = "py3";
+          dist = "py3";
+          abi = "none";
+        }
+      )
+      {
+        x86_64-linux = {
+          platform = "manylinux_2_17_x86_64.manylinux2014_x86_64.manylinux_2_28_x86_64";
+          hash = "sha256-QQeuVDCNkmKmsUwwmCxFxyC5xfQZa/k9rGT2c57Y+Nk=";
+        };
+        aarch64-linux = {
+          platform = "manylinux_2_28_aarch64";
+          hash = "sha256-R1zRdKrVz1tYKMyJSwf6lq169caBomMcB36/SCyS5K0=";
+        };
+      };
+in
+buildPythonPackage {
+  pname = "nvidia-matmul-heuristics";
+  inherit version;
+  format = "wheel";
+  __structuredAttrs = true;
+
+  src =
+    srcs.${stdenv.hostPlatform.system}
+      or (throw "nvidia-matmul-heuristics is not supported on ${stdenv.hostPlatform.system}");
+
+  # Fails the build if a dependency of the bundled libnvMatmulHeuristics.so.0 is missing (it currently needs only glibc).
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  pythonImportsCheck = [ "nvMatmulHeuristics" ];
+
+  # The wheel ships no tests. The heuristics are an analytical model evaluated on the CPU, so a GPU isn't needed to
+  # exercise them.
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+  enabledTestPaths = [ ./test_nvmatmulheuristics.py ];
+
+  passthru = {
+    inherit srcs;
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--url=mirror://pypi/n/nvidia-matmul-heuristics/"
+        # The wheels' fetchers carry no position, so name the file their hashes live in.
+        "--override-filename=pkgs/development/python-modules/nvidia-matmul-heuristics/default.nix"
+        "--no-src"
+      ]
+      ++ lib.concatMap (name: [
+        "--subpackage"
+        "srcs.${name}"
+      ]) (lib.attrNames srcs);
+    };
+  };
+
+  meta = {
+    description = "Heuristics for GEMM kernel meta-parameter selection and auto-tuning";
+    homepage = "https://docs.nvidia.com/cuda/nvidia-matmul-heuristics/";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.nvidiaMath_sdk_sla;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      connorbaker
+    ];
+    teams = [ lib.teams.cuda ];
+    platforms = lib.attrNames srcs;
+  };
+}
diff --git a/pkgs/development/python-modules/nvidia-matmul-heuristics/test_nvmatmulheuristics.py b/pkgs/development/python-modules/nvidia-matmul-heuristics/test_nvmatmulheuristics.py
new file mode 100644
index 000000000000..dcfcc79b3113
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-matmul-heuristics/test_nvmatmulheuristics.py
@@ -0,0 +1,45 @@
+import math
+
+import pytest
+
+import nvMatmulHeuristics as mmh
+
+
+def make_interface(gpu):
+    # The configuration cutlass.operators uses (cutlass/operators/heuristics/nvmatmul/_provider.py).
+    return mmh.NvMatmulHeuristicsInterfaceEx(
+        backend=mmh.NvMatmulHeuristicsTarget["CUTLASS3"],
+        flags=mmh.NvMatmulHeuristicsFlags.PERF_MODEL_BASED_AUTO_TUNING,
+        gpu=mmh.NvMatmulHeuristicsNvidiaGpu[gpu],
+        load_discovery_implicitly=True,
+    )
+
+
+def problem(interface, m, n, k):
+    return interface.makeNvMatmulHeuristicsProblem(
+        m, n, k, mmh.NvMatmulHeuristicsMatmulLayout["NN_ROW_MAJOR"]
+    )
+
+
+@pytest.mark.parametrize("gpu", ["H100_SXM", "B200"])
+def test_configs(gpu):
+    interface = make_interface(gpu)
+    configs = interface.get(problem(interface, 4096, 4096, 4096), 8)
+
+    assert configs
+    runtimes = [c["runtime"] for c in configs]
+    assert all(math.isfinite(r) and r > 0 for r in runtimes)
+
+    for c in configs:
+        kernel = c["kernel"]
+        for tile in (kernel.cta_tile_m, kernel.cta_tile_n, kernel.cta_tile_k):
+            assert tile > 0 and tile % 16 == 0, f"unexpected tile in {kernel}"
+        assert kernel.stages >= 1 and kernel.split_k >= 1
+
+
+def test_runtime_scales_with_problem_size():
+    interface = make_interface("B200")
+    small = interface.get(problem(interface, 256, 256, 256), 1)[0]["runtime"]
+    large = interface.get(problem(interface, 8192, 8192, 8192), 1)[0]["runtime"]
+    # 32768x the FLOPs: the small problem is latency-bound, but the estimate must still grow by well over 10x.
+    assert large > 10 * small
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dccbfc02f446..031d2cbd591d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12432,12 +12432,16 @@ self: super: with self; {
     callPackage ../development/python-modules/nvidia-cutlass-dsl-libs-base
       { };
 
+  nvidia-cutlass-operators = callPackage ../development/python-modules/nvidia-cutlass-operators { };
+
   nvidia-dlprof-pytorch-nvtx =
     callPackage ../development/python-modules/nvidia-dlprof-pytorch-nvtx
       { };
 
   nvidia-dlprofviewer = callPackage ../development/python-modules/nvidia-dlprofviewer { };
 
+  nvidia-matmul-heuristics = callPackage ../development/python-modules/nvidia-matmul-heuristics { };
+
   nvidia-ml-py = callPackage ../development/python-modules/nvidia-ml-py { };
 
   nvidia-resiliency-ext = callPackage ../development/python-modules/nvidia-resiliency-ext { };
