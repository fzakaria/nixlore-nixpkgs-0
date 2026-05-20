From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.pytensor: 3.1.3 -> 3.2.3
Date: Wed, 20 May 2026 22:11:07 +0000
Message-ID: <522401.patch.3d0f19c39e84@nixpkgs.nixlore.dev>
In-Reply-To: <522401@nixpkgs.nixlore.dev>
References: <522401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522401/commits/3d0f19c39e8439469b3478eb4937d4fd8b20d052
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/pymc-devs/pytensor/compare/rel-3.1.3...rel-3.2.3

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-3.2.3
---
 pkgs/development/python-modules/pytensor/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index ae154555d111..2d47f35046a8 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -33,7 +33,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytensor";
-  version = "3.1.3";
+  version = "3.2.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/pytensor/_version.py
     '';
-    hash = "sha256-9Apjyg+wmAWrK7hMSF54b1u/3TT0GGitDlyF6rQA4OY=";
+    hash = "sha256-SyBI0EZoCKl1DcM2M6Jh/VKwJTlSyLCB2v2rq/7T/u4=";
   };
 
   # DeprecationWarning: scipy.linalg: the `lwork` keyword is deprecated and no longer in use as of
@@ -179,13 +179,6 @@ buildPythonPackage (finalAttrs: {
     # Don't run the most compute-intense tests
     "tests/scan/"
     "tests/tensor/"
-
-    # The IndexedElemwise fusion is intentionally disabled on the 3.0.x line
-    # (it can trigger a RecursionError, see the comment in
-    # pytensor/tensor/rewriting/indexed_elemwise.py), but these tests still
-    # assert that the fusion produces an IndexedElemwise node. Upstream test bug.
-    "tests/link/numba/test_indexed_elemwise.py"
-    "tests/benchmarks/test_gather_fusion.py"
   ];
 
   passthru.updateScript = nix-update-script {
