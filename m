From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spirv-{headers,tools}: patch for LLVM 21
Date: Wed, 10 Sep 2025 18:20:27 +0000
Message-ID: <441848.patch.a33a3b6d79d6@nixpkgs.nixlore.dev>
In-Reply-To: <441848@nixpkgs.nixlore.dev>
References: <441848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441848/commits/a33a3b6d79d69a8c068a32bef0c7211582f0c8a3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like Debian is already doing this, although they seem to
have not yet noticed that their headers change will break the tools
without additional backports.
---
 pkgs/by-name/sp/spirv-headers/package.nix     | 26 +++++++++++++++----
 .../sp/spirv-llvm-translator/package.nix      |  8 ------
 pkgs/by-name/sp/spirv-tools/package.nix       | 25 ++++++++++++++----
 3 files changed, 41 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-headers/package.nix b/pkgs/by-name/sp/spirv-headers/package.nix
index 6a4546588bf3..3ee7045972ba 100644
--- a/pkgs/by-name/sp/spirv-headers/package.nix
+++ b/pkgs/by-name/sp/spirv-headers/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  applyPatches,
+  fetchpatch,
   cmake,
 }:
 
@@ -9,11 +11,25 @@ stdenv.mkDerivation rec {
   pname = "spirv-headers";
   version = "1.4.321.0";
 
-  src = fetchFromGitHub {
-    owner = "KhronosGroup";
-    repo = "SPIRV-Headers";
-    rev = "vulkan-sdk-${version}";
-    hash = "sha256-LRjMy9xtOErbJbMh+g2IKXfmo/hWpegZM72F8E122oY=";
+  # Several downstream derivations consume `spirv-headers.src`; apply
+  # relevant patches here rather than in the main derivation.
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "KhronosGroup";
+      repo = "SPIRV-Headers";
+      rev = "vulkan-sdk-${version}";
+      hash = "sha256-LRjMy9xtOErbJbMh+g2IKXfmo/hWpegZM72F8E122oY=";
+    };
+
+    patches = [
+      # Backport commit missing from 1.4.321.0 that is required for
+      # libclc 21 to build.
+      (fetchpatch {
+        name = "spirv-headers-add-SPV_INTEL_function_variants.patch";
+        url = "https://github.com/KhronosGroup/SPIRV-Headers/commit/9e3836d7d6023843a72ecd3fbf3f09b1b6747a9e.patch";
+        hash = "sha256-wADjOxcIXHjF735w0wUAeDbVEJR8d6UHrHS9CiOEUrA=";
+      })
+    ];
   };
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/sp/spirv-llvm-translator/package.nix b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
index 603c99035382..7fab99fbb4b6 100644
--- a/pkgs/by-name/sp/spirv-llvm-translator/package.nix
+++ b/pkgs/by-name/sp/spirv-llvm-translator/package.nix
@@ -133,13 +133,5 @@ stdenv.mkDerivation {
     license = licenses.ncsa;
     platforms = platforms.unix;
     maintainers = with maintainers; [ gloaming ];
-
-    # For the LLVM 21 build some commits to spirv-headers
-    # are required that didn't make it into the final release of 1.4.321
-    # For example: 9e3836d Add SPV_INTEL_function_variants
-    # Once spirv-headers are released again and updated on nixpkgs,
-    # this will switch over to the nixpkgs version and should no
-    # longer be broken.
-    broken = llvmMajor == "21" && lib.versionOlder spirv-headers.version "1.4.322";
   };
 }
diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index f158e801d2dd..617c66015c40 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -2,6 +2,8 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  applyPatches,
+  fetchpatch,
   cmake,
   python3,
   spirv-headers,
@@ -11,11 +13,24 @@ stdenv.mkDerivation rec {
   pname = "spirv-tools";
   version = "1.4.321.0";
 
-  src = fetchFromGitHub {
-    owner = "KhronosGroup";
-    repo = "SPIRV-Tools";
-    rev = "vulkan-sdk-${version}";
-    hash = "sha256-yAdd/mXY8EJnE0vCu0n/aVxMH9059T/7cAdB9nP1vQQ=";
+  # Several downstream derivations consume `spirv-tools.src`; apply
+  # relevant patches here rather than in the main derivation.
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "KhronosGroup";
+      repo = "SPIRV-Tools";
+      rev = "vulkan-sdk-${version}";
+      hash = "sha256-yAdd/mXY8EJnE0vCu0n/aVxMH9059T/7cAdB9nP1vQQ=";
+    };
+
+    patches = [
+      # Fix the build with the corresponding backport in the headers.
+      (fetchpatch {
+        name = "spirv-tools-SPV_INTEL_function_variants.patch";
+        url = "https://github.com/KhronosGroup/SPIRV-Tools/commit/28a883ba4c67f58a9540fb0651c647bb02883622.patch";
+        hash = "sha256-zH8wI7Ilir0FEbJ3RzHn9b29Etn7ahMUWCFz0o7R6hE=";
+      })
+    ];
   };
 
   # The cmake options are sufficient for turning on static building, but not
