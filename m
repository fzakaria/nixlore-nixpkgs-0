From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana: add `prune` option to provision.datasources
Date: Sun, 31 Aug 2025 17:15:15 +0000
Message-ID: <438966.patch.e1be8d8dd1a6@nixpkgs.nixlore.dev>
In-Reply-To: <438966@nixpkgs.nixlore.dev>
References: <438966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438966/commits/e1be8d8dd1a64798eeba061c0fadf19c19c15630
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #430532

(cherry picked from commit c7eb566c4197a26d5721c5f99bd9b800f10abaaf)
---
 nixos/modules/services/monitoring/grafana.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 786bad49507f..bdca4106d82c 100644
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
