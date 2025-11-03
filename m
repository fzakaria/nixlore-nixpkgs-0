From: "Lee Bousfield" <ljbousfield@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libevdevplus: drop
Date: Mon, 03 Nov 2025 02:47:24 +0000
Message-ID: <457965.patch.b053d853fa99@nixpkgs.nixlore.dev>
In-Reply-To: <457965@nixpkgs.nixlore.dev>
References: <457965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457965/commits/b053d853fa998335c9489c9b7d7bb6d4ed31a696
X-GitHub-Login: PlasmaPower
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-Add-cmake-install-directives.patch   | 41 -------------------
 pkgs/by-name/li/libevdevplus/package.nix      | 36 ----------------
 pkgs/top-level/aliases.nix                    |  1 +
 3 files changed, 1 insertion(+), 77 deletions(-)
 delete mode 100644 pkgs/by-name/li/libevdevplus/0001-Add-cmake-install-directives.patch
 delete mode 100644 pkgs/by-name/li/libevdevplus/package.nix

diff --git a/pkgs/by-name/li/libevdevplus/0001-Add-cmake-install-directives.patch b/pkgs/by-name/li/libevdevplus/0001-Add-cmake-install-directives.patch
deleted file mode 100644
index 2635d6ab829e..000000000000
--- a/pkgs/by-name/li/libevdevplus/0001-Add-cmake-install-directives.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From 7f208aaf21aa468013fc41e67c32f6a6c8c08249 Mon Sep 17 00:00:00 2001
-From: Jappie Klooster <jappieklooster@hotmail.com>
-Date: Fri, 2 Apr 2021 16:01:05 -0400
-Subject: [PATCH] Add cmake install directives
-
-To make nix builds work, it expect a make install command to
-be available.
-Adding these directives seems to fix the build.
-
-If it's no trouble to you, please add them.
----
- CMakeLists.txt | 9 ++++++++-
- 1 file changed, 8 insertions(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index f9db618..425d391 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -4,10 +4,17 @@ project(libevdevPlus)
- set(SOURCE_FILES
-         evdevPlus.cpp evdevPlus.hpp CommonIncludes.hpp InputEvent.hpp Resource.cpp)
- 
-+include(GNUInstallDirs)
-+
- add_library(evdevPlus ${SOURCE_FILES})
- target_include_directories(evdevPlus PUBLIC .)
- 
- add_executable(evdevPlus_test test.cpp)
- target_link_libraries(evdevPlus_test evdevPlus)
- 
--configure_file(evdevPlus.pc.in evdevPlus.pc @ONLY)
-\ No newline at end of file
-+configure_file(evdevPlus.pc.in evdevPlus.pc @ONLY)
-+
-+install(TARGETS evdevPlus
-+        LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR})
-+install(FILES evdevPlus.hpp CommonIncludes.hpp InputEvent.hpp
-+        DESTINATION include/)
--- 
-2.29.2
-
diff --git a/pkgs/by-name/li/libevdevplus/package.nix b/pkgs/by-name/li/libevdevplus/package.nix
deleted file mode 100644
index c89d7faa7865..000000000000
--- a/pkgs/by-name/li/libevdevplus/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "libevdevplus";
-  version = "unstable-2021-04-02";
-
-  # adds missing cmake install directives
-  # https://github.com/YukiWorkshop/libevdevPlus/pull/10
-  patches = [ ./0001-Add-cmake-install-directives.patch ];
-
-  src = fetchFromGitHub {
-    owner = "YukiWorkshop";
-    repo = "libevdevPlus";
-    rev = "b4d4b3143056424a3da9f0516ca02a47209ef757";
-    sha256 = "09y65s16gch0w7fy1s9yjk9gz3bjzxix36h5wmwww6lkj2i1z3rj";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  meta = with lib; {
-    inherit (src.meta) homepage;
-    description = "Easy-to-use event device library in C++";
-    license = licenses.mit;
-    maintainers = [ ];
-    platforms = with platforms; linux;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index f7f758a78104..11fa2596113d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -786,6 +786,7 @@ mapAliases {
   libdevil = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdevil-nox = throw "libdevil has been removed, as it was unmaintained in Nixpkgs and upstream since 2017"; # Added 2025-09-16
   libdwarf-lite = throw "`libdwarf-lite` has been replaced by `libdwarf` as it's mostly a mirror"; # Added 2025-06-16
+  libevdevplus = throw "'libevdevplus' has been removed, as it was unmaintained upstream since 2021, no longer builds, and is no longer used by anything"; # Added 2025-11-02
   libfprint-focaltech-2808-a658 = throw "'libfprint-focaltech-2808-a658' has been removed as it was broken and upstream was taken down"; # Added 2025-11-04
   libfpx = throw "libfpx has been removed as it was unmaintained in Nixpkgs and had known vulnerabilities"; # Added 2025-05-20
   libgadu = throw "'libgadu' has been removed as upstream is unmaintained and has no dependents or maintainers in Nixpkgs"; # Added 2025-05-17
