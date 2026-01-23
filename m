From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/28] python3Packages.ufolint: migrate to by-name
Date: Fri, 23 Jan 2026 01:29:01 +0000
Message-ID: <482889.patch.9effa729284e@nixpkgs.nixlore.dev>
In-Reply-To: <482889@nixpkgs.nixlore.dev>
References: <482889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482889/commits/9effa729284ec61b806eefb0f661dfbf4be12477
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uf/ufolint/package.nix           |  5 +++
 pkgs/by-name/uf/ufolint/unwrapped.nix         | 39 +++++++++++++++++++
 .../python-modules/ufolint/default.nix        | 39 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 45 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/uf/ufolint/package.nix
 create mode 100644 pkgs/by-name/uf/ufolint/unwrapped.nix
 delete mode 100644 pkgs/development/python-modules/ufolint/default.nix

diff --git a/pkgs/by-name/uf/ufolint/package.nix b/pkgs/by-name/uf/ufolint/package.nix
new file mode 100644
index 000000000000..f90f689cb1b4
--- /dev/null
+++ b/pkgs/by-name/uf/ufolint/package.nix
@@ -0,0 +1,5 @@
+{
+  python3Packages,
+}:
+
+python3Packages.toPythonApplication python3Packages.ufolint
diff --git a/pkgs/by-name/uf/ufolint/unwrapped.nix b/pkgs/by-name/uf/ufolint/unwrapped.nix
new file mode 100644
index 000000000000..5993296e9e37
--- /dev/null
+++ b/pkgs/by-name/uf/ufolint/unwrapped.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  commandlines,
+  fonttools,
+  fs,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "ufolint";
+  version = "1.2.0";
+  format = "setuptools";
+
+  # PyPI source tarballs omit tests, fetch from Github instead
+  src = fetchFromGitHub {
+    owner = "source-foundry";
+    repo = "ufolint";
+    rev = "v${version}";
+    hash = "sha256-sv8WbnDd2LFHkwNsB9FO04OlLhemdzwjq0tC9+Fd6/M=";
+  };
+
+  propagatedBuildInputs = [
+    commandlines
+    fs
+    fonttools
+  ];
+
+  nativeBuildInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Linter for Unified Font Object (UFO) source code";
+    mainProgram = "ufolint";
+    homepage = "https://github.com/source-foundry/ufolint";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ danc86 ];
+  };
+}
diff --git a/pkgs/development/python-modules/ufolint/default.nix b/pkgs/development/python-modules/ufolint/default.nix
deleted file mode 100644
index 5993296e9e37..000000000000
--- a/pkgs/development/python-modules/ufolint/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  commandlines,
-  fonttools,
-  fs,
-  pytestCheckHook,
-}:
-
-buildPythonPackage rec {
-  pname = "ufolint";
-  version = "1.2.0";
-  format = "setuptools";
-
-  # PyPI source tarballs omit tests, fetch from Github instead
-  src = fetchFromGitHub {
-    owner = "source-foundry";
-    repo = "ufolint";
-    rev = "v${version}";
-    hash = "sha256-sv8WbnDd2LFHkwNsB9FO04OlLhemdzwjq0tC9+Fd6/M=";
-  };
-
-  propagatedBuildInputs = [
-    commandlines
-    fs
-    fonttools
-  ];
-
-  nativeBuildInputs = [ pytestCheckHook ];
-
-  meta = {
-    description = "Linter for Unified Font Object (UFO) source code";
-    mainProgram = "ufolint";
-    homepage = "https://github.com/source-foundry/ufolint";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ danc86 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a8448c8aaa30..08ec77a01156 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1017,8 +1017,6 @@ with pkgs;
 
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
-  ufolint = with python3Packages; toPythonApplication ufolint;
-
   ventoy-full = ventoy.override {
     withCryptsetup = true;
     withXfs = true;
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5d7a3a3d799a..26fe4328ca77 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20338,7 +20338,7 @@ self: super: with self; {
 
   ufolib2 = callPackage ../development/python-modules/ufolib2 { };
 
-  ufolint = callPackage ../development/python-modules/ufolint { };
+  ufolint = callPackage ../by-name/uf/ufolint/unwrapped.nix { };
 
   ufomerge = callPackage ../development/python-modules/ufomerge { };
 
