From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] julius: fix build with CMake 4.5
Date: Tue, 24 Nov 2026 01:01:55 +0000
Message-ID: <592368.patch.74b917a593e6@nixpkgs.nixlore.dev>
In-Reply-To: <592368@nixpkgs.nixlore.dev>
References: <592368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592368/commits/74b917a593e6a5f9fb922e860d42524ef36d92d7
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../julius/fix-macos-install-cmake-4.5.patch  | 26 +++++++++++++++++++
 pkgs/by-name/ju/julius/package.nix            |  3 +++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/ju/julius/fix-macos-install-cmake-4.5.patch

diff --git a/pkgs/by-name/ju/julius/fix-macos-install-cmake-4.5.patch b/pkgs/by-name/ju/julius/fix-macos-install-cmake-4.5.patch
new file mode 100644
index 000000000000..485e31527f18
--- /dev/null
+++ b/pkgs/by-name/ju/julius/fix-macos-install-cmake-4.5.patch
@@ -0,0 +1,26 @@
+From 9867661f37dda264b24abcc6309e3cab736c63de Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 23 Nov 2026 21:48:51 -0300
+Subject: [PATCH] Fix macOS install with CMake 4.5
+
+CMake 4.5 rejects the BUNDLE and DESTINATION arguments to install(CODE), which earlier versions ignored.
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index dd35061..ca85793 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -777,7 +777,7 @@ if(APPLE AND NOT ${TARGET_PLATFORM} STREQUAL "ios")
+     install(CODE "
+         include(BundleUtilities)
+         fixup_bundle(${CMAKE_BINARY_DIR}/${PROJECT_NAME}.app \"${LIBS}\" \"${DIRS}\")
+-    " BUNDLE DESTINATION ${CMAKE_BINARY_DIR})
++    ")
+ 
+     # perform ad-hoc codesigning
+ 	set(codesignCommand "codesign --verbose=4 --force --deep --options=runtime --timestamp=none --sign -")
+-- 
+2.56.0
+
diff --git a/pkgs/by-name/ju/julius/package.nix b/pkgs/by-name/ju/julius/package.nix
index 77f8f32e8394..7de16cc4ea9a 100644
--- a/pkgs/by-name/ju/julius/package.nix
+++ b/pkgs/by-name/ju/julius/package.nix
@@ -27,6 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
     # This fixes the darwin bundle generation, sets min. deployment version
     # and patches SDL2_mixer include
     ./darwin-fixes.patch
+    # CMake 4.5 rejects the extra arguments to install(CODE)
+    # https://github.com/bvschaik/julius/pull/806
+    ./fix-macos-install-cmake-4.5.patch
   ];
 
   nativeBuildInputs = [
