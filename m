From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/38] python3Packages.click: 8.1.8 -> 8.2.1
Date: Wed, 16 Jul 2025 21:41:47 +0000
Message-ID: <425926.patch.32828da3125f@nixpkgs.nixlore.dev>
In-Reply-To: <425926@nixpkgs.nixlore.dev>
References: <425926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425926/commits/32828da3125fde726529902dd1ee0055b44a664c
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/click/default.nix          | 46 ++++++++++++++++---
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
index ec105f1ef7d5..3844b82f90d8 100644
--- a/pkgs/development/python-modules/click/default.nix
+++ b/pkgs/development/python-modules/click/default.nix
@@ -3,8 +3,8 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  importlib-metadata,
   pytestCheckHook,
+  less,
 
   # large-rebuild downstream dependencies and applications
   flask,
@@ -17,26 +17,60 @@
 
 buildPythonPackage rec {
   pname = "click";
-  version = "8.1.8";
+  version = "8.2.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.10";
 
   src = fetchFromGitHub {
     owner = "pallets";
     repo = "click";
     tag = version;
-    hash = "sha256-pAAqf8jZbDfVZUoltwIFpov/1ys6HSYMyw3WV2qcE/M=";
+    hash = "sha256-3FfLKwpfkiGfY2+H2fQoZwLBqfPlV46xw2Bc4YEsyps=";
   };
 
   build-system = [ flit-core ];
-  dependencies = lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    less
+  ];
 
   disabledTests = [
     # test fails with filename normalization on zfs
     "test_file_surrogates"
+    # for some reason the tests fail to execute cat, even though they run with less just fine,
+    # even adding coreutils to nativeCheckInputs explicitly does not change anything
+    "test_echo_via_pager[test0-cat]"
+    "test_echo_via_pager[test0-cat ]"
+    "test_echo_via_pager[test0- cat ]"
+    "test_echo_via_pager[test1-cat]"
+    "test_echo_via_pager[test1-cat ]"
+    "test_echo_via_pager[test1- cat ]"
+    "test_echo_via_pager[test2-cat]"
+    "test_echo_via_pager[test2-cat ]"
+    "test_echo_via_pager[test2- cat ]"
+    "test_echo_via_pager[test3-cat]"
+    "test_echo_via_pager[test3-cat ]"
+    "test_echo_via_pager[test3- cat ]"
+    "test_echo_via_pager[test4-cat]"
+    "test_echo_via_pager[test4-cat ]"
+    "test_echo_via_pager[test4- cat ]"
+    "test_echo_via_pager[test5-cat]"
+    "test_echo_via_pager[test5-cat ]"
+    "test_echo_via_pager[test5- cat ]"
+    "test_echo_via_pager[test6-cat]"
+    "test_echo_via_pager[test6-cat ]"
+    "test_echo_via_pager[test6- cat ]"
+    "test_echo_via_pager[test7-cat]"
+    "test_echo_via_pager[test7-cat ]"
+    "test_echo_via_pager[test7- cat ]"
+    "test_echo_via_pager[test8-cat]"
+    "test_echo_via_pager[test8-cat ]"
+    "test_echo_via_pager[test8- cat ]"
+    "test_echo_via_pager[test9-cat]"
+    "test_echo_via_pager[test9-cat ]"
+    "test_echo_via_pager[test9- cat ]"
   ];
 
   passthru.tests = {
