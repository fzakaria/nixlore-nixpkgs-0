From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tiny-cuda-nn: fix build with CUDA 13
Date: Thu, 08 Oct 2026 07:47:14 +0000
Message-ID: <571633.patch.f793c9daafcf@nixpkgs.nixlore.dev>
In-Reply-To: <571633@nixpkgs.nixlore.dev>
References: <571633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571633/commits/f793c9daafcff80f409f0da1afd82cea4458be5d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-cuda-nn/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ti/tiny-cuda-nn/package.nix b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
index 515e1f1ec25b..dcb39102264b 100644
--- a/pkgs/by-name/ti/tiny-cuda-nn/package.nix
+++ b/pkgs/by-name/ti/tiny-cuda-nn/package.nix
@@ -65,6 +65,15 @@ backendStdenv.mkDerivation (finalAttrs: {
       --replace-fail \
         "from pkg_resources import parse_version" \
         "from packaging.version import Version as parse_version"
+  ''
+  # Fix typo in vendored cutlass, rejected by GCC >= 14 (-Wtemplate-body)
+  # https://github.com/NVlabs/tiny-cuda-nn/issues/530
+  # https://github.com/NVIDIA/cutlass/pull/1784
+  + ''
+    substituteInPlace dependencies/cutlass/include/cutlass/matrix.h \
+      --replace-fail \
+        "m.set_slice3x3(" \
+        "m.set_slice_3x3("
   '';
 
   nativeBuildInputs = [
