From: "Scott Cowe" <62939710+ScottCowe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] itm-decode: implement suggested changed from @Bot-wxt1221
Date: Fri, 06 Feb 2026 12:45:58 +0000
Message-ID: <487611.patch.15c5c75e3bd8@nixpkgs.nixlore.dev>
In-Reply-To: <487611@nixpkgs.nixlore.dev>
References: <487611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487611/commits/15c5c75e3bd84cd2e852acb42012f3b17fff3023
X-GitHub-Login: ScottCowe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uses tag instead of rev when fetching source from github and adds changelog and platform to the meta attributes
---
 pkgs/by-name/it/itm-decode/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/it/itm-decode/package.nix b/pkgs/by-name/it/itm-decode/package.nix
index 86af51b6dfbd..34886aca8ead 100644
--- a/pkgs/by-name/it/itm-decode/package.nix
+++ b/pkgs/by-name/it/itm-decode/package.nix
@@ -11,7 +11,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "rtic-scope";
     repo = "itm";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-VYRTh3ClQ1JeKfkEmE63NzMbr22wP9sKQurwkRZiVZI=";
   };
 
@@ -30,6 +30,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "A tool to parse and dump ARM [ITM] packets";
     homepage = "https://github.com/rtic-scope/itm";
+    changelog = "https://github.com/rtic-scope/itm/releases/tag/v${finalAttrs.version}";
+    platforms = lib.platforms.all;
     license = with lib.licenses; [
       mit
       asl20
