From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx-lm: enable on linux
Date: Tue, 13 Jan 2026 23:01:52 +0000
Message-ID: <479853.patch.6fdb06f1eda4@nixpkgs.nixlore.dev>
In-Reply-To: <479853@nixpkgs.nixlore.dev>
References: <479853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479853/commits/6fdb06f1eda4ec607fa26659bc3c47e6b980d048
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx-lm/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
index b94e090f8063..1143ebebd08f 100644
--- a/pkgs/development/python-modules/mlx-lm/default.nix
+++ b/pkgs/development/python-modules/mlx-lm/default.nix
@@ -62,13 +62,11 @@ buildPythonPackage (finalAttrs: {
     # Requires network access to huggingface.co
     "tests/test_datsets.py"
     "tests/test_generate.py"
+    "tests/test_prompt_cache.py::TestPromptCache"
     "tests/test_server.py"
     "tests/test_tokenizers.py"
     "tests/test_utils.py::TestUtils::test_convert"
     "tests/test_utils.py::TestUtils::test_load"
-    "tests/test_prompt_cache.py::TestPromptCache::test_cache_to_quantized"
-    "tests/test_prompt_cache.py::TestPromptCache::test_cache_with_generate"
-    "tests/test_prompt_cache.py::TestPromptCache::test_trim_cache_with_generate"
 
     # RuntimeError: [metal_kernel] No GPU back-end.
     "tests/test_losses.py"
@@ -84,8 +82,5 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/ml-explore/mlx-lm";
     changelog = "https://github.com/ml-explore/mlx-lm/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    platforms = [
-      "aarch64-darwin"
-    ];
   };
 })
