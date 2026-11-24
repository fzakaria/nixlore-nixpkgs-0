From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augustus: fetch CMake 4.5 fix from upstream
Date: Tue, 24 Nov 2026 21:16:59 +0000
Message-ID: <592706.patch.bf2f0b068ea9@nixpkgs.nixlore.dev>
In-Reply-To: <592706@nixpkgs.nixlore.dev>
References: <592706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592706/commits/bf2f0b068ea919df58679a347d98429535016f93
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../fix-macos-install-cmake-4.5.patch         | 26 -------------------
 pkgs/by-name/au/augustus/package.nix          |  7 +++--
 2 files changed, 5 insertions(+), 28 deletions(-)
 delete mode 100644 pkgs/by-name/au/augustus/fix-macos-install-cmake-4.5.patch

diff --git a/pkgs/by-name/au/augustus/fix-macos-install-cmake-4.5.patch b/pkgs/by-name/au/augustus/fix-macos-install-cmake-4.5.patch
deleted file mode 100644
index dcedfb413762..000000000000
--- a/pkgs/by-name/au/augustus/fix-macos-install-cmake-4.5.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From fb0b19093de3c93124b2e53610726abbeda4ab0c Mon Sep 17 00:00:00 2001
-From: Rafael Ieda <git@ieda.me>
-Date: Mon, 23 Nov 2026 21:48:53 -0300
-Subject: [PATCH] Fix macOS install with CMake 4.5
-
-CMake 4.5 rejects the BUNDLE and DESTINATION arguments to install(CODE), which earlier versions ignored.
----
- CMakeLists.txt | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 17625071..ecaa3358 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -994,7 +994,7 @@ if(APPLE AND NOT ${TARGET_PLATFORM} STREQUAL "ios")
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
diff --git a/pkgs/by-name/au/augustus/package.nix b/pkgs/by-name/au/augustus/package.nix
index 9267d0dcea1d..6d3bc2bfd0b0 100644
--- a/pkgs/by-name/au/augustus/package.nix
+++ b/pkgs/by-name/au/augustus/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   cmake,
   SDL2,
   SDL2_mixer,
@@ -25,8 +26,10 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./darwin-fixes.patch
     # CMake 4.5 rejects the extra arguments to install(CODE)
-    # https://github.com/Keriew/augustus/pull/1989
-    ./fix-macos-install-cmake-4.5.patch
+    (fetchpatch {
+      url = "https://github.com/Keriew/augustus/commit/55f3c2cdf53f75818e9dfdf38efb544e6584c59a.patch";
+      hash = "sha256-VboJnLIc/sgsPJNHbwu1zVB1fbqW2JFZ/VtIyjXHZno=";
+    })
   ];
 
   nativeBuildInputs = [
