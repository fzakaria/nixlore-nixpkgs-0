From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restish: 2.2.0 -> 2.3.0
Date: Sun, 15 Nov 2026 11:39:34 +0000
Message-ID: <588561.patch.1ff3f39373a1@nixpkgs.nixlore.dev>
In-Reply-To: <588561@nixpkgs.nixlore.dev>
References: <588561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588561/commits/1ff3f39373a18882fbcd729b4be22b7f81313179
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rest-sh/restish/releases/tag/v2.3.0
---
 pkgs/by-name/re/restish/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/re/restish/package.nix b/pkgs/by-name/re/restish/package.nix
index 6cdb5ec81a0c..7855d85d804a 100644
--- a/pkgs/by-name/re/restish/package.nix
+++ b/pkgs/by-name/re/restish/package.nix
@@ -14,7 +14,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "restish";
-  version = "2.2.0";
+  version = "2.3.0";
 
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     owner = "rest-sh";
     repo = "restish";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wGchbKSEbzr1vQlYWgUTubA1xQVcxq7iyRUIuWqVL0Y=";
+    hash = "sha256-tI4o+zkKNnFrqWFEHsNt2+03Luth9KHH+x7P+WwaGNI=";
   };
 
   vendorHash = "sha256-Y0GwgrkD09WAlmyI6Oe3Kw6L62E7QRTCIThZGXbbn74=";
@@ -46,8 +46,8 @@ buildGoModule (finalAttrs: {
   ];
 
   checkFlags = [
-    # Test requires network access and test with hard-coded version '2.0.0'
-    "-skip=TestAPISyncDiscoveryDoesNotSendAuthToCrossOriginLinkSpec|TestVersion$|TestVersionCommand"
+    # Tests require network access or use a hard-coded version string
+    "-skip=TestAPISyncDiscoveryDoesNotSendAuthToCrossOriginLinkSpec|TestCommandSurfaceHideSupportCommands|TestVersion$|TestVersionCommand"
   ];
 
   doInstallCheck = true;
