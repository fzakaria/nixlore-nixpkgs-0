From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spirv-headers: 1.4.321.0 -> 1.4.321.0-unstable-2025-06-24
Date: Wed, 10 Sep 2025 15:58:11 +0000
Message-ID: <441808.patch.aca6b30ddc52@nixpkgs.nixlore.dev>
In-Reply-To: <441808@nixpkgs.nixlore.dev>
References: <441808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441808/commits/aca6b30ddc5222985b3806fd7a00af953e80b241
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is required for the LLVM 21 bump.
---
 pkgs/by-name/sp/spirv-headers/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-headers/package.nix b/pkgs/by-name/sp/spirv-headers/package.nix
index 6a4546588bf3..afa892972360 100644
--- a/pkgs/by-name/sp/spirv-headers/package.nix
+++ b/pkgs/by-name/sp/spirv-headers/package.nix
@@ -7,13 +7,16 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-headers";
-  version = "1.4.321.0";
+  version = "1.4.321.0-unstable-2025-06-24";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "vulkan-sdk-${version}";
-    hash = "sha256-LRjMy9xtOErbJbMh+g2IKXfmo/hWpegZM72F8E122oY=";
+    # The release for Vulkan SDK 1.4.321.0 is missing a PR required for
+    # LLVM 21 support in SPIRV-LLVM-Translator; return to the
+    # `vulkan-sdk-*` tags on the next stable release.
+    rev = "9e3836d7d6023843a72ecd3fbf3f09b1b6747a9e";
+    hash = "sha256-N8NBAkkpOcbgap4loPJJW6E5bjG+TixCh/HN259RyjI=";
   };
 
   nativeBuildInputs = [ cmake ];
