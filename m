From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/40] python3Packages.reno: use stestrCheckHook
Date: Tue, 04 Aug 2026 21:32:02 +0000
Message-ID: <549305.patch.c017cac91a8f@nixpkgs.nixlore.dev>
In-Reply-To: <549305@nixpkgs.nixlore.dev>
References: <549305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549305/commits/c017cac91a8f9bc50dc2e5f02b293348b96751e6
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/reno/default.nix           | 41 +++++++++----------
 1 file changed, 19 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/reno/default.nix b/pkgs/development/python-modules/reno/default.nix
index d48bc50bce67..c0b9a1315577 100644
--- a/pkgs/development/python-modules/reno/default.nix
+++ b/pkgs/development/python-modules/reno/default.nix
@@ -10,9 +10,10 @@
   pyyaml,
   setuptools_80,
   sphinx,
-  stestr,
+  stestrCheckHook,
   testtools,
   testscenarios,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -42,35 +43,31 @@ buildPythonPackage (finalAttrs: {
     # Python packages
     docutils
     sphinx
-    stestr
+    stestrCheckHook
     testtools
     testscenarios
+    writableTmpDirAsHomeHook
 
     # Required programs to run all tests
     git
     gnupg
   ];
 
-  checkPhase = ''
-    runHook preCheck
-    export HOME=$(mktemp -d)
-    stestr run -e <(echo "
-      # Expects to be run from a git repository
-      reno.tests.test_cache.TestCache.test_build_cache_db
-      reno.tests.test_semver.TestSemVer.test_major_post_release
-      reno.tests.test_semver.TestSemVer.test_major_working_and_post_release
-      reno.tests.test_semver.TestSemVer.test_major_working_copy
-      reno.tests.test_semver.TestSemVer.test_minor_post_release
-      reno.tests.test_semver.TestSemVer.test_minor_working_and_post_release
-      reno.tests.test_semver.TestSemVer.test_minor_working_copy
-      reno.tests.test_semver.TestSemVer.test_patch_post_release
-      reno.tests.test_semver.TestSemVer.test_patch_working_and_post_release
-      reno.tests.test_semver.TestSemVer.test_patch_working_copy
-      reno.tests.test_semver.TestSemVer.test_same
-      reno.tests.test_semver.TestSemVer.test_same_with_note
-    ")
-    runHook postCheck
-  '';
+  disabledTests = [
+    # Expects to be run from a git repository
+    "reno.tests.test_cache.TestCache.test_build_cache_db"
+    "reno.tests.test_semver.TestSemVer.test_major_post_release"
+    "reno.tests.test_semver.TestSemVer.test_major_working_and_post_release"
+    "reno.tests.test_semver.TestSemVer.test_major_working_copy"
+    "reno.tests.test_semver.TestSemVer.test_minor_post_release"
+    "reno.tests.test_semver.TestSemVer.test_minor_working_and_post_release"
+    "reno.tests.test_semver.TestSemVer.test_minor_working_copy"
+    "reno.tests.test_semver.TestSemVer.test_patch_post_release"
+    "reno.tests.test_semver.TestSemVer.test_patch_working_and_post_release"
+    "reno.tests.test_semver.TestSemVer.test_patch_working_copy"
+    "reno.tests.test_semver.TestSemVer.test_same"
+    "reno.tests.test_semver.TestSemVer.test_same_with_note"
+  ];
 
   pythonImportsCheck = [ "reno" ];
 
