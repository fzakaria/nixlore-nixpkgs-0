From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] appcleaner: 3.6.8 -> 3.7
Date: Tue, 22 Sep 2026 21:38:19 +0000
Message-ID: <566011.patch.1dd103ef1ee2@nixpkgs.nixlore.dev>
In-Reply-To: <566011@nixpkgs.nixlore.dev>
References: <566011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566011/commits/1dd103ef1ee2841c9bb986787071ebaf73d94084
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/appcleaner/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/appcleaner/package.nix b/pkgs/by-name/ap/appcleaner/package.nix
index d84f642a9bc3..75e2c73e5046 100644
--- a/pkgs/by-name/ap/appcleaner/package.nix
+++ b/pkgs/by-name/ap/appcleaner/package.nix
@@ -3,14 +3,15 @@
   stdenvNoCC,
   fetchurl,
   unzip,
+  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appcleaner";
-  version = "3.6.8";
+  version = "3.7";
 
   src = fetchurl {
     url = "https://freemacsoft.net/downloads/AppCleaner_${finalAttrs.version}.zip";
-    hash = "sha256-4BL3KUQkc8IOfM4zSwAYJSHktmcupoGzSTGxgP6z1r4=";
+    hash = "sha256-PX+mFG+1falV3KQIWH/GWKwUrrhu2nkHdjrmY5fJ5l4=";
   };
   dontUnpack = true;
 
@@ -25,6 +26,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Uninstall unwanted apps";
     homepage = "https://freemacsoft.net/appcleaner";
