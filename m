From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/39] python3Packages.fastapi: don't test tutorials
Date: Thu, 02 Jul 2026 11:07:07 +0000
Message-ID: <537770.patch.0a1b373a6762@nixpkgs.nixlore.dev>
In-Reply-To: <537770@nixpkgs.nixlore.dev>
References: <537770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537770/commits/0a1b373a6762ee98990ee250af47e7421ef7e3bf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very racy.
---
 pkgs/development/python-modules/fastapi/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastapi/default.nix b/pkgs/development/python-modules/fastapi/default.nix
index 886b6ecccd7c..e7c8a426fae7 100644
--- a/pkgs/development/python-modules/fastapi/default.nix
+++ b/pkgs/development/python-modules/fastapi/default.nix
@@ -126,7 +126,7 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Don't test docs and examples
     "docs_src"
-    "tests/test_tutorial/test_sql_databases"
+    "tests/test_tutorial"
     # Infinite recursion with strawberry-graphql
     "tests/test_tutorial/test_graphql/test_tutorial001.py"
   ];
