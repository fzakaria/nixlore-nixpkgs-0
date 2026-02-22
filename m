From: "Letgamer" <alexstephan005@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: cli improvements
Date: Sun, 22 Feb 2026 21:24:26 +0000
Message-ID: <493135.patch.d92a6d8fa948@nixpkgs.nixlore.dev>
In-Reply-To: <493135@nixpkgs.nixlore.dev>
References: <493135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493135/commits/d92a6d8fa948b7f4f927d2383a7cac7498d245e7
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add additional CLI Flags do disable false positive JRE Popups and everything related to updation
---
 pkgs/by-name/bu/burpsuite/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index 9a32820150af..f50d4c3ae357 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   buildFHSEnv,
   fetchurl,
@@ -8,6 +9,7 @@
 
   # Either "community" or "pro"
   iconName ? "community",
+  licenseAccepted ? config.burpsuite.accept_license or false,
 }:
 assert lib.assertMsg (
   iconName == "pro" || iconName == "community"
@@ -45,7 +47,9 @@ in
 buildFHSEnv {
   inherit pname version;
 
-  runScript = "${lib.getExe jdk} -jar ${src}";
+  runScript =
+    "${lib.getExe jdk} -jar ${src} --suppress-jre-check --disable-check-for-updates-dialog --disable-auto-update"
+    + lib.optionalString licenseAccepted " --i-accept-the-license-agreement";
 
   targetPkgs =
     pkgs: with pkgs; [
