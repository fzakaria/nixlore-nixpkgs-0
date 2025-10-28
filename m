From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.holistic-trace-analysis: disable tests that can fail/hang on Darwin
Date: Tue, 28 Oct 2025 22:34:50 +0000
Message-ID: <456603.patch.4876c5ce6572@nixpkgs.nixlore.dev>
In-Reply-To: <456603@nixpkgs.nixlore.dev>
References: <456603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456603/commits/4876c5ce6572f8be19e119512528c909a49b95b8
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/holistic-trace-analysis/default.nix     | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/holistic-trace-analysis/default.nix b/pkgs/development/python-modules/holistic-trace-analysis/default.nix
index 147bccbb1bc3..6389d96bec6e 100644
--- a/pkgs/development/python-modules/holistic-trace-analysis/default.nix
+++ b/pkgs/development/python-modules/holistic-trace-analysis/default.nix
@@ -54,6 +54,13 @@ buildPythonPackage rec {
     # Fails under Python 3.12 on Darwin with I/O errors
     # Permission denied: '/tmp/path_does_not_exist/...'
     "test_critical_path_overlaid_trace"
+    # Permission error: [Errno 1] Operation not permitted
+    "test_get_mtia_aten_op_kernels_and_delay_inference_single_rank"
+    # No cuda on Darwin, can cause hangs in nixpkgs-review
+    "test_frequent_cuda_kernel_sequences"
+    "test_get_cuda_kernel_launch_stats_for_h100"
+    "test_get_cuda_kernel_launch_stats_inference_single_rank"
+    "test_get_cuda_kernel_launch_stats_training_multiple_ranks"
   ];
 
   disabledTestPaths = lib.optionals stdenv.hostPlatform.isDarwin [
