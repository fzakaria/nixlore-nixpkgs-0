From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkstyle: use finalAttrs instead of rec
Date: Sat, 02 May 2026 19:59:27 +0000
Message-ID: <515953.patch.55374620d1d6@nixpkgs.nixlore.dev>
In-Reply-To: <515953@nixpkgs.nixlore.dev>
References: <515953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515953/commits/55374620d1d6e311c9568d6fabd17a15307c6450
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkstyle/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/checkstyle/package.nix b/pkgs/by-name/ch/checkstyle/package.nix
index 03ada727ad34..1cc0604b37ae 100644
--- a/pkgs/by-name/ch/checkstyle/package.nix
+++ b/pkgs/by-name/ch/checkstyle/package.nix
@@ -7,14 +7,14 @@
   nix-update-script,
 }:
 
-maven.buildMavenPackage rec {
+maven.buildMavenPackage (finalAttrs: {
   version = "13.2.0";
   pname = "checkstyle";
 
   src = fetchFromGitHub {
     owner = "checkstyle";
     repo = "checkstyle";
-    tag = "checkstyle-${version}";
+    tag = "checkstyle-${finalAttrs.version}";
     hash = "sha256-f9jJK9zp7sm8VEn30qQA73+ynARJWY3BxbSMEppEDlk=";
   };
 
@@ -31,7 +31,7 @@ maven.buildMavenPackage rec {
     runHook preInstall
 
     mkdir -p $out/bin $out/share/checkstyle
-    install -Dm644 target/checkstyle-${version}-all.jar $out/share/checkstyle/checkstyle-all.jar
+    install -Dm644 target/checkstyle-${finalAttrs.version}-all.jar $out/share/checkstyle/checkstyle-all.jar
 
     makeWrapper ${jre}/bin/java $out/bin/checkstyle \
       --add-flags "-jar $out/share/checkstyle/checkstyle-all.jar"
@@ -50,7 +50,7 @@ maven.buildMavenPackage rec {
       Conventions, but is highly configurable.
     '';
     homepage = "https://checkstyle.org/";
-    changelog = "https://checkstyle.org/releasenotes.html#Release_${version}";
+    changelog = "https://checkstyle.org/releasenotes.html#Release_${finalAttrs.version}";
     sourceProvenance = with lib.sourceTypes; [
       fromSource
       binaryBytecode
@@ -62,4 +62,4 @@ maven.buildMavenPackage rec {
     ];
     inherit (jre.meta) platforms;
   };
-}
+})
