From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python3Packages.torch: don't use vendored protobuf
Date: Sat, 12 Sep 2026 22:41:51 +0000
Message-ID: <562708.patch.e0936ce3baa2@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/e0936ce3baa223a02ae2770ef7188e96b29aaf36
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 32b2dcbbfdc9..acf1f8d4f5af 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -54,6 +54,7 @@
   openssl,
   numactl,
   llvmPackages,
+  pkgsHostTarget,
 
   # dependencies
   filelock,
@@ -479,6 +480,8 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # Can't use ccache in the sandbox
     USE_CCACHE = setBool false;
 
+    BUILD_CUSTOM_PROTOBUF = setBool false;
+
     # Set the correct Python library path, broken since
     # https://github.com/pytorch/pytorch/commit/3d617333e
     PYTHON_LIB_REL_PATH = "${placeholder "out"}/${python.sitePackages}";
@@ -588,6 +591,9 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   buildInputs = [
     blas
     blas.provider
+
+    # explicitly use pkgsHostTarget because we don't want to use python3Packages.protobuf
+    pkgsHostTarget.protobuf
   ]
   # Including openmp leads to two copies being used on ARM, which segfaults.
   # https://github.com/pytorch/pytorch/issues/149201#issuecomment-2776842320
