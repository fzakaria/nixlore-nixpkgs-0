From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julius: fetch CMake 4.5 fix from upstream
Date: Tue, 24 Nov 2026 08:34:42 +0000
Message-ID: <592483.patch.3bfe245a457b@nixpkgs.nixlore.dev>
In-Reply-To: <592483@nixpkgs.nixlore.dev>
References: <592483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592483/commits/3bfe245a457b1cdcd930936bb6a3d1085236aa9e
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../julius/fix-macos-install-cmake-4.5.patch  | 26 -------------------
 pkgs/by-name/ju/julius/package.nix            |  7 +++--
 2 files changed, 5 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/ju/julius/fix-macos-install-cmake-4.5.patch

diff --git a/pkgs/by-name/ju/julius/fix-macos-install-cmake-4.5.patch b/pkgs/by-name/ju/julius/fix-macos-install-cmake-4.5.patch
deleted file mode 100644
index 485e31527f18..000000000000
--- a/pkgs/by-name/ju/julius/fix-macos-install-cmake-4.5.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 9867661f37dda264b24abcc6309e3cab736c63de Mon Sep 17 00:00:00 2001
-From: Rafael Ieda <git@ieda.me>
-Date: Mon, 23 Nov 2026 21:48:51 -0300
-Subject: [PATCH] Fix macOS install with CMake 4.5
-
-CMake 4.5 rejects the BUNDLE and DESTINATION arguments to install(CODE), which earlier versions ignored.
----
- CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index dd35061..ca85793 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -777,7 +777,7 @@ if(APPLE AND NOT ${TARGET_PLATFORM} STREQUAL "ios")
-     install(CODE "
-         include(BundleUtilities)
-         fixup_bundle(${CMAKE_BINARY_DIR}/${PROJECT_NAME}.app \"${LIBS}\" \"${DIRS}\")
--    " BUNDLE DESTINATION ${CMAKE_BINARY_DIR})
-+    ")
- 
-     # perform ad-hoc codesigning
- 	set(codesignCommand "codesign --verbose=4 --force --deep --options=runtime --timestamp=none --sign -")
--- 
-2.56.0
-
diff --git a/pkgs/by-name/ju/julius/package.nix b/pkgs/by-name/ju/julius/package.nix
index 7de16cc4ea9a..a2ad4009d5c4 100644
--- a/pkgs/by-name/ju/julius/package.nix
+++ b/pkgs/by-name/ju/julius/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   SDL2,
   SDL2_mixer,
   cmake,
@@ -28,8 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     # and patches SDL2_mixer include
     ./darwin-fixes.patch
     # CMake 4.5 rejects the extra arguments to install(CODE)
-    # https://github.com/bvschaik/julius/pull/806
-    ./fix-macos-install-cmake-4.5.patch
+    (fetchpatch {
+      url = "https://github.com/bvschaik/julius/commit/9867661f37dda264b24abcc6309e3cab736c63de.patch";
+      hash = "sha256-fyr4ePPDMQFtSnrDD1FDUYnKwoz85GcQfMx5YytlbmU=";
+    })
   ];
 
   nativeBuildInputs = [
