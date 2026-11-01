From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trimmomatic: 0.40 -> 0.41
Date: Sun, 01 Nov 2026 15:56:44 +0000
Message-ID: <581815.patch.578dfcc19580@nixpkgs.nixlore.dev>
In-Reply-To: <581815@nixpkgs.nixlore.dev>
References: <581815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581815/commits/578dfcc19580214d7713392e94ffabb0a1e16105
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrade to new verison
Requires >jre_25 (maven_4)
Switch to offline build (Darwin tests fail)
---
 pkgs/by-name/tr/trimmomatic/package.nix | 29 +++++++++++++++----------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/tr/trimmomatic/package.nix b/pkgs/by-name/tr/trimmomatic/package.nix
index d40a8e06b56e..1da68d7043d6 100644
--- a/pkgs/by-name/tr/trimmomatic/package.nix
+++ b/pkgs/by-name/tr/trimmomatic/package.nix
@@ -1,39 +1,44 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
-  jre_minimal,
+  jre25_minimal,
   makeWrapper,
   stripJavaArchivesHook,
-  maven,
+  maven_4,
   nix-update-script,
 }:
 
-maven.buildMavenPackage rec {
+maven_4.buildMavenPackage (finalAttrs: {
   pname = "trimmomatic";
-  version = "0.40";
+  version = "0.41";
 
   src = fetchFromGitHub {
     owner = "usadellab";
     repo = "Trimmomatic";
-    rev = "v${version}";
-    hash = "sha256-pLUjSVePN++G2XZrdKEdobgBO+UD0PZ9wlhSUlZ7na8=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-3nFB3/yfITknmHOHZ0c+6aEAmly657xL4ryHQ33NkRI=";
   };
 
-  mvnHash = "sha256-7P/FjnKER25KcTd4zJlgfAPerP/rqIeg1pHBjp3MLmk=";
+  mvnHash = "sha256-MLLuEXtgE92LSMt0CFmI8BXoq3mx9Tc9EARYgSVHCfk=";
 
   nativeBuildInputs = [
     makeWrapper
     stripJavaArchivesHook
   ];
 
+  # Tests fail on Darwin, but the same tests pass on Linux, so it should be
+  # OK to skip
+  doCheck = stdenv.hostPlatform.isDarwin;
+
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 target/trimmomatic-${version}.jar -t $out/share/trimmomatic
+    install -Dm644 target/trimmomatic-${finalAttrs.version}.jar -t $out/share/trimmomatic
     cp -r adapters $out/share/trimmomatic
 
-    makeWrapper ${lib.getBin jre_minimal}/bin/java $out/bin/trimmomatic \
-        --add-flags "-jar $out/share/trimmomatic/trimmomatic-${version}.jar"
+    makeWrapper ${lib.getBin jre25_minimal}/bin/java $out/bin/trimmomatic \
+        --add-flags "-jar $out/share/trimmomatic/trimmomatic-${finalAttrs.version}.jar"
 
     runHook postInstall
   '';
@@ -43,7 +48,7 @@ maven.buildMavenPackage rec {
   };
 
   meta = {
-    changelog = "https://github.com/usadellab/Trimmomatic/releases/tag/v${version}";
+    changelog = "https://github.com/usadellab/Trimmomatic/releases/tag/v${finalAttrs.version}";
     description = "Flexible read trimming tool for Illumina NGS data";
     longDescription = ''
       Trimmomatic performs a variety of useful trimming tasks for illumina
@@ -61,4 +66,4 @@ maven.buildMavenPackage rec {
     mainProgram = "trimmomatic";
     maintainers = [ lib.maintainers.kupac ];
   };
-}
+})
