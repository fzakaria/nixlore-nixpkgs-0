From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/22] python312Packages.langgraph-checkpoint: 2.1.1 -> 2.1.2
Date: Wed, 15 Oct 2025 18:28:44 +0000
Message-ID: <452333.patch.4abe18bd0e00@nixpkgs.nixlore.dev>
In-Reply-To: <452333@nixpkgs.nixlore.dev>
References: <452333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452333/commits/4abe18bd0e00868f5015a90c64e08618b16f1f20
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langgraph-checkpoint/default.nix               | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-checkpoint/default.nix b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
index d3b4ffb58c63..a8968af23e09 100644
--- a/pkgs/development/python-modules/langgraph-checkpoint/default.nix
+++ b/pkgs/development/python-modules/langgraph-checkpoint/default.nix
@@ -18,6 +18,7 @@
   pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
+  redis,
 
   # passthru
   gitUpdater,
@@ -25,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "langgraph-checkpoint";
-  version = "2.1.1";
+  version = "2.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "checkpoint==${version}";
-    hash = "sha256-UY3AChShKfOrtOQzOm5vi3Yy3rlBc+TAje9L2L6My/U=";
+    hash = "sha256-91q+U1KfE5eXm6jAd1PNZzZZgpTyNCaF1YVoHYwOrRA=";
   };
 
   sourceRoot = "${src.name}/libs/checkpoint";
@@ -55,6 +56,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-mock
     pytestCheckHook
+    redis
   ];
 
   disabledTests = [
@@ -63,6 +65,14 @@ buildPythonPackage rec {
     "test_embed_with_path"
   ];
 
+  disabledTestPaths = [
+    # psycopg.errors.FeatureNotSupported: extension "vector" is not available
+    "tests/test_store.py::test_non_ascii[vector-cosine]"
+    "tests/test_store.py::test_non_ascii[vector-inner_product]"
+    "tests/test_store.py::test_non_ascii[halfvec-cosine]"
+    "tests/test_store.py::test_non_ascii[halfvec-inner_product]"
+  ];
+
   passthru = {
     # python updater script sets the wrong tag
     skipBulkUpdate = true;
