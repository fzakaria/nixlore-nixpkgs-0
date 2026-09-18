From: "Cryolitia PukNgae" <Cryolitia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wsjtz: 2.7.0-rc7-1.48 -> 2.0.16
Date: Fri, 18 Sep 2026 16:12:04 +0000
Message-ID: <564641.patch.5d9a92b4e8b5@nixpkgs.nixlore.dev>
In-Reply-To: <564641@nixpkgs.nixlore.dev>
References: <564641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564641/commits/5d9a92b4e8b56f5989a839d5ebab468699785907
X-GitHub-Login: fstracke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 54b83152fd5b3b4f1fc4ba9dfebc70553d369961)
---
 pkgs/by-name/ws/wsjtz/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ws/wsjtz/package.nix b/pkgs/by-name/ws/wsjtz/package.nix
index 715b1b60f03b..a18366c48128 100644
--- a/pkgs/by-name/ws/wsjtz/package.nix
+++ b/pkgs/by-name/ws/wsjtz/package.nix
@@ -1,17 +1,19 @@
 {
   lib,
-  fetchzip,
+  fetchFromGitHub,
   wsjtx,
 }:
 
 wsjtx.overrideAttrs (
   finalAttrs: old: {
     pname = "wsjtz";
-    version = "2.7.0-rc7-1.48";
+    version = "2.0.16";
 
-    src = fetchzip {
-      url = "mirror://sourceforge/wsjt-z/Source/wsjtz-${finalAttrs.version}.zip";
-      hash = "sha256-8PHbBlF0MtIgLn4HCFkbGivy8vBwg7NbvjMLaRj+4nI=";
+    src = fetchFromGitHub {
+      owner = "sq9fve";
+      repo = "wsjt-z";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-O7HHAr3am4bH4b/RldoaB9LWWhciUbDc+u+lPO60UUY=";
     };
 
     postInstall = ''
@@ -19,12 +21,9 @@ wsjtx.overrideAttrs (
       mv $out/bin/wsjtx_app_version $out/bin/wsjtz_app_version
     '';
 
-    # Source isn't available in Git.
-    passthru = lib.removeAttrs old.passthru [ "updateScript" ];
-
     meta = {
       description = "WSJT-X fork, primarily focused on automation and enhanced functionality";
-      homepage = "https://sourceforge.net/projects/wsjt-z/";
+      homepage = "https://github.com/sq9fve/wsjt-z";
       license = lib.licenses.gpl3Only;
       platforms = lib.platforms.linux;
       maintainers = with lib.maintainers; [
