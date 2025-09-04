From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spirv-{headers,tools}: 1.4.321.0 -> 1.4.321.0-unstable-2025-09-03
Date: Thu, 04 Sep 2025 23:19:18 +0000
Message-ID: <440272.patch.2a1fe32f3491@nixpkgs.nixlore.dev>
In-Reply-To: <440272@nixpkgs.nixlore.dev>
References: <440272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440272/commits/2a1fe32f349168950792948664698164699963d4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spirv-headers/package.nix         | 9 ++++++---
 pkgs/by-name/sp/spirv-llvm-translator/package.nix | 8 --------
 pkgs/by-name/sp/spirv-tools/package.nix           | 9 ++++++---
 3 files changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-headers/package.nix b/pkgs/by-name/sp/spirv-headers/package.nix
index 6a4546588bf3..d4274839edf9 100644
--- a/pkgs/by-name/sp/spirv-headers/package.nix
+++ b/pkgs/by-name/sp/spirv-headers/package.nix
@@ -7,13 +7,16 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-headers";
-  version = "1.4.321.0";
+  version = "1.4.321.0-unstable-2025-09-03";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "vulkan-sdk-${version}";
-    hash = "sha256-LRjMy9xtOErbJbMh+g2IKXfmo/hWpegZM72F8E122oY=";
+    # The release for Vulkan SDK 1.4.321.0 is missing commits required
+    # for LLVM 21 support in SPIRV-LLVM-Translator; return to the
+    # `vulkan-sdk-*` tags on the next stable release.
+    rev = "54ae32bce772b29a253b18583b86ab813ed1887c";
+    hash = "sha256-p973iBWBzi31JS0tlbkEb62PQjPFD6nhb2EVyXGMZ+8=";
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
index f158e801d2dd..4057fb927a5e 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -9,13 +9,16 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-tools";
-  version = "1.4.321.0";
+  version = "1.4.321.0-unstable-2025-09-03";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "vulkan-sdk-${version}";
-    hash = "sha256-yAdd/mXY8EJnE0vCu0n/aVxMH9059T/7cAdB9nP1vQQ=";
+    # The SPIRV-Headers release for Vulkan SDK 1.4.321.0 is missing
+    # commits required for LLVM 21 support in SPIRV-LLVM-Translator;
+    # return to the `vulkan-sdk-*` tags on the next stable release.
+    rev = "f6940d2b8a9dc6de805c48eb3e8bafd65118b25c";
+    hash = "sha256-s7ivu6xV94hQj2S16TyBzwBCdiV45alFldt2BXxptx8=";
   };
 
   # The cmake options are sufficient for turning on static building, but not
