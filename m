From: "Benedikt Ritter" <beneritter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] maven: add passthru.updateScript
Date: Mon, 23 Nov 2026 08:31:36 +0000
Message-ID: <592019.patch.48a75c4ddf3f@nixpkgs.nixlore.dev>
In-Reply-To: <592019@nixpkgs.nixlore.dev>
References: <592019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592019/commits/48a75c4ddf3f398e739d9ae4d2b40400f43f4b85
X-GitHub-Login: britter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses the GitHub atom feed to identify new releases.
Requires a regex to prevent 4.x releases from matching.

Assisted-By: OpenCode (GLM-5.3-Flash)
---
 pkgs/by-name/ma/maven/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
index 4093f4d7f538..082ed1c4db12 100644
--- a/pkgs/by-name/ma/maven/package.nix
+++ b/pkgs/by-name/ma/maven/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   jdk_headless,
   makeWrapper,
+  nix-update-script,
   stdenvNoCC,
   testers,
 }:
@@ -69,6 +70,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
       buildMavenPackage = mkBuildMavenPackage finalAttrs.finalPackage;
 
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--url"
+          "https://github.com/apache/maven"
+          "--version-regex"
+          "maven-(3\\..*)"
+        ];
+      };
+
       tests = {
         version = testers.testVersion {
           package = finalAttrs.finalPackage;
