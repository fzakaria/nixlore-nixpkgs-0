From: "Maxime Brunet" <max@brnt.mx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xformers: fix Darwin build with CPU backend
Date: Wed, 26 Aug 2026 15:30:21 +0000
Message-ID: <556762.patch.4957deb9867a@nixpkgs.nixlore.dev>
In-Reply-To: <556762@nixpkgs.nixlore.dev>
References: <556762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556762/commits/4957deb9867a5f1482e31d130f55194f91496202
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xformers/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/xformers/default.nix b/pkgs/development/python-modules/xformers/default.nix
index 14d73d597c11..87f624dc0806 100644
--- a/pkgs/development/python-modules/xformers/default.nix
+++ b/pkgs/development/python-modules/xformers/default.nix
@@ -122,6 +122,8 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     scipy
     timm
     transformers
+  ]
+  ++ lib.optionals cudaSupport [
     triton
   ];
 
@@ -145,6 +147,10 @@ buildPythonPackage.override { stdenv = effectiveStdenv; } (finalAttrs: {
     # Those tests require access to the GPU and should be tagged accordingly:
     # https://github.com/facebookresearch/xformers/pull/1385
     "tests/test_fwbw_overlap.py"
+  ]
+  ++ lib.optionals (!cudaSupport) [
+    # AttributeError: module 'torch._C' has no attribute '_set_print_stack_traces'
+    "tests/test_multiprocessing_utils.py"
   ];
 
   disabledTests =
