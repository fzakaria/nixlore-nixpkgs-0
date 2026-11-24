From: "noonamer" <github@mail.noonamer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] qui: 1.35.0 -> 1.36.1
Date: Tue, 24 Nov 2026 09:27:50 +0000
Message-ID: <592503.patch.67ef08419384@nixpkgs.nixlore.dev>
In-Reply-To: <592503@nixpkgs.nixlore.dev>
References: <592503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592503/commits/67ef08419384f3c6ea6fdd38dcc1a9869d88f83b
X-GitHub-Login: pta2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes GHSA-9c3v-4vv2-9wrf. Skip three capture tests whose fixtures are not included by Go vendoring.

(cherry picked from commit 1f8ec121799837074b504e0caaf2dd2eecf8bb9e)
---
 pkgs/by-name/qu/qui/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 9653924dc7d6..b2b6dd824f1b 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -15,12 +15,12 @@
 }:
 buildGo127Module (finalAttrs: {
   pname = "qui";
-  version = "1.35.0";
+  version = "1.36.1";
   src = fetchFromGitHub {
     owner = "autobrr";
     repo = "qui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-siNanqbdoYBPRCAznE5GrjSxdpGET6kzIVLrOsT3Yao=";
+    hash = "sha256-xsWSDXJAUHcK2x0+ljK372bB2FG4gvdr+713mypczTo=";
   };
 
   qui-web = stdenvNoCC.mkDerivation (finalAttrs': {
@@ -45,7 +45,7 @@ buildGo127Module (finalAttrs: {
         ;
       pnpm = pnpm_11;
       fetcherVersion = 4;
-      hash = "sha256-mSuYyypzioQ2H/CZG/LonTZvtZONk9gJk+5n5rJEO6I=";
+      hash = "sha256-2gDYiO/tBJMAUR93jy8L9bG1IU8/Ebv4K+g6Gs7KT5k=";
     };
 
     postBuild = ''
@@ -57,7 +57,7 @@ buildGo127Module (finalAttrs: {
     '';
   });
 
-  vendorHash = "sha256-p5dDcPhFgeA75Mi0Gv+F80H+TAQdjPqzmQSIQDMOnPQ=";
+  vendorHash = "sha256-j4KkQXCJFy+m9GG09CtPGIlBdHdsxhE/6Vn/vWr8ykQ=";
 
   preBuild = ''
     cp -r ${finalAttrs.qui-web}/* web/dist
@@ -83,8 +83,9 @@ buildGo127Module (finalAttrs: {
   '';
 
   checkFlags = [
-    # broken in sandbox for some reason
-    "-skip=TestRollback"
+    # TestRollback fails in the sandbox. The capture tests need go-qbittorrent
+    # fixtures from the module cache, which go mod vendor does not include.
+    "-skip=TestRollback|^(TestStatusRuleMatchesQBittorrent|TestCategoryAndTagRulesMatchQBittorrent|TestCapabilityTableMatchesCaptures)$"
   ];
 
   nativeInstallCheckInputs = [
