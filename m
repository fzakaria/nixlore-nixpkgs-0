From: "david" <david@glaesle.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-exporters/exportarr: honor listenAddress
Date: Fri, 20 Nov 2026 10:02:31 +0000
Message-ID: <590791.patch.2f843682d56b@nixpkgs.nixlore.dev>
In-Reply-To: <590791@nixpkgs.nixlore.dev>
References: <590791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590791/commits/2f843682d56bc2909d6a2323556ac0240b6c4d7d
X-GitHub-Login: dav354
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/prometheus/exporters/exportarr.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/exportarr.nix b/nixos/modules/services/monitoring/prometheus/exporters/exportarr.nix
index d5b076daf925..810ce1c26242 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/exportarr.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/exportarr.nix
@@ -10,6 +10,7 @@
 let
   cfg = config.services.prometheus.exporters."exportarr-${type}";
   exportarrEnvironment = (lib.mapAttrs (_: toString) cfg.environment) // {
+    INTERFACE = cfg.listenAddress;
     PORT = toString cfg.port;
     URL = cfg.url;
     API_KEY_FILE = lib.mkIf (cfg.apiKeyFile != null) "%d/api-key";
