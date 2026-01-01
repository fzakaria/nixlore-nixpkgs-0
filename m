From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/53] python3Packages.langchain-tests: 1.1.1 -> 1.1.2
Date: Thu, 01 Jan 2026 17:54:33 +0000
Message-ID: <475972.patch.da85284d0c2c@nixpkgs.nixlore.dev>
In-Reply-To: <475972@nixpkgs.nixlore.dev>
References: <475972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475972/commits/da85284d0c2c06c1d7734e64c306bb5b35ac02d3
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHANGELOG: https://github.com/langchain-ai/langchain/releases/tag/langchain-tests%3D%3D1.1.2
DIFF: https://github.com/langchain-ai/langchain/compare/langchain-tests%3D%3D1.1.1...langchain-tests%3D%3D1.1.2
(cherry picked from commit 25b291a43b682345fa11b1fb448ca449aa0d22fd)
---
 .../python-modules/langchain-tests/default.nix           | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-tests/default.nix b/pkgs/development/python-modules/langchain-tests/default.nix
index 01a7733d746f..526ca96776a3 100644
--- a/pkgs/development/python-modules/langchain-tests/default.nix
+++ b/pkgs/development/python-modules/langchain-tests/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-tests";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-tests==${version}";
-    hash = "sha256-WJITm+8XIqezr/2U8HpE0J4hYdzg2Z6tw8b5s6SF6m0=";
+    hash = "sha256-g5s7zL4l/kIUoIu7/3+Ve3SXW3O9tj8f2N3bZ0gbBts=";
   };
 
   sourceRoot = "${src.name}/libs/standard-tests";
@@ -73,11 +73,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # Prone to failure when langchain-core is newer than the tests
-    "test_serdes"
-  ];
-
   passthru = {
     # python updater script sets the wrong tag
     skipBulkUpdate = true;
