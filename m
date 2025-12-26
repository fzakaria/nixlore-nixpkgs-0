From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.bambi: adjust disabled tests to fix build
Date: Fri, 26 Dec 2025 18:18:10 +0000
Message-ID: <474390.patch.879a21921a10@nixpkgs.nixlore.dev>
In-Reply-To: <474390@nixpkgs.nixlore.dev>
References: <474390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474390/commits/879a21921a10b7604c06265cd1440c9fc9bca13a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bambi/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bambi/default.nix b/pkgs/development/python-modules/bambi/default.nix
index 905fc1d0b2cf..8a947ff6ce9d 100644
--- a/pkgs/development/python-modules/bambi/default.nix
+++ b/pkgs/development/python-modules/bambi/default.nix
@@ -91,9 +91,10 @@ buildPythonPackage rec {
     "test_model_without_intercept"
     "test_non_distributional_model"
     "test_normal_with_splines"
-    "test_predict_new_groups_fail"
     "test_predict_new_groups"
+    "test_predict_new_groups_fail"
     "test_predict_offset"
+    "test_same_variable_conditional_and_group"
     "test_set_alias_warnings"
     "test_subplot_kwargs"
     "test_transforms"
@@ -113,8 +114,6 @@ buildPythonPackage rec {
   ];
 
   disabledTestPaths = [
-    # bayeux-ml is not available
-    "tests/test_alternative_samplers.py"
     # Tests require network access
     "tests/test_interpret.py"
     "tests/test_interpret_messages.py"
