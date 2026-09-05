From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libjpeg_turbo: 3.1.4.1 -> 3.2.0
Date: Sat, 05 Sep 2026 03:47:15 +0000
Message-ID: <560100.patch.c803c2bef42a@nixpkgs.nixlore.dev>
In-Reply-To: <560100@nixpkgs.nixlore.dev>
References: <560100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560100/commits/c803c2bef42a589b4418b207cc55f0e837b4f18e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/libjpeg-turbo/libjpeg-turbo/releases/tag/3.2.0
diff: https://github.com/libjpeg-turbo/libjpeg-turbo/compare/3.1.4.1...3.2.0
---
 pkgs/by-name/li/libjpeg_turbo/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libjpeg_turbo/package.nix b/pkgs/by-name/li/libjpeg_turbo/package.nix
index 2e909ccb9a27..0eedf4519c29 100644
--- a/pkgs/by-name/li/libjpeg_turbo/package.nix
+++ b/pkgs/by-name/li/libjpeg_turbo/package.nix
@@ -5,6 +5,7 @@
   cmake,
   nasm,
   openjdk,
+  jna,
   enableJava ? false, # whether to build the java wrapper
   enableJpeg7 ? false, # whether to build libjpeg with v7 compatibility
   enableJpeg8 ? false, # whether to build libjpeg with v8 compatibility
@@ -32,13 +33,13 @@ assert !(enableJpeg7 && enableJpeg8); # pick only one or none, not both
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libjpeg-turbo";
-  version = "3.1.4.1";
+  version = "3.2.0";
 
   src = fetchFromGitHub {
     owner = "libjpeg-turbo";
     repo = "libjpeg-turbo";
     tag = finalAttrs.version;
-    hash = "sha256-jBajigX4/j4jG11prTPeGkTVRrRzheFL/LxgnPufzb4=";
+    hash = "sha256-SPxWCDt9hFQ8uRaaKLkpWp9oPhfcRkDBm5MarTgdmV4=";
   };
 
   patches =
@@ -66,10 +67,12 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     (lib.cmakeBool "ENABLE_STATIC" enableStatic)
     (lib.cmakeBool "ENABLE_SHARED" enableShared)
-    (lib.cmakeBool "WITH_JAVA" enableJava)
     (lib.cmakeBool "WITH_JPEG7" enableJpeg7)
     (lib.cmakeBool "WITH_JPEG8" enableJpeg8)
   ]
+  ++ lib.optionals enableJava [
+    (lib.cmakeFeature "WITH_JNA" "${jna}/share/java/jna.jar")
+  ]
   ++ lib.optionals stdenv.hostPlatform.isRiscV [
     # https://github.com/libjpeg-turbo/libjpeg-turbo/issues/428
     # https://github.com/libjpeg-turbo/libjpeg-turbo/commit/88bf1d16786c74f76f2e4f6ec2873d092f577c75
