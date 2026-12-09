From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uproot: 5.7.7 -> 5.7.9
Date: Wed, 09 Dec 2026 14:15:05 +0000
Message-ID: <599854.patch.35192bc33127@nixpkgs.nixlore.dev>
In-Reply-To: <599854@nixpkgs.nixlore.dev>
References: <599854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599854/commits/35192bc33127d867662fa709860093bb2fd38f84
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/scikit-hep/uproot5/compare/v5.7.7...v5.7.9

Changelog: https://github.com/scikit-hep/uproot5/releases/tag/v5.7.9
---
 .../python-modules/uproot/default.nix           | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/uproot/default.nix b/pkgs/development/python-modules/uproot/default.nix
index a675fc5b9b85..91283132db48 100644
--- a/pkgs/development/python-modules/uproot/default.nix
+++ b/pkgs/development/python-modules/uproot/default.nix
@@ -27,20 +27,25 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uproot";
-  version = "5.7.7";
+  version = "5.7.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-hep";
-    repo = "uproot5";
+    repo = "uproot";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uEFX5VRG6baA0NPubjTQLJo3zxOrc+rISiQUAKRDbjw=";
+    hash = "sha256-XxSPZ/XeogozwthHRDM4szgVIf5yf5Iqg/fopnuBnDM=";
   };
 
   # shutil.copy preserves the read-only permissions of the test files from the nix store,
   # which then cannot be opened in update mode.
   postPatch = ''
-    substituteInPlace tests/test_1687_rntuple_update.py tests/test_1690_ttree_inplace.py \
+    substituteInPlace \
+      tests/test_1687_rntuple_update.py \
+      tests/test_1690_ttree_inplace.py \
+      tests/test_1764_add_branches_jagged.py \
+      tests/test_1827_fix_writing.py \
+      tests/test_1833_cov_writing_writable.py \
       --replace-fail \
         "shutil.copy(" \
         "shutil.copyfile("
@@ -112,8 +117,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "ROOT I/O in pure Python and Numpy";
-    homepage = "https://github.com/scikit-hep/uproot5";
-    changelog = "https://github.com/scikit-hep/uproot5/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/scikit-hep/uproot";
+    changelog = "https://github.com/scikit-hep/uproot/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
   };
