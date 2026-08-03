From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] faiss: 1.14.3 -> 1.15.0
Date: Mon, 03 Aug 2026 19:33:31 +0000
Message-ID: <548910.patch.65d24b65078e@nixpkgs.nixlore.dev>
In-Reply-To: <548910@nixpkgs.nixlore.dev>
References: <548910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548910/commits/65d24b65078eef8b819456579fe95eb79625629a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/facebookresearch/faiss/compare/v1.14.2...v1.15.0

Changelog:
https://github.com/facebookresearch/faiss/blob/v1.15.0/CHANGELOG.md
---
 pkgs/by-name/fa/faiss/package.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
index 6d219a8eae52..934f801fba54 100644
--- a/pkgs/by-name/fa/faiss/package.nix
+++ b/pkgs/by-name/fa/faiss/package.nix
@@ -42,7 +42,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "faiss";
-  version = "1.14.3";
+  version = "1.15.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "facebookresearch";
     repo = "faiss";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lIyb+T3tvCqfIqUJ6KtubnLWYTlOt5Cz51mZmDW+AYo=";
+    hash = "sha256-cP13HRNa17KL5ZE6if8QmoyKQBLf8ckAa0bOaioEOgE=";
   };
 
   nativeBuildInputs = [
@@ -83,6 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "FAISS_ENABLE_GPU" cudaSupport)
     (lib.cmakeBool "FAISS_ENABLE_PYTHON" pythonSupport)
     (lib.cmakeFeature "FAISS_OPT_LEVEL" optLevel)
+
+    # NOTE The `metal` command-line utility used to build the Metal kernels is not open-source.
+    # To build mlx with Metal support in Nix, you'd need to use one of the sandbox escape
+    # hatches which let you interact with a native install of Xcode, such as `composeXcodeWrapper`
+    (lib.cmakeBool "FAISS_ENABLE_METAL" false)
   ]
   ++ lib.optionals cudaSupport [
     (lib.cmakeFeature "CMAKE_CUDA_ARCHITECTURES" flags.cmakeCudaArchitecturesString)
