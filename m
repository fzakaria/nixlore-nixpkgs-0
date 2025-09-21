From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.inotify: unstable-2020-08-27 -> 0.2.12
Date: Sun, 21 Sep 2025 00:11:22 +0000
Message-ID: <444807.patch.3c49875cc6a1@nixpkgs.nixlore.dev>
In-Reply-To: <444807@nixpkgs.nixlore.dev>
References: <444807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444807/commits/3c49875cc6a10d2a238fdb6a21b36fe939c33ac8
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dsoprea/PyInotify/compare/f77596ae965e47124f38d7bd6587365924dcd8f7..0.2.12
---
 .../python-modules/inotify/default.nix        | 36 +++++++++----------
 1 file changed, 16 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/inotify/default.nix b/pkgs/development/python-modules/inotify/default.nix
index b5e3fd5acff8..ae87d35f47aa 100644
--- a/pkgs/development/python-modules/inotify/default.nix
+++ b/pkgs/development/python-modules/inotify/default.nix
@@ -2,38 +2,34 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pytestCheckHook,
+
+  build,
   setuptools,
+
+  nose2,
+  pytestCheckHook,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "inotify";
-  version = "unstable-2020-08-27";
+  version = "0.2.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dsoprea";
     repo = "PyInotify";
-    rev = "f77596ae965e47124f38d7bd6587365924dcd8f7";
-    hash = "sha256-X0gu4s1R/Kg+tmf6s8SdZBab2HisJl4FxfdwKktubVc=";
+    tag = version;
+    hash = "sha256-x6wvrwLDH/9UMTsAIHwCKR5Avv1givlJFFeBM//FOdg=";
   };
 
-  postPatch = ''
-    # Needed because assertEquals was removed in python 3.12
-    substituteInPlace tests/test_inotify.py \
-      --replace-fail "assertEquals" "assertEqual" \
-  '';
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
+  build-system = [
+    build
+    setuptools
+  ];
 
-  # Disable these tests as they're flaky.
-  # The returned list can be in a different order, which causes the tests to fail.
-  disabledTests = [
-    "test__automatic_new_watches_on_new_paths"
-    "test__cycle"
-    "test__renames"
+  nativeCheckInputs = [
+    nose2
+    pytestCheckHook
   ];
 
   meta = {
