From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/31] python3Packages.langchain-chroma: 0.2.6 -> 1.0.0
Date: Thu, 23 Oct 2025 21:30:13 +0000
Message-ID: <455030.patch.9d94f32df3b8@nixpkgs.nixlore.dev>
In-Reply-To: <455030@nixpkgs.nixlore.dev>
References: <455030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455030/commits/9d94f32df3b894458379d17e719581761bdf48d6
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-chroma/001-async-test.patch         | 13 -------------
 .../python-modules/langchain-chroma/default.nix   | 15 ++++-----------
 2 files changed, 4 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/development/python-modules/langchain-chroma/001-async-test.patch

diff --git a/pkgs/development/python-modules/langchain-chroma/001-async-test.patch b/pkgs/development/python-modules/langchain-chroma/001-async-test.patch
deleted file mode 100644
index 178fd37199f8..000000000000
--- a/pkgs/development/python-modules/langchain-chroma/001-async-test.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/libs/partners/chroma/tests/integration_tests/test_vectorstores.py b/libs/partners/chroma/tests/integration_tests/test_vectorstores.py
-index 382b24cb5..f99a34112 100644
---- a/tests/integration_tests/test_vectorstores.py
-+++ b/tests/integration_tests/test_vectorstores.py
-@@ -36,7 +36,7 @@ def test_chroma() -> None:
- 
-     assert output == [Document(page_content="foo")]
- 
--
-+@pytest.mark.asyncio
- async def test_chroma_async() -> None:
-     """Test end to end construction and search."""
-     texts = ["foo", "bar", "baz"]
diff --git a/pkgs/development/python-modules/langchain-chroma/default.nix b/pkgs/development/python-modules/langchain-chroma/default.nix
index e412b4e02738..d8ff4c47f065 100644
--- a/pkgs/development/python-modules/langchain-chroma/default.nix
+++ b/pkgs/development/python-modules/langchain-chroma/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build-system
-  pdm-backend,
+  hatchling,
 
   # dependencies
   chromadb,
@@ -22,21 +22,19 @@
 
 buildPythonPackage rec {
   pname = "langchain-chroma";
-  version = "0.2.6";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-chroma==${version}";
-    hash = "sha256-HxoxxOgiDC/rf4hCA6uQBPmK11/fqddc5d4nMpIFxEw=";
+    hash = "sha256-fKFcl4NiNaypJGoV8bDrH7MwnsXNtnm7Hkxp/+SLc2c=";
   };
 
   sourceRoot = "${src.name}/libs/partners/chroma";
 
-  patches = [ ./001-async-test.patch ];
-
-  build-system = [ pdm-backend ];
+  build-system = [ hatchling ];
 
   pythonRelaxDeps = [
     # Each component release requests the exact latest core.
@@ -59,11 +57,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # Bad integration test, not used or vetted by the langchain team
-    "test_chroma_update_document"
-  ];
-
   passthru = {
     # python updater script sets the wrong tag
     skipBulkUpdate = true;
