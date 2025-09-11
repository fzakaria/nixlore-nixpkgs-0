From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] cmake: undo `fixCmakeFiles` Git for Windows changes
Date: Thu, 11 Sep 2025 19:52:16 +0000
Message-ID: <442167.patch.4746a374e7a1@nixpkgs.nixlore.dev>
In-Reply-To: <442167@nixpkgs.nixlore.dev>
References: <442167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442167/commits/4746a374e7a1d7b3ae30a9e0528df21ad6e413ef
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Again, it makes more sense to address this systematically as part
of Windows support, especially as some of the paths weren’t even
being mangled.
---
 .../cm/cmake/remove-impure-search-paths.patch | 25 -------------------
 1 file changed, 25 deletions(-)

diff --git a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
index 55883b77abd7..8c16b324b821 100644
--- a/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
+++ b/pkgs/by-name/cm/cmake/remove-impure-search-paths.patch
@@ -1158,31 +1158,6 @@ index edef791cb8..3926d7a08a 100644
    )
  
  find_path(PHP4_FOUND_INCLUDE_PATH main/php.h
-diff --git a/Modules/FindPatch.cmake b/Modules/FindPatch.cmake
-index c6ca07b1d8..385622e453 100644
---- a/Modules/FindPatch.cmake
-+++ b/Modules/FindPatch.cmake
-@@ -76,9 +76,9 @@
- if(CMAKE_HOST_WIN32)
-   set(_patch_path
-     "$ENV{LOCALAPPDATA}/Programs/Git/bin"
--    "$ENV{LOCALAPPDATA}/Programs/Git/usr/bin"
-+    "$ENV{LOCALAPPDATA}/Programs/Git/var/empty/bin"
-     "$ENV{APPDATA}/Programs/Git/bin"
--    "$ENV{APPDATA}/Programs/Git/usr/bin"
-+    "$ENV{APPDATA}/Programs/Git/var/empty/bin"
-     )
- endif()
- 
-@@ -94,7 +94,7 @@
-   # prefixes on Windows.
-   find_program(Patch_EXECUTABLE
-     NAMES patch
--    PATH_SUFFIXES Git/usr/bin Git/bin GnuWin32/bin
-+    PATH_SUFFIXES Git/var/empty/bin Git/bin GnuWin32/bin
-     DOC ${_doc}
-     )
- endif()
 diff --git a/Modules/FindPerlLibs.cmake b/Modules/FindPerlLibs.cmake
 index 330700e183..53f793ccfd 100644
 --- a/Modules/FindPerlLibs.cmake
