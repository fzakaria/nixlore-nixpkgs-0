From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nchat: 5.16.9 -> 5.19.18
Date: Wed, 07 Oct 2026 09:33:11 +0000
Message-ID: <571235.patch.d4629abaffca@nixpkgs.nixlore.dev>
In-Reply-To: <571235@nixpkgs.nixlore.dev>
References: <571235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571235/commits/d4629abaffcaf0e96fe56688d6e5191f34333e93
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/d99kris/nchat/releases/tag/v5.19.18

Rebase go-libs-build.patch: upstream now selects the Go library through
WMCHAT_GOLIB to support a combined WhatsApp+Signal archive.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/nc/nchat/go-libs-build.patch | 25 +++++++++++++++--------
 pkgs/by-name/nc/nchat/package.nix         |  6 +++---
 2 files changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nc/nchat/go-libs-build.patch b/pkgs/by-name/nc/nchat/go-libs-build.patch
index 0f0e137e8064..dd18ee61ad5c 100644
--- a/pkgs/by-name/nc/nchat/go-libs-build.patch
+++ b/pkgs/by-name/nc/nchat/go-libs-build.patch
@@ -1,8 +1,8 @@
 diff --git c/CMakeLists.txt i/CMakeLists.txt
-index bc227885..d37cafe9 100644
+index a7bb124..c64a319 100644
 --- c/CMakeLists.txt
 +++ i/CMakeLists.txt
-@@ -182,10 +182,6 @@ message(STATUS "Static Go: ${HAS_STATICGOLIB}")
+@@ -281,10 +281,6 @@ message(STATUS "Combined Go library: ${HAS_COMBINED_GOLIB}")
  
  # Check Golang version for whatsmeow minimum requirement
  set(GO_VERSION_MIN 1.23)
@@ -14,7 +14,7 @@ index bc227885..d37cafe9 100644
  # Check Little/Big Endian for tdlib requirement
  test_big_endian(IS_BIG_ENDIAN)
 diff --git c/lib/tgchat/ext/td/CMakeLists.txt i/lib/tgchat/ext/td/CMakeLists.txt
-index f65c6e45..46b08fdd 100644
+index e54124c..28ff754 100644
 --- c/lib/tgchat/ext/td/CMakeLists.txt
 +++ i/lib/tgchat/ext/td/CMakeLists.txt
 @@ -140,7 +140,6 @@ if (CLANG OR GCC)
@@ -26,23 +26,30 @@ index f65c6e45..46b08fdd 100644
  
  configure_file("${CMAKE_CURRENT_SOURCE_DIR}/td/telegram/GitCommitHash.cpp.in" "${CMAKE_CURRENT_BINARY_DIR}/td/telegram/GitCommitHash.cpp" @ONLY)
 diff --git c/lib/wmchat/CMakeLists.txt i/lib/wmchat/CMakeLists.txt
-index 84a42ef9..556df050 100644
+index e6e43d6..090a9f5 100644
 --- c/lib/wmchat/CMakeLists.txt
 +++ i/lib/wmchat/CMakeLists.txt
-@@ -20,8 +20,8 @@ install(TARGETS wmchat DESTINATION ${CMAKE_INSTALL_LIBDIR})
+@@ -20,15 +20,8 @@ install(TARGETS wmchat DESTINATION ${CMAKE_INSTALL_LIBDIR})
  target_common_config(wmchat)
  
  # Dependency libraries
--add_subdirectory(go)
--add_dependencies(wmchat ref-cgowm)
+-if(HAS_COMBINED_GOLIB)
+-  # Combined WhatsApp+Signal c-archive built in lib/gostat; the per-protocol Go
+-  # library is not built in this configuration.
+-  set(WMCHAT_GOLIB ref-cgogostat)
+-else()
+-  add_subdirectory(go)
+-  set(WMCHAT_GOLIB ref-cgowm)
+-endif()
+-add_dependencies(wmchat ${WMCHAT_GOLIB})
 +set(GO_LIBRARIES @libcgowm@/libcgowm.a)
 +target_include_directories(wmchat PRIVATE @libcgowm@)
  
  # Platform specifics
  if (${CMAKE_SYSTEM_NAME} MATCHES "Darwin")
-@@ -44,4 +44,4 @@ set_target_properties(wmchat PROPERTIES COMPILE_FLAGS
+@@ -57,4 +50,4 @@ set_target_properties(wmchat PROPERTIES COMPILE_FLAGS
  
  # Linking
  message(STATUS "Go libraries: ${GO_LIBRARIES}")
--target_link_libraries(wmchat PUBLIC ref-cgowm ncutil ${GO_LIBRARIES})
+-target_link_libraries(wmchat PUBLIC ${WMCHAT_GOLIB} ncutil ${GO_LIBRARIES})
 +target_link_libraries(wmchat PUBLIC @libcgowm@/libcgowm.a ncutil ${GO_LIBRARIES})
diff --git a/pkgs/by-name/nc/nchat/package.nix b/pkgs/by-name/nc/nchat/package.nix
index 7742a5bdcf00..1c4b71154a49 100644
--- a/pkgs/by-name/nc/nchat/package.nix
+++ b/pkgs/by-name/nc/nchat/package.nix
@@ -17,13 +17,13 @@
 }:
 
 let
-  version = "5.16.9";
+  version = "5.19.18";
 
   src = fetchFromGitHub {
     owner = "d99kris";
     repo = "nchat";
     tag = "v${version}";
-    hash = "sha256-Hl8LzROGn9oAV9G4hnnvDAltPte+2krEEGPNTmMzUoU=";
+    hash = "sha256-wEdFMR9I7W80MHWg9knzPKKpVIrjWgvWIsMnXcArSEA=";
   };
 
   libcgowm = buildGoModule {
@@ -31,7 +31,7 @@ let
     inherit version src;
 
     sourceRoot = "${src.name}/lib/wmchat/go";
-    vendorHash = "sha256-t7WG9xce1UC5FB6LFIT7Oacc2rO/BqZ/p5JP0AtPDoo=";
+    vendorHash = "sha256-aQbmdHGPl1N8cD6delqn5O//4jjkBWy5QLj9v3dmsDo=";
 
     buildPhase = ''
       runHook preBuild
