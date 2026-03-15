From: "Aarav Gupta" <aarav@spikonado.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xlink: 0-unstable-2025-14-03 -> 0-unstable-2026-02-03
Date: Sun, 15 Mar 2026 21:17:13 +0000
Message-ID: <500215.patch.643b08bdf57f@nixpkgs.nixlore.dev>
In-Reply-To: <500215@nixpkgs.nixlore.dev>
References: <500215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500215/commits/643b08bdf57f0ce563939ad4e076de07d2a04bc9
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlink/001-remove-hunter.patch | 23 -------------------
 pkgs/by-name/xl/xlink/package.nix             | 23 ++++++-------------
 2 files changed, 7 insertions(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/xl/xlink/001-remove-hunter.patch

diff --git a/pkgs/by-name/xl/xlink/001-remove-hunter.patch b/pkgs/by-name/xl/xlink/001-remove-hunter.patch
deleted file mode 100644
index 170888f35302..000000000000
--- a/pkgs/by-name/xl/xlink/001-remove-hunter.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index b6be6e8..057a056 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -4,12 +4,12 @@
- 
- cmake_minimum_required(VERSION 3.2)
- 
--include("cmake/HunterGate.cmake")
--HunterGate(
--    URL "https://github.com/cpp-pm/hunter/archive/9d9242b60d5236269f894efd3ddd60a9ca83dd7f.tar.gz"
--    SHA1 "16cc954aa723bccd16ea45fc91a858d0c5246376"
--    LOCAL # Local config for dependencies
--)
-+# include("cmake/HunterGate.cmake")
-+# HunterGate(
-+#     URL "https://github.com/cpp-pm/hunter/archive/9d9242b60d5236269f894efd3ddd60a9ca83dd7f.tar.gz"
-+#     SHA1 "16cc954aa723bccd16ea45fc91a858d0c5246376"
-+#     LOCAL # Local config for dependencies
-+# )
- 
- ### Constants
- set(TARGET_NAME "XLink")
diff --git a/pkgs/by-name/xl/xlink/package.nix b/pkgs/by-name/xl/xlink/package.nix
index 4b0ba60a0fd8..c78a6013d3ad 100644
--- a/pkgs/by-name/xl/xlink/package.nix
+++ b/pkgs/by-name/xl/xlink/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   libusb1,
@@ -10,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xlink";
-  version = "0-unstable-2025-14-03";
+  version = "0-unstable-2026-02-03";
 
   src = fetchFromGitHub {
     owner = "luxonis";
     repo = "XLink";
-    rev = "fe8b5450f545a2ebf26dbc093e98c0265d7f4029";
-    hash = "sha256-OTqJfTDudiNrdsDBe1Pg0T1dJcfneGXO/+AIbXpVfxk=";
+    rev = "f001d710be6a4010db913510da08caaa3a58466c";
+    hash = "sha256-5EJtspMCasIMeJGITiU4KRfH9rAYqWlyGm29fNnwGUI=";
   };
 
   outputs = [
@@ -24,16 +23,6 @@ stdenv.mkDerivation (finalAttrs: {
     "share"
   ];
 
-  # Remove CMake Hunter package manager - needs network connection
-  patches = [
-    ./001-remove-hunter.patch
-    # Bump CMakeLists.txt to 3.10
-    (fetchpatch {
-      url = "https://github.com/luxonis/XLink/commit/160c6c918c07e28a6a8c5c080a257f7619223304.patch?full_index=1";
-      hash = "sha256-1VMCteJf/an20fI3UTT/X9cH96dCxPRQolfN+e+6jnU=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     pkg-config
@@ -68,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     )
 
     tests=(
-      "multiple_open_stream"
       "multithreading_search_test"
     )
 
@@ -86,6 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/luxonis/XLink";
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ phodina ];
+    maintainers = with lib.maintainers; [
+      amronos
+      phodina
+    ];
   };
 })
