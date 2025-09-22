From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crow: 1.2 -> 1.2.1.2
Date: Mon, 22 Sep 2025 16:40:43 +0000
Message-ID: <445268.patch.33f4815eca24@nixpkgs.nixlore.dev>
In-Reply-To: <445268@nixpkgs.nixlore.dev>
References: <445268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445268/commits/33f4815eca24425b6520ac40d885149ddce6d0e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 94df0fd53e77dcd75d1bce8ac7869966e40b6187)
---
 pkgs/by-name/cr/crow/cpm.patch   | 22 ++++++++++++++++++++++
 pkgs/by-name/cr/crow/package.nix | 23 ++++++++++++++++-------
 2 files changed, 38 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/by-name/cr/crow/cpm.patch

diff --git a/pkgs/by-name/cr/crow/cpm.patch b/pkgs/by-name/cr/crow/cpm.patch
new file mode 100644
index 000000000000..20122fb3cc34
--- /dev/null
+++ b/pkgs/by-name/cr/crow/cpm.patch
@@ -0,0 +1,22 @@
+--- a/tests/CMakeLists.txt
++++ b/tests/CMakeLists.txt
+@@ -5,18 +5,9 @@
+ set(CMAKE_POLICY_WARNING_CMP0126 new)
+ 
+ include(${CMAKE_SOURCE_DIR}/cmake/compiler_options.cmake)
+-include(${CMAKE_SOURCE_DIR}/cmake/CPM.cmake)
+ 
++find_package(Catch2 REQUIRED)
+ 
+-CPMAddPackage(Catch2
+-  VERSION 3.7.0
+-  GITHUB_REPOSITORY catchorg/Catch2
+-  OPTIONS
+-  "CATCH_INSTALL_DOCS Off"
+-  "CATCH_INSTALL_EXTRAS Off"
+-  "CATCH_ENABLE_REPRODUCIBLE_BUILD Off"
+-)
+-  
+ enable_testing()
+ 
+ set(TEST_SRCS
diff --git a/pkgs/by-name/cr/crow/package.nix b/pkgs/by-name/cr/crow/package.nix
index 357a98600cd9..73d5d1f09441 100644
--- a/pkgs/by-name/cr/crow/package.nix
+++ b/pkgs/by-name/cr/crow/package.nix
@@ -3,26 +3,29 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  catch2_3,
   asio,
   python3,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crow";
-  version = "1.2";
+  version = "1.2.1.2";
 
   src = fetchFromGitHub {
-    owner = "crowcpp";
-    repo = "crow";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-fokj+KiS6frPVOoOvETxW3ue95kCcYhdhOlN3efzBd4=";
+    owner = "CrowCpp";
+    repo = "Crow";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iQ2owNry4LOmMxyO5L7O7XZB5vwUf+ZuZL76hZ6FThk=";
   };
 
+  patches = [
+    ./cpm.patch
+  ];
+
   propagatedBuildInputs = [ asio ];
   nativeBuildInputs = [
-    asio
     cmake
-    python3
   ];
 
   cmakeFlags = [
@@ -30,6 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   doCheck = true;
+  nativeCheckInputs = [
+    python3
+  ];
+  checkInputs = [
+    catch2_3
+  ];
 
   meta = {
     description = "A Fast and Easy to use microframework for the web";
