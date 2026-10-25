From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libloot: remove leftover patch file
Date: Sun, 25 Oct 2026 21:08:40 +0000
Message-ID: <578979.patch.37fcfa2a3f0c@nixpkgs.nixlore.dev>
In-Reply-To: <578979@nixpkgs.nixlore.dev>
References: <578979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578979/commits/37fcfa2a3f0c12fe801f85bd5d5b0622185e1b3a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libloot/deps.patch | 46 ------------------------------
 1 file changed, 46 deletions(-)
 delete mode 100644 pkgs/by-name/li/libloot/deps.patch

diff --git a/pkgs/by-name/li/libloot/deps.patch b/pkgs/by-name/li/libloot/deps.patch
deleted file mode 100644
index d8f9a976c619..000000000000
--- a/pkgs/by-name/li/libloot/deps.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 24c7d85..3d070d5 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -79,6 +79,7 @@ if(NOT CMAKE_SYSTEM_NAME STREQUAL "Windows")
-     find_package(TBB REQUIRED)
- endif()
- 
-+#[==[
- if(NOT DEFINED ESPLUGIN_URL)
-     set(ESPLUGIN_URL "https://github.com/Ortham/esplugin/archive/refs/tags/6.1.0.tar.gz")
-     set(ESPLUGIN_HASH "SHA256=52dec796d98426e1c75c5cf3c41351c0b3431a6301137e00fcf6023f4e47b502")
-@@ -153,6 +154,7 @@ if(CMAKE_SYSTEM_NAME STREQUAL "Windows")
- else()
-     set(LCI_LIBRARIES ${LCI_LIBRARIES} dl)
- endif()
-+#]==]
- 
- FetchContent_Declare(
-     fmt
-@@ -307,10 +309,6 @@ set(LIBLOOT_ALL_SOURCES
- 
- # Build API.
- add_library(loot ${LIBLOOT_ALL_SOURCES})
--add_dependencies(loot
--    esplugin
--    libloadorder
--    loot-condition-interpreter)
- target_link_libraries(loot PRIVATE
-     Boost::headers
-     ${ESPLUGIN_LIBRARIES}
-diff --git a/cmake/tests.cmake b/cmake/tests.cmake
-index ebccd82..2cef53c 100644
---- a/cmake/tests.cmake
-+++ b/cmake/tests.cmake
-@@ -108,10 +108,6 @@ set(LIBLOOT_INTERFACE_TESTS_ALL_SOURCES
- 
- # Build tests.
- add_executable(libloot_internals_tests ${LIBLOOT_INTERNALS_TESTS_ALL_SOURCES})
--add_dependencies(libloot_internals_tests
--    esplugin
--    libloadorder
--    loot-condition-interpreter)
- target_link_libraries(libloot_internals_tests PRIVATE
-     Boost::headers
-     ${ESPLUGIN_LIBRARIES}
