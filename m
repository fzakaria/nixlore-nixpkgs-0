From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/85] python3Packages.xformers: fix build on Darwin and with torch 2.11
Date: Sun, 24 May 2026 16:41:15 +0000
Message-ID: <523674.patch.d8af96a1122f@nixpkgs.nixlore.dev>
In-Reply-To: <523674@nixpkgs.nixlore.dev>
References: <523674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523674/commits/d8af96a1122f88d0ebcb5a4efba52d1f4c899ef1
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make triton test dependency Linux-only since triton is not available on
Darwin. Disable test_env_vars which uses torch._C._set_print_stack_traces_on_fatal_signal
removed in torch 2.11.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 pkgs/development/python-modules/xformers/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index 323159a80690..1c539187fd20 100644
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
 
@@ -147,7 +149,10 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     "tests/test_fwbw_overlap.py"
   ];
 
-  disabledTests =
+  disabledTests = [
+    # torch._C._set_print_stack_traces_on_fatal_signal removed in torch 2.11
+    "test_env_vars"
+  ] ++
     # The following tests fail without cudaSupport
     lib.optionals (!cudaSupport) [
       # AssertionError: Torch not compiled with CUDA enabled
