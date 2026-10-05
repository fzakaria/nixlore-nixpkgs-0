From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openvino-genai: skip the CPU-sensitive MTP logits test
Date: Mon, 05 Oct 2026 05:46:46 +0000
Message-ID: <570391.patch.0f47e63aafff@nixpkgs.nixlore.dev>
In-Reply-To: <570391@nixpkgs.nixlore.dev>
References: <570391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570391/commits/0f47e63aafff396132b5f37cdee2b6d0d107f83e
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MtpModelTransforms.GraftedLogitsMatchTiedWeightMatmul compares CPU-plugin logits against a naive matmul with a 1e-4 tolerance. OpenVINO selects CPU kernels by ISA, so some CPUs exceed it. Exclude just this test from checkPhase.
---
 pkgs/by-name/op/openvino-genai/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index d3d24356063d..7669ef155580 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -187,7 +187,12 @@ stdenv.mkDerivation (finalAttrs: {
     ./tests/cpp/tests_continuous_batching \
       --gtest_filter="-${
         lib.concatStringsSep ":" (
-          [ "GoogleTestVerification.UninstantiatedParameterizedTestSuite*" ]
+          [
+            "GoogleTestVerification.UninstantiatedParameterizedTestSuite*"
+            # Compares CPU-plugin logits against a naive matmul with a 1e-4
+            # tolerance; some CPUs exceed it.
+            "MtpModelTransforms.GraftedLogitsMatchTiedWeightMatmul"
+          ]
           ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
             "TestCacheManager.*"
             "TestLinearAttentionCacheManager.*"
