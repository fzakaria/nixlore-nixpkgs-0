From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] nixos/netbox: allow opt-out from local postgres and redis
Date: Sat, 13 Jun 2026 19:52:17 +0000
Message-ID: <531455.patch.5bab8a265b7a@nixpkgs.nixlore.dev>
In-Reply-To: <531455@nixpkgs.nixlore.dev>
References: <531455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531455/commits/5bab8a265b7a195df3e5fb133190ffb7fc61b1a9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is important, because now users can easily understand that the
module takes care of these things, and opt-out if needed.
---
 nixos/modules/services/web-apps/netbox.nix | 23 ++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
index 37a0f76257b7..584b159309f8 100644
--- a/nixos/modules/services/web-apps/netbox.nix
+++ b/nixos/modules/services/web-apps/netbox.nix
@@ -392,6 +392,25 @@ in
       '';
     };
 
+    redis.createLocally = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to enable and set up a Redis database for NetBox locally.
+      '';
+    };
+
+    postgresql.createLocally = mkOption {
+      type = types.bool;
+      default = true;
+      description = ''
+        Whether to enable and set up PostgreSQL locally.
+
+        This will automatically created a database and a local user, that can
+        authenticate over Unix domain sockets with `SO_PEERCRED`.
+      '';
+    };
+
     package = lib.mkOption {
       type = types.package;
       default =
@@ -523,9 +542,9 @@ in
   config = lib.mkIf cfg.enable {
     services.netbox.plugins = lib.mkIf enableLDAP (ps: [ ps.django-auth-ldap ]);
 
-    services.redis.servers.netbox.enable = true;
+    services.redis.servers.netbox.enable = cfg.redis.createLocally;
 
-    services.postgresql = {
+    services.postgresql = lib.mkIf cfg.postgresql.createLocally {
       enable = true;
       ensureDatabases = [ "netbox" ];
       ensureUsers = [
