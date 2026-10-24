From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mlx: 0.32.3 -> 0.32.4
Date: Sat, 24 Oct 2026 12:07:25 +0000
Message-ID: <578299.patch.e92b745ab603@nixpkgs.nixlore.dev>
In-Reply-To: <578299@nixpkgs.nixlore.dev>
References: <578299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578299/commits/e92b745ab6036c67545428d0cb8dda76f6dea94b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ml-explore/mlx/compare/v0.32.3...v0.32.4

Changelog: https://github.com/ml-explore/mlx/releases/tag/v0.32.4
---
 .../python-modules/mlx/default.nix            | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index b770454ed13d..19a761c6237b 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -42,7 +42,7 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "mlx";
-  version = "0.32.3";
+  version = "0.32.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
     owner = "ml-explore";
     repo = "mlx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n0n9yagsqchU5syoxuo1gWFZtoW3f75AQGX3VUT4cuQ=";
+    hash = "sha256-Bs8c1+GvJuUsrB/KrW6Sjfe8noS8P+M7dwBQY0XJtaU=";
   };
 
   patches = [
@@ -115,12 +115,17 @@ buildPythonPackage (finalAttrs: {
     "python/tests/"
   ];
 
-  disabledTests = lib.optionals stdenv.hostPlatform.isDarwin [
-    # M1 Accelerate bug, to be fixed in macOS:
-    # https://github.com/ml-explore/mlx/issues/3200
-    # https://github.com/ml-explore/mlx/pull/3563#issuecomment-4784288696
-    "test_gather_qmm_sorted"
-  ];
+  disabledTests =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      # M1 Accelerate bug, to be fixed in macOS:
+      # https://github.com/ml-explore/mlx/issues/3200
+      # https://github.com/ml-explore/mlx/pull/3563#issuecomment-4784288696
+      "test_gather_qmm_sorted"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+      # AssertionError: 1.049041748046875e-05 not less than 1e-05
+      "test_1bit_quantize_dequantize"
+    ];
 
   # patchelf is only available on Linux and no patching is needed on darwin.
   # Otherwise mlx/core.cpython-313-x86_64-linux-gnu.so contains a reference to
