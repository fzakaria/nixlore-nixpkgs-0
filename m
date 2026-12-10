From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ntfy-sh: add postgresql db backend
Date: Thu, 10 Dec 2026 15:47:12 +0000
Message-ID: <600385.patch.1a8d0295ebf1@nixpkgs.nixlore.dev>
In-Reply-To: <600385@nixpkgs.nixlore.dev>
References: <600385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600385/commits/1a8d0295ebf1330ee7f0337e34b683778a540d4f
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ntfy-sh.nix | 97 ++++++++++++++++++++++++-
 1 file changed, 94 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index 1ab23923ff84..9cea7910d707 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -1,11 +1,21 @@
 {
   config,
   lib,
+  options,
   pkgs,
   ...
 }:
 let
   cfg = config.services.ntfy-sh;
+  opt = options.services.ntfy-sh;
+
+  isSqlite = cfg.database.type == "sqlite";
+  dbURL =
+    if cfg.database.host == "localhost" then
+      # Use Unix socket connection with peer authentication by default.
+      "postgres:///${cfg.database.name}?host=/run/postgresql&user=${cfg.database.user}"
+    else
+      "postgres://${cfg.database.user}@${cfg.database.host}/${cfg.database.name}";
 
   settingsFormat = pkgs.formats.yaml { };
 in
@@ -49,6 +59,71 @@ in
       };
     };
 
+    database.type = lib.mkOption {
+      type = lib.types.enum [
+        "sqlite"
+        "postgresql"
+      ];
+
+      default = if lib.versionAtLeast config.system.stateVersion "27.05" then "postgresql" else "sqlite";
+      defaultText = lib.literalExpression ''
+        if lib.versionAtLeast config.system.stateVersion "27.05" then
+          "postgresql"
+        else
+          "sqlite";
+      '';
+
+      description = ''
+        Which database backend to use for storage.
+        The `config.services.ntfy-sh.database` are only used when a local PostgreSQL database is selected.
+
+        ::: {.note}
+        `"postgresql"` is recommended for new deployments. `"sqlite"` is the
+        backend used by legacy installations.
+        For migration to postgresql see the upstream [migration script].
+        :::
+
+        [migration script]: https://github.com/binwiederhier/ntfy/blob/main/tools/pgimport
+      '';
+    };
+
+    database.createLocally = lib.mkOption {
+      type = lib.types.bool;
+      default = true;
+      description = ''
+        Whether to create database and user on the local machine if they do not exist.
+        This includes enabling the configured database service and setting up
+        authentication for the configured user.
+      '';
+    };
+
+    database.name = lib.mkOption {
+      type = lib.types.str;
+      default = "ntfy-sh";
+      description = ''
+        Database to use for storage. Will be created automatically if it does not exist
+        and `config.${opt.database.createLocally}` is set.
+      '';
+    };
+
+    database.user = lib.mkOption {
+      type = lib.types.str;
+      default = "ntfy-sh";
+      description = ''
+        Username for database connections. This defaults to the database name so that
+        `ensureDBOwnership` works (it requires user and database names to match).
+      '';
+    };
+
+    database.host = lib.mkOption {
+      type = lib.types.str;
+      default = "localhost";
+      description = ''
+        Database host name. `localhost` is treated specially and inserts systemd
+        dependencies, other hostnames or IP addresses of the local machine do not.
+      '';
+    };
+
     settings = lib.mkOption {
       type = lib.types.submodule {
         freeformType = settingsFormat.type;
@@ -108,18 +183,34 @@ in
       };
 
       services.ntfy-sh.settings = {
-        auth-file = lib.mkDefault "/var/lib/ntfy-sh/user.db";
         listen-http =
           if cfg.nginx.enable then "[::1]:${toString cfg.nginx.port}" else lib.mkDefault "[::1]:2586";
         attachment-cache-dir = lib.mkDefault "/var/lib/ntfy-sh/attachments";
-        cache-file = lib.mkDefault "/var/lib/ntfy-sh/cache-file.db";
+
+        database-url = lib.mkIf (!isSqlite) (lib.mkDefault dbURL);
+
+        # PostgreSQL only works when cache-file, auth-file, and web-push-file are unset.
+        auth-file = lib.mkIf isSqlite (lib.mkDefault "/var/lib/ntfy-sh/user.db");
+        cache-file = lib.mkIf isSqlite (lib.mkDefault "/var/lib/ntfy-sh/cache-file.db");
+      };
+
+      services.postgresql = lib.mkIf (cfg.database.createLocally && (!isSqlite)) {
+        enable = true;
+        ensureDatabases = [ cfg.database.name ];
+        ensureUsers = [
+          {
+            name = cfg.database.user;
+            ensureDBOwnership = true;
+          }
+        ];
       };
 
       systemd.services.ntfy-sh = {
         description = "Push notifications server";
 
         wantedBy = [ "multi-user.target" ];
-        after = [ "network.target" ];
+        requires = lib.mkIf (!isSqlite) [ "postgresql.target" ];
+        after = [ "network.target" ] ++ lib.optional (!isSqlite) "postgresql.target";
 
         serviceConfig = {
           ExecStart = "${cfg.package}/bin/ntfy serve -c ${configuration}";
