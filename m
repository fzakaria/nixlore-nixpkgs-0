From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] python3Packages.bump2version: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:43 +0000
Message-ID: <482889.patch.0b385552ba87@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/0b385552ba8705eaed1515c81e52e2678c9c4381
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bump2version/package.nix      |  5 ++
 pkgs/by-name/bu/bump2version/unwrapped.nix    | 49 +++++++++++++++++++
 .../python-modules/bump2version/default.nix   | 49 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 55 insertions(+), 52 deletions(-)
 create mode 100644 pkgs/by-name/bu/bump2version/package.nix
 create mode 100644 pkgs/by-name/bu/bump2version/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/bump2version/default.nix

diff --git a/pkgs/by-name/bu/bump2version/package.nix b/pkgs/by-name/bu/bump2version/package.nix
new file mode 100644
index 000000000000..2d90ad21646f
--- /dev/null
+++ b/pkgs/by-name/bu/bump2version/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.bump2version
diff --git a/pkgs/by-name/bu/bump2version/unwrapped.nix b/pkgs/by-name/bu/bump2version/unwrapped.nix
new file mode 100644
index 000000000000..08938e6d63c9
--- /dev/null
+++ b/pkgs/by-name/bu/bump2version/unwrapped.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  testfixtures,
+}:
+
+buildPythonPackage rec {
+  pname = "bump2version";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "c4urself";
+    repo = "bump2version";
+    tag = "v${version}";
+    sha256 = "sha256-j6HKi3jTwSgGBrA8PCJJNg+yQqRMo1aqaLgPGf4KAKU=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    testfixtures
+  ];
+
+  disabledTests = [
+    # X's in pytest are git tests which won't run in sandbox
+    "usage_string_fork"
+    "test_usage_string"
+    "test_defaults_in_usage_with_config"
+  ];
+
+  pythonImportsCheck = [ "bumpversion" ];
+
+  meta = {
+    description = "Version-bump your software with a single command";
+    longDescription = ''
+      A small command line tool to simplify releasing software by updating
+      all version strings in your source code by the correct increment.
+    '';
+    homepage = "https://github.com/c4urself/bump2version";
+    changelog = "https://github.com/c4urself/bump2version/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jefflabonte ];
+  };
+}
diff --git a/pkgs/development/python-modules/bump2version/default.nix b/pkgs/development/python-modules/bump2version/default.nix
deleted file mode 100644
index 08938e6d63c9..000000000000
--- a/pkgs/development/python-modules/bump2version/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  pytestCheckHook,
-  setuptools,
-  testfixtures,
-}:
-
-buildPythonPackage rec {
-  pname = "bump2version";
-  version = "1.0.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "c4urself";
-    repo = "bump2version";
-    tag = "v${version}";
-    sha256 = "sha256-j6HKi3jTwSgGBrA8PCJJNg+yQqRMo1aqaLgPGf4KAKU=";
-  };
-
-  build-system = [ setuptools ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    testfixtures
-  ];
-
-  disabledTests = [
-    # X's in pytest are git tests which won't run in sandbox
-    "usage_string_fork"
-    "test_usage_string"
-    "test_defaults_in_usage_with_config"
-  ];
-
-  pythonImportsCheck = [ "bumpversion" ];
-
-  meta = {
-    description = "Version-bump your software with a single command";
-    longDescription = ''
-      A small command line tool to simplify releasing software by updating
-      all version strings in your source code by the correct increment.
-    '';
-    homepage = "https://github.com/c4urself/bump2version";
-    changelog = "https://github.com/c4urself/bump2version/blob/v${version}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ jefflabonte ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f434b918426e..fe967146ddb1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1095,8 +1095,6 @@ with pkgs;
     withpcre2 = false;
   };
 
-  bump2version = with python3Packages; toPythonApplication bump2version;
-
   cgit = callPackage ../applications/version-management/cgit { };
 
   datalad = with python3Packages; toPythonApplication datalad;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09d9b7b9c65c..e2d38a572d19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2375,7 +2375,7 @@ self: super: with self; {
 
   bump-my-version = callPackage ../development/python-modules/bump-my-version { };
 
-  bump2version = callPackage ../development/python-modules/bump2version { };
+  bump2version = callPackage ../by-name/bu/bump2version/unwrapped.nix { };
 
   bumpfontversion = callPackage ../development/python-modules/bumpfontversion { };
 
