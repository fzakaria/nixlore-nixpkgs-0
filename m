From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.torch: don't use vendored cpuinfo
Date: Sat, 12 Sep 2026 22:41:53 +0000
Message-ID: <562708.patch.17f4834e54c7@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/17f4834e54c774f3e8c6ccd5891e44f58e570049
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index da33dd74d574..7b17e8752b28 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -54,6 +54,7 @@
   openssl,
   numactl,
   llvmPackages,
+  cpuinfo,
   pkgsHostTarget,
 
   # dependencies
@@ -482,6 +483,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
     BUILD_CUSTOM_PROTOBUF = setBool false;
     USE_SYSTEM_ONNX = setBool true;
+    USE_SYSTEM_CPUINFO = setBool true;
 
     # Set the correct Python library path, broken since
     # https://github.com/pytorch/pytorch/commit/3d617333e
@@ -596,6 +598,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     # explicitly use pkgsHostTarget because we don't want to use python3Packages.protobuf
     pkgsHostTarget.protobuf
     pkgsHostTarget.onnx
+    cpuinfo
   ]
   # Including openmp leads to two copies being used on ARM, which segfaults.
   # https://github.com/pytorch/pytorch/issues/149201#issuecomment-2776842320
