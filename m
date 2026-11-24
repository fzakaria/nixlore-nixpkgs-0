From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] augustus: fix build with CMake 4.5
Date: Tue, 24 Nov 2026 01:03:52 +0000
Message-ID: <592369.patch.3b55f872bbb3@nixpkgs.nixlore.dev>
In-Reply-To: <592369@nixpkgs.nixlore.dev>
References: <592369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592369/commits/3b55f872bbb37ced84e1e16c9e6f902377885570
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../fix-macos-install-cmake-4.5.patch         | 26 +++++++++++++++++++
 pkgs/by-name/au/augustus/package.nix          |  7 ++++-
 2 files changed, 32 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/au/augustus/fix-macos-install-cmake-4.5.patch

diff --git a/pkgs/by-name/au/augustus/fix-macos-install-cmake-4.5.patch b/pkgs/by-name/au/augustus/fix-macos-install-cmake-4.5.patch
new file mode 100644
index 000000000000..dcedfb413762
--- /dev/null
+++ b/pkgs/by-name/au/augustus/fix-macos-install-cmake-4.5.patch
@@ -0,0 +1,26 @@
+From fb0b19093de3c93124b2e53610726abbeda4ab0c Mon Sep 17 00:00:00 2001
+From: Rafael Ieda <git@ieda.me>
+Date: Mon, 23 Nov 2026 21:48:53 -0300
+Subject: [PATCH] Fix macOS install with CMake 4.5
+
+CMake 4.5 rejects the BUNDLE and DESTINATION arguments to install(CODE), which earlier versions ignored.
+---
+ CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 17625071..ecaa3358 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -994,7 +994,7 @@ if(APPLE AND NOT ${TARGET_PLATFORM} STREQUAL "ios")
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
diff --git a/pkgs/by-name/au/augustus/package.nix b/pkgs/by-name/au/augustus/package.nix
index 74cb050810e5..9267d0dcea1d 100644
--- a/pkgs/by-name/au/augustus/package.nix
+++ b/pkgs/by-name/au/augustus/package.nix
@@ -22,7 +22,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-UWJmxirRJJqvL4ZSjBvFepeKVvL77+WMp4YdZuFNEkg=";
   };
 
-  patches = [ ./darwin-fixes.patch ];
+  patches = [
+    ./darwin-fixes.patch
+    # CMake 4.5 rejects the extra arguments to install(CODE)
+    # https://github.com/Keriew/augustus/pull/1989
+    ./fix-macos-install-cmake-4.5.patch
+  ];
 
   nativeBuildInputs = [
     cmake
