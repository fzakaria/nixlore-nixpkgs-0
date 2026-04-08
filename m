From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.lightgbm: fix cuda build
Date: Wed, 08 Apr 2026 15:27:38 +0000
Message-ID: <507972.patch.110560761854@nixpkgs.nixlore.dev>
In-Reply-To: <507972@nixpkgs.nixlore.dev>
References: <507972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507972/commits/11056076185446fe8d8e563104ffa70827250215
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvcc needs `-std=c++14` to successfully compile.
---
 pkgs/development/python-modules/lightgbm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/lightgbm/default.nix b/pkgs/development/python-modules/lightgbm/default.nix
index 46016b92469e..ca051551f394 100644
--- a/pkgs/development/python-modules/lightgbm/default.nix
+++ b/pkgs/development/python-modules/lightgbm/default.nix
@@ -93,6 +93,10 @@ buildPythonPackage rec {
     # Set in pyproject.toml for `cmake.args` in `[tool.scikit-build]`,
     # but not set by our hooks.
     (lib.cmakeBool "__BUILD_FOR_PYTHON" true)
+  ]
+  ++ lib.optionals cudaSupport [
+    # build fails otherwise
+    (lib.cmakeFeature "CMAKE_CUDA_STANDARD" "14")
   ];
 
   optional-dependencies = {
