From: "Maevi" <me@maevi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] subunit: 1.4.5 -> 1.4.6
Date: Wed, 27 May 2026 22:39:52 +0000
Message-ID: <525049.patch.4f1742f1bdb7@nixpkgs.nixlore.dev>
In-Reply-To: <525049@nixpkgs.nixlore.dev>
References: <525049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525049/commits/4f1742f1bdb769400274a6da41d19c6697b7216b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9f677545c91d129167101cd48c0f28b5954c1671)
---
 pkgs/by-name/su/subunit/package.nix                 |  4 ++--
 pkgs/development/python-modules/subunit/default.nix | 10 ++++++----
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/su/subunit/package.nix b/pkgs/by-name/su/subunit/package.nix
index 4d5a762858e1..73c6735484e3 100644
--- a/pkgs/by-name/su/subunit/package.nix
+++ b/pkgs/by-name/su/subunit/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "subunit";
-  version = "1.4.5";
+  version = "1.4.6";
 
   src = fetchFromGitHub {
     owner = "testing-cabal";
     repo = "subunit";
     tag = finalAttrs.version;
-    hash = "sha256-yM5mlYV7KyPRzPhnbDYBFLn4uiwxFFEotX2r6KcKAwA=";
+    hash = "sha256-vV/mmVruUH2siyOZOYiEQhjFgQ+xyS1EEbx5SS3Y5tA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
index 5c72895951c4..810b053d2b00 100644
--- a/pkgs/development/python-modules/subunit/default.nix
+++ b/pkgs/development/python-modules/subunit/default.nix
@@ -11,6 +11,7 @@
   hypothesis,
   iso8601,
   pytestCheckHook,
+  pyyaml,
   setuptools,
   testscenarios,
   testtools,
@@ -50,14 +51,15 @@ buildPythonPackage {
     hypothesis
     fixtures
     pytestCheckHook
+    pyyaml
   ];
 
-  enabledTestPaths = [ "python/subunit" ];
+  enabledTestPaths = [ "python/tests" ];
 
   disabledTestPaths = [
     # these tests require testtools and don't work with pytest
-    "python/subunit/tests/test_output_filter.py"
-    "python/subunit/tests/test_test_protocol.py"
-    "python/subunit/tests/test_test_protocol2.py"
+    "python/tests/test_output_filter.py"
+    "python/tests/test_test_protocol.py"
+    "python/tests/test_test_protocol2.py"
   ];
 }
