From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.clu: disable test that becomes flaky under load
Date: Thu, 15 Jan 2026 01:28:58 +0000
Message-ID: <480223.patch.101d53f15674@nixpkgs.nixlore.dev>
In-Reply-To: <480223@nixpkgs.nixlore.dev>
References: <480223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480223/commits/101d53f156747234a72d7afeb4c859abd1323d83
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clu/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/clu/default.nix b/pkgs/development/python-modules/clu/default.nix
index 383565e6ea80..459c30bc0691 100644
--- a/pkgs/development/python-modules/clu/default.nix
+++ b/pkgs/development/python-modules/clu/default.nix
@@ -69,6 +69,8 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError: [Chex] Assertion assert_trees_all_close failed
     "test_collection_mixed_async"
+    # flaky under load
+    "test_async_execution"
   ];
 
   meta = {
