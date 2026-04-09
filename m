From: "Antoine du Hamel" <duhamelantoine1995@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nbytes: 0.1.3 -> 0.1.4
Date: Thu, 09 Apr 2026 07:58:57 +0000
Message-ID: <508241.patch.b9df05e43525@nixpkgs.nixlore.dev>
In-Reply-To: <508241@nixpkgs.nixlore.dev>
References: <508241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508241/commits/b9df05e43525a8279a02f9c47559ab94ed92f530
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nb/nbytes/package.nix            | 19 +++++-----------
 .../nb/nbytes/use-nix-googletest.patch        | 22 -------------------
 2 files changed, 6 insertions(+), 35 deletions(-)
 delete mode 100644 pkgs/by-name/nb/nbytes/use-nix-googletest.patch

diff --git a/pkgs/by-name/nb/nbytes/package.nix b/pkgs/by-name/nb/nbytes/package.nix
index 38b45611d4db..b886e53522f1 100644
--- a/pkgs/by-name/nb/nbytes/package.nix
+++ b/pkgs/by-name/nb/nbytes/package.nix
@@ -2,7 +2,6 @@
   lib,
   cmake,
   fetchFromGitHub,
-  fetchpatch2,
   gtest,
   nix-update-script,
   stdenv,
@@ -12,34 +11,28 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nbytes";
-  version = "0.1.3";
+  version = "0.1.4";
 
   src = fetchFromGitHub {
     owner = "nodejs";
     repo = "nbytes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-10l/YrvZPwEdEh/Q170WhZUQzdFEpjy7zeKKzYfyoYc=";
+    hash = "sha256-etCRWjak7tKL6dKlQR7SD6HXx/mn/8gnR4l+CAjoQgA=";
   };
 
-  patches = [
-    # Use `gtest` from Nixpkgs to allow an offline build
-    ./use-nix-googletest.patch
-  ];
-
-  outputs = [
-    "out"
-  ];
-
   nativeBuildInputs = [
     cmake
     validatePkgConfig
   ];
-  buildInputs = [
+
+  doCheck = true;
+  checkInputs = [
     gtest
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "NBYTES_ENABLE_TESTING" finalAttrs.finalPackage.doCheck)
   ];
 
   passthru = {
diff --git a/pkgs/by-name/nb/nbytes/use-nix-googletest.patch b/pkgs/by-name/nb/nbytes/use-nix-googletest.patch
deleted file mode 100644
index 859aa81603bd..000000000000
--- a/pkgs/by-name/nb/nbytes/use-nix-googletest.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f2efa3c..3f363dd 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -11,15 +11,9 @@ endif()
- option(NBYTES_DEVELOPMENT_CHECKS "Enable development checks" OFF)
- 
- include(GNUInstallDirs)
--include(FetchContent)
- 
--FetchContent_Declare(
--  googletest
--  URL https://github.com/google/googletest/archive/03597a01ee50ed33e9dfd640b249b4be3799d395.zip
--)
--# For Windows: Prevent overriding the parent project's compiler/linker settings
--set(gtest_force_shared_crt ON CACHE BOOL "" FORCE)
--FetchContent_MakeAvailable(googletest)
-+# Use find_package to use the gtest package provided by Nix
-+find_package(GTest REQUIRED)
- 
- add_subdirectory(src)
- enable_testing()
