From: "Arnaud TANGUY" <arn.tanguy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] yoga: fix running gtest
Date: Wed, 04 Nov 2026 13:27:06 +0000
Message-ID: <583190.patch.bb77654cdb91@nixpkgs.nixlore.dev>
In-Reply-To: <583190@nixpkgs.nixlore.dev>
References: <583190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583190/commits/bb77654cdb914fa9b9bbd84554e61b2ecb53dad1
X-GitHub-Login: arntanguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/yoga/package.nix           | 10 +++++++--
 pkgs/by-name/yo/yoga/yoga-find-gtest.patch | 24 ----------------------
 2 files changed, 8 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/yo/yoga/yoga-find-gtest.patch

diff --git a/pkgs/by-name/yo/yoga/package.nix b/pkgs/by-name/yo/yoga/package.nix
index f317aceb21ef..306a7701fb40 100644
--- a/pkgs/by-name/yo/yoga/package.nix
+++ b/pkgs/by-name/yo/yoga/package.nix
@@ -23,13 +23,19 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ gtest ];
   nativeBuildInputs = [ cmake ];
 
-  patches = [ ./yoga-find-gtest.patch ];
-
   cmakeFlags = [
     "-DCMAKE_CXX_FLAGS=-Wno-error=array-bounds"
+    (lib.cmakeBool "FETCHCONTENT_FULLY_DISCONNECTED" true)
+    "-DFETCHCONTENT_SOURCE_DIR_GOOGLETEST=${gtest.src}"
+
   ];
 
   doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    ./tests/yogatests
+    runHook postCheck
+  '';
 
   meta = with lib; {
     description = "Yoga is an embeddable layout engine targeting web standards.";
diff --git a/pkgs/by-name/yo/yoga/yoga-find-gtest.patch b/pkgs/by-name/yo/yoga/yoga-find-gtest.patch
deleted file mode 100644
index f3cf1fb1a174..000000000000
--- a/pkgs/by-name/yo/yoga/yoga-find-gtest.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff --git a/tests/CMakeLists.txt b/tests/CMakeLists.txt
-index c48bfb9f..91eaa338 100644
---- a/tests/CMakeLists.txt
-+++ b/tests/CMakeLists.txt
-@@ -15,11 +15,14 @@ set(YOGA_ROOT ${CMAKE_CURRENT_SOURCE_DIR}/..)
- include(${YOGA_ROOT}/cmake/project-defaults.cmake)
- 
- # Fetch GTest
--FetchContent_Declare(
--  googletest
--  URL https://github.com/google/googletest/archive/refs/tags/release-1.12.1.zip
--)
--FetchContent_MakeAvailable(googletest)
-+find_package(GTest QUIET)
-+if(NOT GTest_FOUND)
-+  FetchContent_Declare(
-+    googletest
-+    URL https://github.com/google/googletest/archive/refs/tags/release-1.12.1.zip
-+  )
-+  FetchContent_MakeAvailable(googletest)
-+endif()
- 
- add_subdirectory(${YOGA_ROOT}/yoga ${CMAKE_CURRENT_BINARY_DIR}/yoga)
- 
