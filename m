From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyro-ppl: fix build
Date: Thu, 22 Oct 2026 20:08:23 +0000
Message-ID: <577519.patch.6d1e8bf3b064@nixpkgs.nixlore.dev>
In-Reply-To: <577519@nixpkgs.nixlore.dev>
References: <577519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577519/commits/6d1e8bf3b06454ec06ad968f51ff0e18d34bf2ed
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyro-ppl/default.nix       | 22 ++++++++++++++-----
 1 file changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pyro-ppl/default.nix b/pkgs/development/python-modules/pyro-ppl/default.nix
index 81104e090efd..1dc12f6b8750 100644
--- a/pkgs/development/python-modules/pyro-ppl/default.nix
+++ b/pkgs/development/python-modules/pyro-ppl/default.nix
@@ -70,10 +70,15 @@ buildPythonPackage (finalAttrs: {
     "pyro.optim"
   ];
 
-  # Added for the tests/distributions/test_spanning_tree.py
-  preCheck = ''
-    export TORCH_EXTENSIONS_DIR=$(mktemp -d)
-  '';
+  preCheck =
+    # Added for the tests/distributions/test_spanning_tree.py
+    ''
+      export TORCH_EXTENSIONS_DIR=$(mktemp -d)
+    ''
+    # Avoid a race between xdist workers when tests/perf/test_benchmark.py creates it at import
+    + ''
+      mkdir -p .benchmarks
+    '';
 
   nativeCheckInputs = [
     graphviz
@@ -83,7 +88,14 @@ buildPythonPackage (finalAttrs: {
     scipy
   ];
 
-  pytestFlags = [ "--stage=unit" ];
+  pytestFlags = [
+    "--stage=unit"
+
+    # FutureWarning: `torch.jit.{trace,trace_method,save,load}` is not supported in Python 3.14+
+    # Upstream only ignores the "is deprecated" variant of these warnings.
+    # Note: `-W` messages are matched literally as a prefix, not as regexes.
+    "-Wignore:`torch.jit.:FutureWarning"
+  ];
 
   disabledTests = [
     "test_stable_with_log_prob_param_fit"
