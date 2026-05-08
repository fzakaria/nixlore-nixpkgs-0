From: "Michal Atlas" <me+git@michal-atlas.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] abc-verifier: apply Arch patch
Date: Fri, 08 May 2026 16:00:28 +0000
Message-ID: <518119.patch.88f32d42ac1c@nixpkgs.nixlore.dev>
In-Reply-To: <518119@nixpkgs.nixlore.dev>
References: <518119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518119/commits/88f32d42ac1c2f808308ae3210bc31900b4635b4
X-GitHub-Login: Michal-Atlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed the Arch Linux repositories use this patch to
enable tests and to install rather than moving the files by hand.
---
 pkgs/by-name/ab/abc-verifier/cmake.patch | 42 ++++++++++++++++++++++++
 pkgs/by-name/ab/abc-verifier/package.nix |  3 ++
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/ab/abc-verifier/cmake.patch

diff --git a/pkgs/by-name/ab/abc-verifier/cmake.patch b/pkgs/by-name/ab/abc-verifier/cmake.patch
new file mode 100644
index 000000000000..e6c009fc626f
--- /dev/null
+++ b/pkgs/by-name/ab/abc-verifier/cmake.patch
@@ -0,0 +1,42 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index bbb153e64..4d5a3093c 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -117,14 +117,13 @@ set_property(TARGET libabc-pic PROPERTY OUTPUT_NAME abc-pic)
+ 
+ if(NOT DEFINED ABC_SKIP_TESTS)
+     enable_testing()
+-    include(FetchContent)
+-    FetchContent_Declare(
+-    googletest
+-    DOWNLOAD_EXTRACT_TIMESTAMP TRUE
+-    # Specify the commit you depend on and update it regularly.
+-    URL "https://github.com/google/googletest/archive/refs/tags/v1.14.0.zip"
+-    )
+-    FetchContent_MakeAvailable(googletest)
++    find_package(GTest REQUIRED)
+     include(GoogleTest)
+     add_subdirectory(test)
+-endif()
+\ No newline at end of file
++endif()
++
++include(GNUInstallDirs)
++install(TARGETS abc libabc
++    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
++    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
++)
+\ No newline at end of file
+diff --git a/test/gia/CMakeLists.txt b/test/gia/CMakeLists.txt
+index e4dffd475..dd8bcb9bd 100644
+--- a/test/gia/CMakeLists.txt
++++ b/test/gia/CMakeLists.txt
+@@ -1,7 +1,7 @@
+ add_executable(gia_test gia_test.cc)
+ 
+ target_link_libraries(gia_test
+-    gtest_main
++    GTest::gtest_main
+     libabc
+ )
+ 
diff --git a/pkgs/by-name/ab/abc-verifier/package.nix b/pkgs/by-name/ab/abc-verifier/package.nix
index d88b202e3419..a373c8d445cd 100644
--- a/pkgs/by-name/ab/abc-verifier/package.nix
+++ b/pkgs/by-name/ab/abc-verifier/package.nix
@@ -20,6 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ readline ];
 
+  # thank you to the Arch Linux developers
+  patches = [ ./cmake.patch ];
+
   cmakeFlags = [
     # This prevents CMake from trying to download googletest during the build
     (lib.cmakeBool "ABC_SKIP_TESTS" true)
