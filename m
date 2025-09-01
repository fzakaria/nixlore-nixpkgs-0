From: "averyv" <avery@averyv.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pihole-ftl: fix privacyLevel option
Date: Mon, 01 Sep 2025 20:15:40 +0000
Message-ID: <439311.patch.7f99e08ccb7e@nixpkgs.nixlore.dev>
In-Reply-To: <439311@nixpkgs.nixlore.dev>
References: <439311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439311/commits/7f99e08ccb7e4b745737607b2c7f8ca1e32f2d6c
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's currently setting the wrong TOML value
---
 nixos/modules/services/networking/pihole-ftl.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index 5a8c361adfeb..f170da405e70 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -53,7 +53,7 @@ in
         query logging.
       '';
       default = 0;
-      example = "3";
+      example = 3;
     };
 
     openFirewallDNS = mkOption {
@@ -240,7 +240,7 @@ in
       (mkDefaults {
         misc.readOnly = true; # Prevent config changes via API or CLI by default
         webserver.port = ""; # Disable the webserver by default
-        misc.privacyLevel = cfg.privacyLevel;
+        misc.privacylevel = cfg.privacyLevel;
       })
 
       # Move state files to cfg.stateDirectory
