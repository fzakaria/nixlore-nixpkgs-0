From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/php-fpm: socket activate all units
Date: Mon, 19 Jan 2026 04:25:31 +0000
Message-ID: <481526.patch.707004f10352@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526/commits/707004f1035262185dfc465f708dbbafc57ec141
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-servers/phpfpm/default.nix   | 24 ++++++++++++++++++-
 nixos/tests/php/fpm.nix                       |  2 +-
 2 files changed, 24 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
index 34845589fabe..d3c4feedf4c6 100644
--- a/nixos/modules/services/web-servers/phpfpm/default.nix
+++ b/nixos/modules/services/web-servers/phpfpm/default.nix
@@ -272,9 +272,30 @@ in
 
     systemd.targets.phpfpm = {
       description = "PHP FastCGI Process manager pools target";
-      wantedBy = [ "multi-user.target" ];
     };
 
+    systemd.sockets = mapAttrs' (
+      pool: poolOpts:
+      nameValuePair "phpfpm-${pool}" {
+        description = "PHP FastCGI Process Manager socket for pool ${pool}";
+        documentation = [ "man:php-fpm(8)" ];
+        wantedBy = [ "sockets.target" ];
+        socketConfig = {
+          ListenStream = poolOpts.socket;
+          SocketUser = poolOpts.settings."listen.owner" or poolOpts.settings.user;
+          SocketGroup = poolOpts.settings."listen.group" or poolOpts.settings.group;
+          SocketMode = poolOpts.settings."listen.mode" or "0660";
+        }
+        // lib.optionalAttrs (poolOpts.settings ? "listen.allowed_clients") {
+          IPAddressDeny = "any";
+          IPAddressAllow = lib.splitString "," poolOpts.settings."listen.allowed_clients";
+        }
+        // lib.optionalAttrs (poolOpts.settings ? "listen.backlog") {
+          Backlog = poolOpts.settings."listen.backlog";
+        };
+      }
+    ) cfg.pools;
+
     systemd.services = mapAttrs' (
       pool: poolOpts:
       nameValuePair "phpfpm-${pool}" {
@@ -283,6 +304,7 @@ in
         wantedBy = [ "phpfpm.target" ];
         partOf = [ "phpfpm.target" ];
         documentation = [ "man:php-fpm(8)" ];
+        environment.FPM_SOCKETS = "${poolOpts.socket}=3";
         serviceConfig =
           let
             cfgFile = fpmCfgFile pool poolOpts;
diff --git a/nixos/tests/php/fpm.nix b/nixos/tests/php/fpm.nix
index 21336ade042b..928ab34f5ac2 100644
--- a/nixos/tests/php/fpm.nix
+++ b/nixos/tests/php/fpm.nix
@@ -50,7 +50,7 @@
     { ... }:
     ''
       machine.wait_for_unit("nginx.service")
-      machine.wait_for_unit("phpfpm-foobar.service")
+      machine.wait_for_unit("phpfpm-foobar.socket")
 
       # Check so we get an evaluated PHP back
       response = machine.succeed("curl -fvvv -s http://127.0.0.1:80/")
