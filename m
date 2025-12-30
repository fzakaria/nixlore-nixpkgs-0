From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.mlx-vlm: 0.3.3 -> 0.3.9
Date: Tue, 30 Dec 2025 00:33:20 +0000
Message-ID: <475186.patch.57b0d543a25d@nixpkgs.nixlore.dev>
In-Reply-To: <475186@nixpkgs.nixlore.dev>
References: <475186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475186/commits/57b0d543a25d170372c01c97f7d374b72f1182f2
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Blaizzy/mlx-vlm/compare/v0.3.3...v0.3.9

Changelog: https://github.com/Blaizzy/mlx-vlm/releases/tag/v0.3.9
---
 pkgs/development/python-modules/mlx-vlm/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mlx-vlm/default.nix b/pkgs/development/python-modules/mlx-vlm/default.nix
index bcbebf882df4..9a5f6d6bc133 100644
--- a/pkgs/development/python-modules/mlx-vlm/default.nix
+++ b/pkgs/development/python-modules/mlx-vlm/default.nix
@@ -15,7 +15,6 @@
   opencv-python,
   pillow,
   requests,
-  scipy,
   soundfile,
   tqdm,
   transformers,
@@ -29,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "mlx-vlm";
-  version = "0.3.3";
+  version = "0.3.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Blaizzy";
     repo = "mlx-vlm";
     tag = "v${version}";
-    hash = "sha256-KhppKqIJPmtjgSXSC3n5HTMm3fDUJaoYJEiGfQ5vGNQ=";
+    hash = "sha256-L+llrfFo4C++JZ3GjpZi16wMZNXtKrYh3pxhZ5N1n/4=";
   };
 
   build-system = [
@@ -55,7 +54,6 @@ buildPythonPackage rec {
     opencv-python
     pillow
     requests
-    scipy
     soundfile
     tqdm
     transformers
@@ -76,6 +74,7 @@ buildPythonPackage rec {
     "test_multi_modality"
 
     # RuntimeError: [metal_kernel] No GPU back-end
+    "test_glm4v"
     "test_glm4v_moe"
     "test_kimi_vl"
   ];
@@ -92,8 +91,11 @@ buildPythonPackage rec {
   meta = {
     description = "Inference and fine-tuning of Vision Language Models (VLMs) on your Mac using MLX";
     homepage = "https://github.com/Blaizzy/mlx-vlm";
-    changelog = "https://github.com/Blaizzy/mlx-vlm/releases/tag/v${version}";
+    changelog = "https://github.com/Blaizzy/mlx-vlm/releases/tag/${src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
+    platforms = [
+      "aarch64-darwin"
+    ];
   };
 }
