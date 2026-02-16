From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] vrcx: Formatting
Date: Mon, 16 Feb 2026 12:13:13 +0000
Message-ID: <491013.patch.5eaf7a5c880b@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/5eaf7a5c880be3cc921ec4614541b9dbe7b6d838
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d68bee3e8fbf6200ecf67c91528d5b27fc0661a0)
---
 pkgs/by-name/vr/vrcx/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/vr/vrcx/package.nix b/pkgs/by-name/vr/vrcx/package.nix
index d0aad3e63b98..06d65b96c5d0 100644
--- a/pkgs/by-name/vr/vrcx/package.nix
+++ b/pkgs/by-name/vr/vrcx/package.nix
@@ -1,15 +1,15 @@
 {
   lib,
-  fetchFromGitHub,
-  buildDotnetModule,
-  dotnetCorePackages,
-  buildNpmPackage,
+  stdenv,
   nodejs_22,
   electron_39,
   makeWrapper,
-  copyDesktopItems,
+  fetchFromGitHub,
+  buildNpmPackage,
   makeDesktopItem,
-  stdenv,
+  copyDesktopItems,
+  buildDotnetModule,
+  dotnetCorePackages,
 }:
 let
   node = nodejs_22;
@@ -78,11 +78,11 @@ buildNpmPackage (finalAttrs: {
   desktopItems = [
     (makeDesktopItem {
       name = "vrcx";
-      desktopName = "VRCX";
-      comment = "Friendship management tool for VRChat";
       icon = "vrcx";
       exec = "vrcx";
       terminal = false;
+      desktopName = "VRCX";
+      comment = "Friendship management tool for VRChat";
       categories = [
         "Utility"
         "Application"
@@ -93,8 +93,8 @@ buildNpmPackage (finalAttrs: {
 
   passthru = {
     backend = buildDotnetModule {
-      pname = "${finalAttrs.pname}-backend";
       inherit (finalAttrs) version src;
+      pname = "${finalAttrs.pname}-backend";
 
       dotnet-sdk = dotnet.sdk;
       dotnet-runtime = dotnet.runtime;
