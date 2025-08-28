From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mealie: add openFirewall option
Date: Thu, 28 Aug 2025 19:27:27 +0000
Message-ID: <438001.patch.0fc899c7fcc5@nixpkgs.nixlore.dev>
In-Reply-To: <438001@nixpkgs.nixlore.dev>
References: <438001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438001/commits/0fc899c7fcc5180a6fecd5d1f1c9b804bce0045d
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like many other modules in NixOS, the openFirewall option is an easy to
use option, that let's you open the port for the service in the
firewall.
---
 nixos/modules/services/web-apps/mealie.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
index e692865cb6c2..eef7b0607ffb 100644
--- a/nixos/modules/services/web-apps/mealie.nix
+++ b/nixos/modules/services/web-apps/mealie.nix
@@ -26,6 +26,14 @@ in
       description = "Port on which to serve the Mealie service.";
     };
 
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to open the port in the firewall.
+      '';
+    };
+
     settings = lib.mkOption {
       type = with lib.types; attrsOf anything;
       default = { };
@@ -103,6 +111,8 @@ in
       };
     };
 
+    networking.firewall.allowedTCPPorts = lib.mkIf cfg.openFirewall [ cfg.port ];
+
     services.mealie.settings = lib.mkIf cfg.database.createLocally {
       DB_ENGINE = "postgres";
       POSTGRES_URL_OVERRIDE = "postgresql://mealie:@/mealie?host=/run/postgresql";
