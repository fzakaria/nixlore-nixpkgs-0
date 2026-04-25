From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.unsloth-zoo: make triton and cut-cross-entropy Linux-only
Date: Sat, 25 Apr 2026 22:32:35 +0000
Message-ID: <513504.patch.71020efb9ac7@nixpkgs.nixlore.dev>
In-Reply-To: <513504@nixpkgs.nixlore.dev>
References: <513504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513504/commits/71020efb9ac79426ed6b3370002f57411987a32c
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both triton and cut-cross-entropy require Linux (triton is GPU-only).
Make them conditional dependencies and remove them from wheel metadata
on non-Linux platforms so unsloth-zoo (and unsloth) can build on Darwin.

Co-Authored-By: Claude Opus 4.6 (1M context) <noreply@anthropic.com>
---
 .../python-modules/unsloth-zoo/default.nix           | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth-zoo/default.nix b/pkgs/development/python-modules/unsloth-zoo/default.nix
index 016b7b155ff3..f8d079654ca3 100644
--- a/pkgs/development/python-modules/unsloth-zoo/default.nix
+++ b/pkgs/development/python-modules/unsloth-zoo/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
 
@@ -65,6 +66,11 @@ buildPythonPackage (finalAttrs: {
     "transformers"
   ];
 
+  pythonRemoveDeps = lib.optionals (!stdenv.hostPlatform.isLinux) [
+    "cut_cross_entropy"
+    "triton"
+  ];
+
   patches = [
     # Avoid circular dependency in Nix, since `unsloth` depends on `unsloth-zoo`.
     ./dont-require-unsloth.patch
@@ -77,7 +83,6 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     accelerate
-    cut-cross-entropy
     datasets
     filelock
     hf-transfer
@@ -93,12 +98,15 @@ buildPythonPackage (finalAttrs: {
     sentencepiece
     torch
     torchao
-    triton
     tqdm
     transformers
     trl
     tyro
     typing-extensions
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    cut-cross-entropy
+    triton
   ];
 
   # No tests
