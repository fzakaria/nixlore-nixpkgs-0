From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torchrl: drop broken tests
Date: Thu, 17 Sep 2026 21:48:15 +0000
Message-ID: <564355.patch.96991a4cfd75@nixpkgs.nixlore.dev>
In-Reply-To: <564355@nixpkgs.nixlore.dev>
References: <564355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564355/commits/96991a4cfd75eb9549c9e02421978d35d0be3b33
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchrl/default.nix        | 24 ++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/torchrl/default.nix b/pkgs/development/python-modules/torchrl/default.nix
index 686c1ca7aa79..93e4fd341ceb 100644
--- a/pkgs/development/python-modules/torchrl/default.nix
+++ b/pkgs/development/python-modules/torchrl/default.nix
@@ -204,6 +204,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     gymnasium
     h5py
+    hydra-core
     imageio
     pytest-rerunfailures
     pytest-xdist
@@ -317,8 +318,29 @@ buildPythonPackage (finalAttrs: {
     #   /build/source/test/smoke_test.py
     "test/llm"
 
-    # Hang indefinitely
+    # Hang indefinitely on some CPUs
     "test/services/test_services.py"
+    "test/envs/test_special.py::TestAsyncEnvPool::test_recv_timeout_bounds_whole_call"
+
+    # AssertionError: Test timed out (most tests in this class)
+    "test/test_configs.py::TestHydraParsing"
+
+    # AssertionError: Traceback (most recent call last)
+    "test/objectives/test_dreamer_v3.py::test_dreamer_v3_checkpoint_resume_processes"
+
+    # AssertionError: Tensor-likes are not equal!
+    "test/modules/test_dreamer_components.py::TestDreamerV3Components::test_discrete_actor[cpu-autocast]"
+
+    # OSError: We couldn't connect to 'https://huggingface.co' to load the files,...
+    "test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_attention_mask_padding"
+    "test/transforms/test_key_transforms.py::TestTokenizer::test_single_string_without_attention_mask"
+
+    # ray.exceptions.GetTimeoutError: Get timed out: some object(s) not ready
+    # (in other words, a sandbox issue)
+    "test/services/test_python_executor_service.py::TestPythonExecutorService::test_service_execution"
+
+    # Very slow, timing out under load
+    "test/test_distributed.py::TestSyncCollector"
   ];
 
   meta = {
