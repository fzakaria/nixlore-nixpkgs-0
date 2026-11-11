From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] appcleaner: use directoryListingUpdater
Date: Wed, 11 Nov 2026 20:32:58 +0000
Message-ID: <586894.patch.2a6e90fefd61@nixpkgs.nixlore.dev>
In-Reply-To: <586894@nixpkgs.nixlore.dev>
References: <586894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586894/commits/2a6e90fefd617ed05a93298ded1d8ac0318bce92
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ap/appcleaner/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/appcleaner/package.nix b/pkgs/by-name/ap/appcleaner/package.nix
index 9e2bff07aa55..46686bf46661 100644
--- a/pkgs/by-name/ap/appcleaner/package.nix
+++ b/pkgs/by-name/ap/appcleaner/package.nix
@@ -3,7 +3,7 @@
   stdenvNoCC,
   fetchurl,
   unzip,
-  nix-update-script,
+  directoryListingUpdater,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "appcleaner";
@@ -26,7 +26,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = directoryListingUpdater {
+    # must match the zip filename prefix (case-sensitive)
+    pname = "AppCleaner";
+    url = "https://freemacsoft.net/appcleaner/";
+  };
 
   meta = {
     description = "Uninstall unwanted apps";
