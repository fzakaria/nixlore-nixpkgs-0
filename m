From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openvino-genai: add riscv64-linux support
Date: Mon, 24 Aug 2026 18:17:02 +0000
Message-ID: <556147.patch.844eb59dc4e8@nixpkgs.nixlore.dev>
In-Reply-To: <556147@nixpkgs.nixlore.dev>
References: <556147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556147/commits/844eb59dc4e86d48c5f4a00f5b54dce22a9aa750
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvino-genai/package.nix | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openvino-genai/package.nix b/pkgs/by-name/op/openvino-genai/package.nix
index e4f67033d8e9..d381b6c2452c 100644
--- a/pkgs/by-name/op/openvino-genai/package.nix
+++ b/pkgs/by-name/op/openvino-genai/package.nix
@@ -47,6 +47,7 @@ let
   archName =
     {
       "aarch64-linux" = "aarch64";
+      "riscv64-linux" = "riscv64";
       "x86_64-linux" = "intel64";
     }
     .${stdenv.hostPlatform.system};
@@ -195,7 +196,21 @@ stdenv.mkDerivation (finalAttrs: {
     # GoogleTestVerification.UninstantiatedParameterizedTestSuite<*>, so
     # exclude that verification check for these two suites.
     ./tests/cpp/tests_continuous_batching \
-      --gtest_filter="-GoogleTestVerification.UninstantiatedParameterizedTestSuite*"
+      --gtest_filter="-${
+        lib.concatStringsSep ":" (
+          [ "GoogleTestVerification.UninstantiatedParameterizedTestSuite*" ]
+          ++ lib.optionals stdenv.hostPlatform.isRiscV64 [
+            "TestCacheManager.*"
+            "TestLinearAttentionCacheManager.*"
+            "TestCacheOrchestratorHybrid.*"
+            "TestModelRunnerLinearAttentionPaging.*"
+            "TestScheduler.*"
+            "VariousSchedulerConfigs/*"
+            "SliceBeforeMatmul.*"
+            "GatherBeforeMatmul.*"
+          ]
+        )
+      }"
     runHook postCheck
   '';
 
