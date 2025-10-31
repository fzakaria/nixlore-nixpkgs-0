From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/vaultwarden: add service dependency based on dbBackend
Date: Fri, 31 Oct 2025 13:17:05 +0000
Message-ID: <457241.patch.daf44e36326b@nixpkgs.nixlore.dev>
In-Reply-To: <457241@nixpkgs.nixlore.dev>
References: <457241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457241/commits/daf44e36326b7cc101cac85381081b730d3babf3
X-GitHub-Login: bbenno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When Vaultwarden is configured to use a PostgreSQL or MySQL backend, the
corresponding database service must be available before Vaultwarden starts.
This change adds conditional `after` and `requires` dependencies to ensure
Vaultwarden starts only after the respective database service is ready.
---
 nixos/modules/services/security/vaultwarden/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
index 5bcd5eee6324..dc38f90171e9 100644
--- a/nixos/modules/services/security/vaultwarden/default.nix
+++ b/nixos/modules/services/security/vaultwarden/default.nix
@@ -219,8 +219,15 @@ in
     users.groups.vaultwarden = { };
 
     systemd.services.vaultwarden = {
-      after = [ "network-online.target" ];
+      after = [
+        "network-online.target"
+      ]
+      ++ (lib.optionals (cfg.dbBackend == "postgresql") [ "postgresql.service" ])
+      ++ (lib.optionals (cfg.dbBackend == "mysql") [ "mysql.service" ]);
       wants = [ "network-online.target" ];
+      requires =
+        (lib.optionals (cfg.dbBackend == "postgresql") [ "postgresql.service" ])
+        ++ (lib.optionals (cfg.dbBackend == "mysql") [ "mysql.service" ]);
       path = with pkgs; [ openssl ];
       serviceConfig = {
         User = user;
