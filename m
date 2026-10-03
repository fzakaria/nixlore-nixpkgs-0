From: "MCSeekeri" <mcseekeri@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libunicode: 0.9.0 -> 0.9.3
Date: Sat, 03 Oct 2026 09:09:04 +0000
Message-ID: <569719.patch.152601789bd6@nixpkgs.nixlore.dev>
In-Reply-To: <569719@nixpkgs.nixlore.dev>
References: <569719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569719/commits/152601789bd6668467d5b6fae41c1d8345f08cc9
X-GitHub-Login: MCSeekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: omp (deepseek-v4.1-flash)
---
 pkgs/by-name/li/libunicode/package.nix        |  7 ++-----
 .../libunicode/remove-target-properties.diff  | 19 -------------------
 2 files changed, 2 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/li/libunicode/remove-target-properties.diff

diff --git a/pkgs/by-name/li/libunicode/package.nix b/pkgs/by-name/li/libunicode/package.nix
index b6a4661d0b34..0d7fd1a8fc91 100644
--- a/pkgs/by-name/li/libunicode/package.nix
+++ b/pkgs/by-name/li/libunicode/package.nix
@@ -21,18 +21,15 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libunicode";
-  version = "0.9.0";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "contour-terminal";
     repo = "libunicode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EBu8zn5XritudZmBvQmjOmU08XLjhyKI6hVCrnWoR6k=";
+    hash = "sha256-teyo4KYVdS6+WIjOdS5p7fXZJoMQsL7lPugoaAQ07r4=";
   };
 
-  # Fix: set_target_properties Can not find target to add properties to: Catch2, et al.
-  patches = [ ./remove-target-properties.diff ];
-
   nativeBuildInputs = [
     cmake
     python3
diff --git a/pkgs/by-name/li/libunicode/remove-target-properties.diff b/pkgs/by-name/li/libunicode/remove-target-properties.diff
deleted file mode 100644
index b9da1ef8ab3f..000000000000
--- a/pkgs/by-name/li/libunicode/remove-target-properties.diff
+++ /dev/null
@@ -1,19 +0,0 @@
-diff --git a/src/libunicode/CMakeLists.txt b/src/libunicode/CMakeLists.txt
-index 25abbd1..99f8b8d 100644
---- a/src/libunicode/CMakeLists.txt
-+++ b/src/libunicode/CMakeLists.txt
-@@ -317,10 +317,10 @@ if(LIBUNICODE_TESTING)
-     if(NOT Catch2_FOUND)
-         # Suppress all warnings for embedded third-party Catch2.
-         # https://github.com/catchorg/Catch2/issues/2583
--        suppress_thirdparty_warnings(Catch2)
--        suppress_thirdparty_warnings(Catch2WithMain)
--        get_target_property(CATCH2_INCLUDE_DIRS Catch2 INTERFACE_INCLUDE_DIRECTORIES)
--        target_include_directories(Catch2 SYSTEM INTERFACE ${CATCH2_INCLUDE_DIRS})
-+        # suppress_thirdparty_warnings(Catch2)
-+        # suppress_thirdparty_warnings(Catch2WithMain)
-+        # get_target_property(CATCH2_INCLUDE_DIRS Catch2 INTERFACE_INCLUDE_DIRECTORIES)
-+        # target_include_directories(Catch2 SYSTEM INTERFACE ${CATCH2_INCLUDE_DIRS})
-     endif()
- 
-     target_link_libraries(unicode_test unicode Catch2::Catch2WithMain)
