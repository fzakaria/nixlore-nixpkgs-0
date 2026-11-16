From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: 2.19.2 -> 2.19.3
Date: Mon, 16 Nov 2026 04:44:09 +0000
Message-ID: <588893.patch.c404c0f7f4ee@nixpkgs.nixlore.dev>
In-Reply-To: <588893@nixpkgs.nixlore.dev>
References: <588893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588893/commits/c404c0f7f4ee0c81507504b48f25a7c44e68ca72
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* changelog: https://github.com/pocket-id/pocket-id/releases/tag/v2.19.3
* diff: https://github.com/pocket-id/pocket-id/compare/v2.19.2...v2.19.3
* use `buildGoModule` over `buildGo127Module`
---
 pkgs/by-name/po/pocket-id/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 8464d551e074..8e0ca13feeb1 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  buildGo127Module,
+  buildGoModule,
   stdenvNoCC,
   nodejs,
   pnpm_11,
@@ -12,20 +12,20 @@
   nix-update-script,
   versionCheckHook,
 }:
-buildGo127Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "pocket-id";
-  version = "2.19.2";
+  version = "2.19.3";
 
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vwl5rTWjdyGOxlGBRb4cddBotDeONRv63kLHVSU7kCw=";
+    hash = "sha256-OUMV3F9exAEQEJYndv1aToncDaMQ0ILck7RF3gBM63g=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
 
-  vendorHash = "sha256-DJqProNx+z3yPalEXzn3PAaHhREXxVE0XG8S7vZMeMk=";
+  vendorHash = "sha256-Cm/YWyByIaLgF/AVVo94kCQFncZlHafNP5aRA58rcDM=";
 
   env.CGO_ENABLED = 0;
   ldflags = [
@@ -70,7 +70,7 @@ buildGo127Module (finalAttrs: {
       inherit (finalAttrs) pname version src;
       pnpm = pnpm_11;
       fetcherVersion = 5;
-      hash = "sha256-fb02Rv/SqoJ4ufOdKqwvMpPZLO/5KTzJjscpbM3+8M8=";
+      hash = "sha256-ioO8DfAs5UgqsRdwIHYhqQv67PLOslk03k+LXd1yKXA=";
     };
 
     env.BUILD_OUTPUT_PATH = "dist";
