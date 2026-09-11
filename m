From: "Anund" <anundm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.torch: patchShebangs ROCm ck add_make_kernel_pt.sh
Date: Fri, 11 Sep 2026 16:14:01 +0000
Message-ID: <562330.patch.6e10cd8ad30e@nixpkgs.nixlore.dev>
In-Reply-To: <562330@nixpkgs.nixlore.dev>
References: <562330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562330/commits/6e10cd8ad30e6f6edcac0b8d1c60680e651b6821
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torch/source/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index 13a39f523951..7e0288829d1b 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -391,6 +391,7 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
   + lib.optionalString rocmSupport ''
     substituteInPlace third_party/kineto/libkineto/CMakeLists.txt \
       --replace-fail "\''$ENV{ROCM_SOURCE_DIR}" "${rocmtoolkit_joined}"
+    patchShebangs aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh
   ''
   # When possible, composable kernel as dependency, rather than built-in third-party
   + lib.optionalString (rocmSupport && !vendorComposableKernel) ''
