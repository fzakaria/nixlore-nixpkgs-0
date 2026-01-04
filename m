From: "nanoyaki" <hanakretzer@nanoyaki.space>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/shoko: fix linkFarm
Date: Sun, 04 Jan 2026 18:33:05 +0000
Message-ID: <476922.patch.3af1e22efd1a@nixpkgs.nixlore.dev>
In-Reply-To: <476922@nixpkgs.nixlore.dev>
References: <476922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476922/commits/3af1e22efd1a495db5350a8e6a5bbe3454978284
X-GitHub-Login: nanoyaki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/shoko.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/shoko.nix b/nixos/modules/services/misc/shoko.nix
index 9183e14a5919..2b9ab971e212 100644
--- a/nixos/modules/services/misc/shoko.nix
+++ b/nixos/modules/services/misc/shoko.nix
@@ -16,6 +16,13 @@ let
     ;
 
   cfg = config.services.shoko;
+
+  shokoPlugins = pkgs.linkFarm "shoko-plugins" (
+    map (pkg: {
+      inherit (pkg) name;
+      path = "${pkg}/lib/${pkg.pname}";
+    }) cfg.plugins
+  );
 in
 {
   options = {
@@ -67,7 +74,7 @@ in
         ''
         + optionalString (cfg.plugins != [ ]) ''
           rm -rf "$STATE_DIRECTORY/plugins"
-          ln -s '${pkgs.linkFarmFromDrvs cfg.plugins}' "$STATE_DIRECTORY/plugins"
+          ln -s '${shokoPlugins}' "$STATE_DIRECTORY/plugins"
         '';
 
       serviceConfig = {
