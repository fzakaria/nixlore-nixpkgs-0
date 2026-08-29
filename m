From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.timm: 1.0.28 -> 1.0.29
Date: Sat, 29 Aug 2026 21:47:43 +0000
Message-ID: <557831.patch.4f384b55dc6b@nixpkgs.nixlore.dev>
In-Reply-To: <557831@nixpkgs.nixlore.dev>
References: <557831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557831/commits/4f384b55dc6b72a375c2d471d3016319bac5710d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/huggingface/pytorch-image-models/compare/v1.0.28...v1.0.29

Changelog: https://github.com/huggingface/pytorch-image-models/blob/v1.0.29/README.md#whats-new
---
 .../python-modules/timm/default.nix           | 19 +++++--------------
 1 file changed, 5 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/timm/default.nix b/pkgs/development/python-modules/timm/default.nix
index 4a75f6798c32..c9f71db36466 100644
--- a/pkgs/development/python-modules/timm/default.nix
+++ b/pkgs/development/python-modules/timm/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "timm";
-  version = "1.0.28";
+  version = "1.0.29";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     owner = "huggingface";
     repo = "pytorch-image-models";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-axPiPmqn/ZAtr4BgKFYA/ZUPcmMxIkUbY+dKZdpzrgk=";
+    hash = "sha256-kmz6olMnxeD5MMiJnz3mcdz6RYO7T8kaP2+mJI2RAco=";
   };
 
   # Fix torch 2.11.0 compatibility
@@ -65,22 +65,13 @@ buildPythonPackage (finalAttrs: {
   enabledTestPaths = [ "tests" ];
 
   disabledTests =
-    lib.optionals (pythonAtLeast "3.14") [
-      # RuntimeError: torch.compile is not supported on Python 3.14+
-      "test_kron"
-
-      # AttributeError: 'LsePlus2d' object has no attribute '__annotations__'. Did you mean: '__annotate_func__'?
-      "test_torchscript"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
+    lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
       # assert nan < 71.5658950805664
       "test_optim_factory"
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # torch._dynamo.exc.BackendCompilerFailed: backend='inductor' raised:
-      # CppCompileError: C++ compile error
-      # OpenMP support not found.
-      "test_kron"
+      # AssertionError: assert 98178776.0 < 115.88214111328125
+      "test_optim_factory"
     ];
 
   disabledTestPaths = [
