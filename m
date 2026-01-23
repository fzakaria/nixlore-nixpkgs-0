From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] python3Packages.font-v: migrate to by-name
Date: Fri, 23 Jan 2026 01:28:49 +0000
Message-ID: <482889.patch.ff574b84436d@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/ff574b84436d56082ede71cde587d28e7d4a8dfb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-v/package.nix            |  5 ++
 pkgs/by-name/fo/font-v/unwrapped.nix          | 54 +++++++++++++++++++
 .../python-modules/font-v/default.nix         | 54 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 60 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/fo/font-v/package.nix
 create mode 100644 pkgs/by-name/fo/font-v/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/font-v/default.nix

diff --git a/pkgs/by-name/fo/font-v/package.nix b/pkgs/by-name/fo/font-v/package.nix
new file mode 100644
index 000000000000..f22f39dd5327
--- /dev/null
+++ b/pkgs/by-name/fo/font-v/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.font-v
diff --git a/pkgs/by-name/fo/font-v/unwrapped.nix b/pkgs/by-name/fo/font-v/unwrapped.nix
new file mode 100644
index 000000000000..fe71c42d2996
--- /dev/null
+++ b/pkgs/by-name/fo/font-v/unwrapped.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fonttools,
+  gitMinimal,
+  gitpython,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "font-v";
+  version = "2.1.0";
+  format = "setuptools";
+
+  # PyPI source tarballs omit tests, fetch from Github instead
+  src = fetchFromGitHub {
+    owner = "source-foundry";
+    repo = "font-v";
+    rev = "v${version}";
+    hash = "sha256-ceASyYcNul5aWPAPGajCQrqsQ3bN1sE+nMbCbj7f35w=";
+  };
+
+  propagatedBuildInputs = [
+    fonttools
+    gitpython
+  ];
+
+  nativeCheckInputs = [
+    gitMinimal
+    pytestCheckHook
+  ];
+  preCheck = ''
+    # Many tests assume they are running from a git checkout, although they
+    # don't care which one. Create a dummy git repo to satisfy the tests:
+    git init -b main
+    git config user.email test@example.invalid
+    git config user.name Test
+    git commit --allow-empty --message 'Dummy commit for tests'
+  '';
+  disabledTests = [
+    # These tests assume they are actually running from a font-v git checkout,
+    # so just skip them:
+    "test_utilities_get_gitrootpath_function"
+  ];
+
+  meta = {
+    description = "Python utility for manipulating font version headers";
+    mainProgram = "font-v";
+    homepage = "https://github.com/source-foundry/font-v";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ danc86 ];
+  };
+}
diff --git a/pkgs/development/python-modules/font-v/default.nix b/pkgs/development/python-modules/font-v/default.nix
deleted file mode 100644
index fe71c42d2996..000000000000
--- a/pkgs/development/python-modules/font-v/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fonttools,
-  gitMinimal,
-  gitpython,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "font-v";
-  version = "2.1.0";
-  format = "setuptools";
-
-  # PyPI source tarballs omit tests, fetch from Github instead
-  src = fetchFromGitHub {
-    owner = "source-foundry";
-    repo = "font-v";
-    rev = "v${version}";
-    hash = "sha256-ceASyYcNul5aWPAPGajCQrqsQ3bN1sE+nMbCbj7f35w=";
-  };
-
-  propagatedBuildInputs = [
-    fonttools
-    gitpython
-  ];
-
-  nativeCheckInputs = [
-    gitMinimal
-    pytestCheckHook
-  ];
-  preCheck = ''
-    # Many tests assume they are running from a git checkout, although they
-    # don't care which one. Create a dummy git repo to satisfy the tests:
-    git init -b main
-    git config user.email test@example.invalid
-    git config user.name Test
-    git commit --allow-empty --message 'Dummy commit for tests'
-  '';
-  disabledTests = [
-    # These tests assume they are actually running from a font-v git checkout,
-    # so just skip them:
-    "test_utilities_get_gitrootpath_function"
-  ];
-
-  meta = {
-    description = "Python utility for manipulating font version headers";
-    mainProgram = "font-v";
-    homepage = "https://github.com/source-foundry/font-v";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ danc86 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b975047b43d2..f2a0f0e0a4f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -991,8 +991,6 @@ with pkgs;
     enableWsi = true;
   };
 
-  font-v = with python3Packages; toPythonApplication font-v;
-
   fontbakery = with python3Packages; toPythonApplication fontbakery;
 
   genealogos-api = genealogos-cli.override {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 04c6b466e1ce..558cde246b42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5819,7 +5819,7 @@ self: super: with self; {
 
   folium = callPackage ../development/python-modules/folium { };
 
-  font-v = callPackage ../development/python-modules/font-v { };
+  font-v = callPackage ../by-name/fo/font-v/unwrapped.nix { };
 
   fontawesomefree = callPackage ../development/python-modules/fontawesomefree { };
 
