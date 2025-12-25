From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freetype: fix build for structuredAttrs
Date: Thu, 25 Dec 2025 11:54:13 +0000
Message-ID: <474082.patch.8a29c1a49dca@nixpkgs.nixlore.dev>
In-Reply-To: <474082@nixpkgs.nixlore.dev>
References: <474082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474082/commits/8a29c1a49dca2ddd54c2355d1e1243add30fe361
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freetype/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 13beff64c85a..afb049495a17 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -82,13 +82,15 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-freetype-config"
   ];
 
-  # native compiler to generate building tool
-  CC_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
-
-  # The asm for armel is written with the 'asm' keyword.
-  CFLAGS =
-    lib.optionalString stdenv.hostPlatform.isAarch32 "-std=gnu99"
-    + lib.optionalString stdenv.hostPlatform.is32bit " -D_FILE_OFFSET_BITS=64";
+  env = {
+    # native compiler to generate building tool
+    CC_BUILD = "${buildPackages.stdenv.cc}/bin/cc";
+
+    # The asm for armel is written with the 'asm' keyword.
+    CFLAGS =
+      lib.optionalString stdenv.hostPlatform.isAarch32 "-std=gnu99"
+      + lib.optionalString stdenv.hostPlatform.is32bit " -D_FILE_OFFSET_BITS=64";
+  };
 
   enableParallelBuilding = true;
 
