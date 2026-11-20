From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zxing: modernize
Date: Fri, 20 Nov 2026 00:02:09 +0000
Message-ID: <590673.patch.db078c8fab42@nixpkgs.nixlore.dev>
In-Reply-To: <590673@nixpkgs.nixlore.dev>
References: <590673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590673/commits/db078c8fab42c84782f5ec2e69f7a6396776a93f
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxing/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/zx/zxing/package.nix b/pkgs/by-name/zx/zxing/package.nix
index b4b1409f11cf..24144aa0294e 100644
--- a/pkgs/by-name/zx/zxing/package.nix
+++ b/pkgs/by-name/zx/zxing/package.nix
@@ -6,20 +6,20 @@
   makeWrapper,
 }:
 
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   pname = "zxing";
   version = "3.5.4";
 
   src = fetchFromGitHub {
     owner = "zxing";
     repo = "zxing";
-    tag = "zxing-${version}";
+    tag = "zxing-${finalAttrs.version}";
     hash = "sha256-D+ZKfDa406RIaTRhH9yXxgP8EpGe0iQU9CqkOMC4UdE=";
   };
 
   mvnHash = "sha256-n5Q/EbWlKsKwDkCDrZPlHB8QVWECSPClxevhsZBjNDU=";
 
-  sourceRoot = "${src.name}/javase";
+  sourceRoot = "${finalAttrs.src.name}/javase";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -28,7 +28,7 @@ maven.buildMavenPackage rec {
   installPhase = ''
     runHook preInstall
 
-    local -r jar="javase-${version}-jar-with-dependencies.jar"
+    local -r jar="javase-${finalAttrs.version}-jar-with-dependencies.jar"
     local -r libs="$out/lib/java"
     local -r java="$out/bin/java-zxing"
     local -r zxing="$out/bin/zxing"
@@ -52,7 +52,7 @@ maven.buildMavenPackage rec {
   '';
 
   meta = {
-    changelog = "https://github.com/zxing/zxing/releases/tag/zxing-${version}";
+    changelog = "https://github.com/zxing/zxing/releases/tag/${finalAttrs.src.tag}";
     description = "1D and 2D code reading library";
     sourceProvenance = with lib.sourceTypes; [
       binaryBytecode
@@ -64,4 +64,4 @@ maven.buildMavenPackage rec {
     platforms = lib.platforms.linux;
     homepage = "https://github.com/zxing/zxing";
   };
-}
+})
