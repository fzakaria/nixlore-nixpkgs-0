From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.torch: don't use vendored ONNX
Date: Sat, 12 Sep 2026 22:41:52 +0000
Message-ID: <562708.patch.84901dfb4080@nixpkgs.nixlore.dev>
In-Reply-To: <562708@nixpkgs.nixlore.dev>
References: <562708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562708/commits/84901dfb4080b567c0f17a15e3d1045ab45e071d
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index acf1f8d4f5af..da33dd74d574 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -481,6 +481,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     USE_CCACHE = setBool false;
 
     BUILD_CUSTOM_PROTOBUF = setBool false;
+    USE_SYSTEM_ONNX = setBool true;
 
     # Set the correct Python library path, broken since
     # https://github.com/pytorch/pytorch/commit/3d617333e
@@ -594,6 +595,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
 
     # explicitly use pkgsHostTarget because we don't want to use python3Packages.protobuf
     pkgsHostTarget.protobuf
+    pkgsHostTarget.onnx
   ]
   # Including openmp leads to two copies being used on ARM, which segfaults.
   # https://github.com/pytorch/pytorch/issues/149201#issuecomment-2776842320
