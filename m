From: "Mica White" <botahamec@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/airsonic: fix user setting
Date: Thu, 26 Nov 2026 02:33:19 +0000
Message-ID: <593401.patch.a0efac77c2b7@nixpkgs.nixlore.dev>
In-Reply-To: <593401@nixpkgs.nixlore.dev>
References: <593401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593401/commits/a0efac77c2b70d51d81149cebe23a52cea4149ca
X-GitHub-Login: botahamec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/airsonic.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
index ce705146bc1f..22c0d527ebab 100644
--- a/nixos/modules/services/misc/airsonic.nix
+++ b/nixos/modules/services/misc/airsonic.nix
@@ -153,7 +153,7 @@ in
           -jar ${cfg.war}
         '';
         Restart = "always";
-        User = "airsonic";
+        User = cfg.user;
         UMask = "0022";
       };
     };
@@ -166,10 +166,9 @@ in
       };
     };
 
-    users.users.airsonic = {
+    users.users.${cfg.user} = {
       description = "Airsonic service user";
       group = "airsonic";
-      name = cfg.user;
       home = cfg.home;
       createHome = true;
       isSystemUser = true;
