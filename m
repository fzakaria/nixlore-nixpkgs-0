From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mlx: switch to finalAttrs pattern
Date: Sun, 11 Jan 2026 13:32:56 +0000
Message-ID: <479031.patch.39c514478819@nixpkgs.nixlore.dev>
In-Reply-To: <479031@nixpkgs.nixlore.dev>
References: <479031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479031/commits/39c514478819d80962baf8ea26f6cfac6cc2d126
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index fb83c57519ec..95692d73e160 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -38,7 +38,7 @@ let
   };
 
 in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mlx";
   version = "0.30.1";
   pyproject = true;
@@ -46,7 +46,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ml-explore";
     repo = "mlx";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-Vt0RH+70VBwUjXSfPTsNdRS3g0ookJHhzf2kvgEtgH8=";
   };
 
@@ -128,11 +128,11 @@ buildPythonPackage rec {
           nativeBuildInputs = [ python ];
         }
         ''
-          cp ${src}/examples/python/logistic_regression.py .
+          cp ${finalAttrs.src}/examples/python/logistic_regression.py .
           ${python.interpreter} logistic_regression.py
           rm logistic_regression.py
 
-          cp ${src}/examples/python/linear_regression.py .
+          cp ${finalAttrs.src}/examples/python/linear_regression.py .
           ${python.interpreter} linear_regression.py
           rm linear_regression.py
 
@@ -143,7 +143,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/ml-explore/mlx";
     description = "Array framework for Apple silicon";
-    changelog = "https://github.com/ml-explore/mlx/releases/tag/${src.tag}";
+    changelog = "https://github.com/ml-explore/mlx/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     platforms = [ "aarch64-darwin" ];
     maintainers = with lib.maintainers; [
@@ -153,4 +153,4 @@ buildPythonPackage rec {
       viraptor
     ];
   };
-}
+})
