From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.{pyside6,shiboken,shiboken-generator}: 6.11.0 -> 6.11.1
Date: Mon, 13 Apr 2026 06:51:56 +0000
Message-ID: <509469.patch.c5423a5587e9@nixpkgs.nixlore.dev>
In-Reply-To: <509469@nixpkgs.nixlore.dev>
References: <509469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509469/commits/c5423a5587e9dac3453be777ac08170f47ae26af
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyside6/default.nix |  5 -----
 .../python-modules/pyside6/fix-paths.patch          | 13 -------------
 .../python-modules/shiboken6-generator/default.nix  |  4 ++--
 3 files changed, 2 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyside6/fix-paths.patch

diff --git a/pkgs/development/python-modules/pyside6/default.nix b/pkgs/development/python-modules/pyside6/default.nix
index f8165e7e8bc0..402400afaca0 100644
--- a/pkgs/development/python-modules/pyside6/default.nix
+++ b/pkgs/development/python-modules/pyside6/default.nix
@@ -10,7 +10,6 @@
   shiboken6,
   llvmPackages,
   symlinkJoin,
-  fetchpatch,
 }:
 let
   packages = with python.pkgs.qt6; [
@@ -59,10 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   sourceRoot = "${finalAttrs.src.name}/sources/pyside6";
 
-  patches = [
-    ./fix-paths.patch
-  ];
-
   # Qt Designer plugin moved to a separate output to reduce closure size
   # for downstream things
   outputs = [
diff --git a/pkgs/development/python-modules/pyside6/fix-paths.patch b/pkgs/development/python-modules/pyside6/fix-paths.patch
deleted file mode 100644
index f064dbc046b5..000000000000
--- a/pkgs/development/python-modules/pyside6/fix-paths.patch
+++ /dev/null
@@ -1,13 +0,0 @@
---- a/libpyside/CMakeLists.txt
-+++ b/libpyside/CMakeLists.txt
-@@ -162,8 +162,8 @@ configure_package_config_file(
- 
- # Install-tree / wheel configuration
- set(PYSIDE_PYTHONPATH "")
--set(PYSIDE_TYPESYSTEMS "typesystems")
--set(PYSIDE_GLUE "glue")
-+set(PYSIDE_TYPESYSTEMS "share/PySide6${pyside6_SUFFIX}/typesystems")
-+set(PYSIDE_GLUE "share/PySide6${pyside6_SUFFIX}/glue")
- set(PYSIDE_SOVERSION "${pyside6_library_so_version}")
- 
- configure_package_config_file(
diff --git a/pkgs/development/python-modules/shiboken6-generator/default.nix b/pkgs/development/python-modules/shiboken6-generator/default.nix
index 680a952cdcfa..efb0e527ae14 100644
--- a/pkgs/development/python-modules/shiboken6-generator/default.nix
+++ b/pkgs/development/python-modules/shiboken6-generator/default.nix
@@ -12,12 +12,12 @@ let
 in
 stdenv'.mkDerivation (finalAttrs: {
   pname = "shiboken6-generator";
-  version = "6.11.0";
+  version = "6.11.1";
 
   src = fetchgit {
     url = "https://code.qt.io/pyside/pyside-setup.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UbvH+wNiXjfMhaRUODx3p2cJmAz/dJ5kjPSprGKwsYg=";
+    hash = "sha256-m1vBGIUOgjx+0/MkiCASP6HaX5YM2B/txnbww7dKjCk=";
   };
 
   patches = [
