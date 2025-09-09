From: "arcstur" <arcstur@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openrefine: 3.9.3 -> 3.9.5
Date: Tue, 09 Sep 2025 19:07:06 +0000
Message-ID: <441559.patch.69d9508d780c@nixpkgs.nixlore.dev>
In-Reply-To: <441559@nixpkgs.nixlore.dev>
References: <441559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441559/commits/69d9508d780ca87c922be52aef21e1a2b6f5241f
X-GitHub-Login: arcstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/OpenRefine/OpenRefine/releases/tag/3.9.5
---
 pkgs/applications/science/misc/openrefine/default.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/misc/openrefine/default.nix b/pkgs/applications/science/misc/openrefine/default.nix
index 840e76c1fc5a..22852f99116c 100644
--- a/pkgs/applications/science/misc/openrefine/default.nix
+++ b/pkgs/applications/science/misc/openrefine/default.nix
@@ -11,12 +11,12 @@
 }:
 
 let
-  version = "3.9.3";
+  version = "3.9.5";
   src = fetchFromGitHub {
     owner = "openrefine";
     repo = "openrefine";
     rev = version;
-    hash = "sha256-wV5ur31JEGcMSLRHQq/H6GlsdpEzTH6ZxBkE9Sj6TkU=";
+    hash = "sha256-548vOJf0mlk1AuuMjEXpsiVjft6UbJrUxh5mSca8Xbw=";
   };
 
   npmPkg = buildNpmPackage {
@@ -55,7 +55,7 @@ maven.buildMavenPackage {
 
   mvnJdk = jdk;
   mvnParameters = "-pl !packaging";
-  mvnHash = "sha256-pAL+Zhm0qnE1vEvivlXt2cIzIoPFoge5CRrsbfIoGNs=";
+  mvnHash = "sha256-SV5nfyUeyRul/YfZZXor8O37ARdCtKkrHCLzQrmr96s=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -122,7 +122,10 @@ maven.buildMavenPackage {
     description = "Power tool for working with messy data and improving it";
     homepage = "https://openrefine.org";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ ris ];
+    maintainers = with maintainers; [
+      ris
+      arcstur
+    ];
     sourceProvenance = with sourceTypes; [
       fromSource
       binaryBytecode # maven dependencies
