From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.xformers: fix build on Darwin and with torch 2.11
Date: Sat, 25 Apr 2026 22:32:34 +0000
Message-ID: <513504.patch.aa2b431e25db@nixpkgs.nixlore.dev>
In-Reply-To: <513504@nixpkgs.nixlore.dev>
References: <513504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513504/commits/aa2b431e25db3286e0c0a01dfc6424a564fe4f72
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make triton test dependency Linux-only since triton is not available on
Darwin. Disable test_env_vars which uses torch._C._set_print_stack_traces_on_fatal_signal
removed in torch 2.11.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/development/python-modules/xformers/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index 323159a80690..0cf92ef3ac87 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -122,6 +122,8 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     scipy
     timm
     transformers
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     triton
   ];
 
@@ -147,7 +149,11 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     "tests/test_fwbw_overlap.py"
   ];
 
-  disabledTests =
+  disabledTests = [
+    # torch._C._set_print_stack_traces_on_fatal_signal removed in torch 2.11
+    "test_env_vars"
+  ]
+  ++
     # The following tests fail without cudaSupport
     lib.optionals (!cudaSupport) [
       # AssertionError: Torch not compiled with CUDA enabled
