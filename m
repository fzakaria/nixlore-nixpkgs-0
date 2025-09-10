From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] spirv-tools: 1.4.321.0 -> 1.4.321.0-unstable-2025-06-25
Date: Wed, 10 Sep 2025 15:58:12 +0000
Message-ID: <441808.patch.6e4008fe94e8@nixpkgs.nixlore.dev>
In-Reply-To: <441808@nixpkgs.nixlore.dev>
References: <441808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441808/commits/6e4008fe94e8ac4ff46ade1a1d4a97841ee49ae2
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the build with the updated headers.
---
 pkgs/by-name/sp/spirv-tools/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sp/spirv-tools/package.nix b/pkgs/by-name/sp/spirv-tools/package.nix
index f158e801d2dd..f0b6ec2362b1 100644
--- a/pkgs/by-name/sp/spirv-tools/package.nix
+++ b/pkgs/by-name/sp/spirv-tools/package.nix
@@ -9,13 +9,16 @@
 
 stdenv.mkDerivation rec {
   pname = "spirv-tools";
-  version = "1.4.321.0";
+  version = "1.4.321.0-unstable-2025-06-25";
 
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "vulkan-sdk-${version}";
-    hash = "sha256-yAdd/mXY8EJnE0vCu0n/aVxMH9059T/7cAdB9nP1vQQ=";
+    # The SPIRV-Headers release for Vulkan SDK 1.4.321.0 is missing
+    # a PR required for LLVM 21 support in SPIRV-LLVM-Translator;
+    # return to the `vulkan-sdk-*` tags on the next stable release.
+    rev = "28a883ba4c67f58a9540fb0651c647bb02883622";
+    hash = "sha256-yRzpEBGyTr9oovsh3TUnJsR/luHNAPkotcJFWh7R1Fc=";
   };
 
   # The cmake options are sufficient for turning on static building, but not
