From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.levenshtein: 0.27.3 -> 0.27.4
Date: Tue, 18 Aug 2026 19:12:17 +0000
Message-ID: <554025.patch.2ba6bad12a3c@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/2ba6bad12a3cbe3b55a4930e1821fe5c80f60e0f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../levenshtein/cython-3.2-compat.patch       | 13 ------------
 .../python-modules/levenshtein/default.nix    | 20 ++++++-------------
 2 files changed, 6 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/levenshtein/cython-3.2-compat.patch

diff --git a/pkgs/development/python-modules/levenshtein/cython-3.2-compat.patch b/pkgs/development/python-modules/levenshtein/cython-3.2-compat.patch
deleted file mode 100644
index f57095760350..000000000000
--- a/pkgs/development/python-modules/levenshtein/cython-3.2-compat.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/src/Levenshtein/CMakeLists.txt b/src/Levenshtein/CMakeLists.txt
-index 721f7a7..f6159ed 100644
---- a/src/Levenshtein/CMakeLists.txt
-+++ b/src/Levenshtein/CMakeLists.txt
-@@ -9,7 +9,7 @@ function(create_cython_target _name)
-       MAIN_DEPENDENCY "${CMAKE_CURRENT_LIST_DIR}/${_name}.pyx"
-       VERBATIM
-       COMMAND
--        Python::Interpreter -m cython "${CMAKE_CURRENT_LIST_DIR}/${_name}.pyx"
-+        Python::Interpreter -m cython --cplus "${CMAKE_CURRENT_LIST_DIR}/${_name}.pyx"
-         --output-file "${CMAKE_CURRENT_BINARY_DIR}/${_name}.cxx")
- 
-     set(${_name}
diff --git a/pkgs/development/python-modules/levenshtein/default.nix b/pkgs/development/python-modules/levenshtein/default.nix
index a9bba86076d7..6d81e2d45e23 100644
--- a/pkgs/development/python-modules/levenshtein/default.nix
+++ b/pkgs/development/python-modules/levenshtein/default.nix
@@ -11,26 +11,18 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAtts: {
   pname = "levenshtein";
-  version = "0.27.3";
+  version = "0.27.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rapidfuzz";
     repo = "Levenshtein";
-    tag = "v${version}";
-    hash = "sha256-iKWS7gm0t3yPgeX5N09cTa3N1C6GXvIALueO8DlfLfE=";
+    tag = "v${finalAtts.version}";
+    hash = "sha256-GPOiwbK1dV6lF3xiBCjzC3hXMWVVggvkviLHXSMU+Vs=";
   };
 
-  # https://github.com/rapidfuzz/Levenshtein/pull/84
-  patches = [ ./cython-3.2-compat.patch ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "Cython>=3.1.6,<3.2.0" Cython
-  '';
-
   build-system = [
     cmake
     cython
@@ -51,8 +43,8 @@ buildPythonPackage rec {
   meta = {
     description = "Functions for fast computation of Levenshtein distance and string similarity";
     homepage = "https://github.com/rapidfuzz/Levenshtein";
-    changelog = "https://github.com/rapidfuzz/Levenshtein/blob/v${version}/HISTORY.md";
+    changelog = "https://github.com/rapidfuzz/Levenshtein/blob/v${finalAtts.version}/HISTORY.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
