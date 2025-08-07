From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: add `prune` option to provision.datasources
Date: Thu, 07 Aug 2025 15:06:24 +0000
Message-ID: <431775.patch.c7eb566c4197@nixpkgs.nixlore.dev>
In-Reply-To: <431775@nixpkgs.nixlore.dev>
References: <431775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431775/commits/c7eb566c4197a26d5721c5f99bd9b800f10abaaf
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #430532
---
 nixos/modules/services/monitoring/grafana.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index b597adc5e2bb..2d84636d436a 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -1320,6 +1320,16 @@ in
                     type = types.int;
                   };
 
+                  prune = mkOption {
+                    default = false;
+                    type = types.bool;
+                    description = ''
+                      When `true`, provisioned datasources from this file will be deleted
+                      automatically when removed from
+                      {option}`services.grafana.provision.datasources.settings.datasources`.
+                    '';
+                  };
+
                   datasources = mkOption {
                     description = "List of datasources to insert/update.";
                     default = [ ];
