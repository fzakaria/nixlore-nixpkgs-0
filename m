From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mucommander: unbreak on darwin
Date: Fri, 04 Dec 2026 05:14:06 +0000
Message-ID: <597343.patch.1955c4f2cbcc@nixpkgs.nixlore.dev>
In-Reply-To: <597343@nixpkgs.nixlore.dev>
References: <597343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597343/commits/1955c4f2cbcc35306ad860f75f5e95d0eaecac58
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/mu/mucommander/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mu/mucommander/package.nix b/pkgs/by-name/mu/mucommander/package.nix
index 71995d53328d..de54374fab49 100644
--- a/pkgs/by-name/mu/mucommander/package.nix
+++ b/pkgs/by-name/mu/mucommander/package.nix
@@ -27,6 +27,13 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace build.gradle \
       --replace "git = grgit.open(dir: project.rootDir)" "" \
       --replace "revision = git.head().id" "revision = '${finalAttrs.version}'"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # macAppBundle requires /usr/libexec/java_home (unavailable in sandbox)
+    substituteInPlace build.gradle \
+      --replace-fail "apply plugin: 'edu.sc.seis.macAppBundle'" ""
+    sed -i '/^macAppBundle {/,/^}/d' build.gradle
+    sed -i '/^copyToResourcesJava\.dependsOn/,/^}/d' build.gradle
   '';
 
   nativeBuildInputs = [
@@ -41,6 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   __darwinAllowLocalNetworking = true;
 
+  # Fix Gradle daemon connection inside the Darwin sandbox
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    JAVA_TOOL_OPTIONS = "-Djava.net.preferIPv4Stack=true";
+  };
+
   gradleBuildTask = "tgz";
 
   installPhase = ''
@@ -53,8 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    # last successful hydra build on darwin was in 2024
-    broken = stdenv.hostPlatform.isDarwin;
     homepage = "https://www.mucommander.com/";
     description = "Cross-platform file manager";
     license = lib.licenses.gpl3;
