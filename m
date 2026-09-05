From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libjpeg_turbo: clean up cmakeFlags with cmakeBool
Date: Sat, 05 Sep 2026 03:47:14 +0000
Message-ID: <560100.patch.38cf8accb305@nixpkgs.nixlore.dev>
In-Reply-To: <560100@nixpkgs.nixlore.dev>
References: <560100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560100/commits/38cf8accb3051012c89db319874b8f588f19a692
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current way of adding flags conditionally feels needlessly confusing
when cmake has perfectly fine functionality to take booleans.
---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index 0181dabd9757..2e909ccb9a27 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -64,22 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    "-DENABLE_STATIC=${if enableStatic then "1" else "0"}"
-    "-DENABLE_SHARED=${if enableShared then "1" else "0"}"
-  ]
-  ++ lib.optionals enableJava [
-    "-DWITH_JAVA=1"
-  ]
-  ++ lib.optionals enableJpeg7 [
-    "-DWITH_JPEG7=1"
-  ]
-  ++ lib.optionals enableJpeg8 [
-    "-DWITH_JPEG8=1"
+    (lib.cmakeBool "ENABLE_STATIC" enableStatic)
+    (lib.cmakeBool "ENABLE_SHARED" enableShared)
+    (lib.cmakeBool "WITH_JAVA" enableJava)
+    (lib.cmakeBool "WITH_JPEG7" enableJpeg7)
+    (lib.cmakeBool "WITH_JPEG8" enableJpeg8)
   ]
   ++ lib.optionals stdenv.hostPlatform.isRiscV [
     # https://github.com/libjpeg-turbo/libjpeg-turbo/issues/428
     # https://github.com/libjpeg-turbo/libjpeg-turbo/commit/88bf1d16786c74f76f2e4f6ec2873d092f577c75
-    "-DFLOATTEST=fp-contract"
+    (lib.cmakeFeature "FLOATTEST" "fp-contract")
   ];
 
   doInstallCheck = true;
