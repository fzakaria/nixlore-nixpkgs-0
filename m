From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/strichliste: move cache clear to dedicated service
Date: Wed, 25 Nov 2026 00:12:25 +0000
Message-ID: <592746.patch.c7f18fed1f8f@nixpkgs.nixlore.dev>
In-Reply-To: <592746@nixpkgs.nixlore.dev>
References: <592746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592746/commits/c7f18fed1f8f37568326192489d58c3f58b485ae
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously this abused extended permissions of the php-fpm systemd unit
which now broke through proper hardening.

(cherry picked from commit 6e913859b85657dc8b7bc3c09ba282db46eb4267)
---
 .../modules/services/web-apps/strichliste.nix | 23 +++++++++++++++----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/strichliste.nix b/nixos/modules/services/web-apps/strichliste.nix
index 8aa78f62bcd0..6ea430f3b2aa 100644
--- a/nixos/modules/services/web-apps/strichliste.nix
+++ b/nixos/modules/services/web-apps/strichliste.nix
@@ -487,6 +487,24 @@ in
             "doctrine:migrations:migrate"
             "--allow-no-migration"
             "--no-interaction"
+
+          ];
+        };
+      };
+
+      systemd.services.strichliste-cache-clear = {
+        wantedBy = [ "phpfpm-strichliste.service" ];
+        before = [ "phpfpm-strichliste.service" ];
+        restartTriggers = [ settingsFile ];
+        inherit (cfg) environment;
+        serviceConfig = {
+          Type = "oneshot";
+          User = "strichliste";
+          Group = "strichliste";
+          EnvironmentFile = cfg.environmentFiles;
+          ExecStart = toString [
+            (lib.getExe cfg.packages.backend)
+            "cache:clear"
           ];
         };
       };
@@ -494,11 +512,6 @@ in
       systemd.services.phpfpm-strichliste = {
         inherit (cfg) environment;
         serviceConfig.EnvironmentFile = cfg.environmentFiles;
-        restartTriggers = [ settingsFile ];
-        preStart = toString [
-          (lib.getExe cfg.packages.backend)
-          "cache:clear"
-        ];
       };
 
       services.phpfpm.pools.strichliste = {
