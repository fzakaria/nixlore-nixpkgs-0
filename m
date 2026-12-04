From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.torchtitan: fix aarch64-linux tests
Date: Fri, 04 Dec 2026 15:07:24 +0000
Message-ID: <597535.patch.99122c39b25d@nixpkgs.nixlore.dev>
In-Reply-To: <597535@nixpkgs.nixlore.dev>
References: <597535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597535/commits/99122c39b25d8114e12c3b29d0e9bcdb46ae27b5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/development/python-modules/torchtitan/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/torchtitan/default.nix b/pkgs/development/python-modules/torchtitan/default.nix
index 8f0226fb167b..d1ab988ed474 100644
--- a/pkgs/development/python-modules/torchtitan/default.nix
+++ b/pkgs/development/python-modules/torchtitan/default.nix
@@ -114,6 +114,12 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # torch._inductor.exc.InductorError: LoweringException: NotImplementedError: torch.compile on current platform is not supported for CPU.
     "test_lora_forward"
+    "TestQwen35MRoPEPositions"
+
+    # RuntimeError: Failed to initialize cpuinfo!
+    "test_compute_logprobs_entropy_with_masked_logits"
+    "test_export_dtype_is_applied_without_losing_the_ema"
+    "test_upcast_queries_and_keys_use_value_dtype"
   ];
 
   disabledTestPaths = [
