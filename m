From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/22] python3Packages.langchain: disable tests that require langsmith API access
Date: Wed, 15 Oct 2025 18:28:49 +0000
Message-ID: <452333.patch.600116e80c96@nixpkgs.nixlore.dev>
In-Reply-To: <452333@nixpkgs.nixlore.dev>
References: <452333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452333/commits/600116e80c962d1b6c2c646a90033d2ef747e19c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index e70c99e93005..48c92f92bae5 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -131,6 +131,9 @@ buildPythonPackage rec {
     # AssertionError: (failed string match due to terminal control chars in output)
     # https://github.com/langchain-ai/langchain/issues/32150
     "test_filecallback"
+    # Requires access to langchain api
+    "test_deduplication"
+    "test_indexing_force_update"
   ];
 
   disabledTestPaths = [
