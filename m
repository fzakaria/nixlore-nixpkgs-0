From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.xgrammar: clean nanobind use
Date: Sun, 10 May 2026 00:22:03 +0000
Message-ID: <518530.patch.49b80603d958@nixpkgs.nixlore.dev>
In-Reply-To: <518530@nixpkgs.nixlore.dev>
References: <518530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518530/commits/49b80603d9587dd74d64f53718d65d4b106708d2
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...fix-find-nanobind-from-python-module.patch | 41 -------------------
 .../python-modules/xgrammar/default.nix       |  4 --
 2 files changed, 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/xgrammar/0001-fix-find-nanobind-from-python-module.patch

diff --git a/pkgs/development/python-modules/xgrammar/0001-fix-find-nanobind-from-python-module.patch b/pkgs/development/python-modules/xgrammar/0001-fix-find-nanobind-from-python-module.patch
deleted file mode 100644
index bedcb2211665..000000000000
--- a/pkgs/development/python-modules/xgrammar/0001-fix-find-nanobind-from-python-module.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From c01e056ee845ae973ec36cc50125492ef8c02c12 Mon Sep 17 00:00:00 2001
-From: Conroy Cheers <conroy@corncheese.org>
-Date: Thu, 12 Jun 2025 17:45:27 +1000
-Subject: [PATCH] [Fix] find nanobind from Python module
-
----
- cpp/nanobind/CMakeLists.txt | 4 ++++
- pyproject.toml              | 2 +-
- 2 files changed, 5 insertions(+), 1 deletion(-)
-
-diff --git a/cpp/nanobind/CMakeLists.txt b/cpp/nanobind/CMakeLists.txt
-index 8ea5622..02500ac 100644
---- a/cpp/nanobind/CMakeLists.txt
-+++ b/cpp/nanobind/CMakeLists.txt
-@@ -3,6 +3,10 @@ find_package(
-   COMPONENTS Interpreter Development.Module
-   REQUIRED
- )
-+
-+execute_process(
-+  COMMAND "${Python_EXECUTABLE}" -m nanobind --cmake_dir
-+  OUTPUT_STRIP_TRAILING_WHITESPACE OUTPUT_VARIABLE nanobind_DIR)
- find_package(nanobind CONFIG REQUIRED)
- 
- # Compile this source file seperately. Nanobind suggests to optimize bindings code for size, but
-diff --git a/pyproject.toml b/pyproject.toml
-index 11fae7d..d2078b1 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -44,7 +44,7 @@ provider = "scikit_build_core.metadata.regex"
- input = "python/xgrammar/version.py"
- 
- [build-system]
--requires = ["scikit-build-core>=0.10.0", "nanobind==2.5.0"]
-+requires = ["scikit-build-core>=0.10.0", "nanobind>=2.5.0"]
- build-backend = "scikit_build_core.build"
- 
- [tool.scikit-build]
--- 
-2.49.0
-
diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index 4392bd88bbca..c71266467f1c 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -38,10 +38,6 @@ buildPythonPackage rec {
     hash = "sha256-mliAmFBY3eLnUP+2HCRGX36KPUjaxn0Eb+2aKyDwdaM=";
   };
 
-  patches = [
-    ./0001-fix-find-nanobind-from-python-module.patch
-  ];
-
   build-system = [
     cmake
     ninja
