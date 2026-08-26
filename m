From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pgbackrest: share access to logs & locks with postgres user
Date: Wed, 26 Aug 2026 10:12:52 +0000
Message-ID: <556692.patch.0285618ba45b@nixpkgs.nixlore.dev>
In-Reply-To: <556692@nixpkgs.nixlore.dev>
References: <556692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556692/commits/0285618ba45b11825dee86c69bbf501985e3ba40
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, there are 3 different lock file locations.

    All postgres commands such as archive-push and archive-get write to
postgresql's private tmpfs since it has PrivateTmp = true.
    All pgbackrest commands write to /tmp/pgbackrest.
    Then there is a special rule for restore to write to
/tmp/postgresql.

This results in pgBackRest commands not working correctly. This commit
unifies these 3 locations into a single one.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 nixos/modules/services/backup/pgbackrest.nix  | 37 +++++++++++++++++--
 2 files changed, 36 insertions(+), 3 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3d4ebebccdc4..d9ba07e4d264 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -457,6 +457,8 @@
 
 - `services.nar-serve.domain` now applies. The option was declared, but the service never got it, thus it did nothing. With it set, nar-serve serves each store path under its own sub-domain.
 
+- `services.pgbackrest` now keeps its lock files in {file}`/run/pgbackrest` instead of {file}`/tmp`, so that pgbackrest and the postgres user share access to them.
+
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
 - `services.kanidm` supports declarative entry management via [`services.kanidm.server.entryManagement.migrations`](#opt-services.kanidm.server.entryManagement.migrations) to import `person` and `group` records natively on server startup as a lightweight alternative to `services.kanidm.provision`.
diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
index c1634f62ebaf..db078619a58f 100644
--- a/nixos/modules/services/backup/pgbackrest.nix
+++ b/nixos/modules/services/backup/pgbackrest.nix
@@ -87,6 +87,20 @@ let
       default = null;
       internal = true;
     };
+
+  # Values of a path option across the global section and every command section.
+  pathsFor =
+    option:
+    lib.unique (
+      lib.filter (p: p != null) (
+        [ (cfg.settings.${option} or null) ]
+        ++ lib.mapAttrsToList (_: command: command.${option} or null) cfg.commands
+      )
+    );
+
+  # paths that need to be accessed by all members of the pgbackrest group,
+  # e.g. the postgresql user and the pgbackrest user
+  groupPaths = pathsFor "lock-path";
 in
 
 {
@@ -377,6 +391,7 @@ in
         services.pgbackrest.settings = {
           log-level-console = lib.mkDefault "info";
           log-level-file = lib.mkDefault "off";
+          lock-path = lib.mkDefault "/run/pgbackrest";
           cmd-ssh = lib.getExe pkgs.openssh;
         };
 
@@ -398,6 +413,16 @@ in
         };
         users.groups.pgbackrest = { };
 
+        # ensure groupPaths and their contents are accessible for members of
+        # the group
+        systemd.tmpfiles.settings.pgbackrest = lib.genAttrs groupPaths (_: {
+          d = {
+            user = "pgbackrest";
+            group = "pgbackrest";
+            mode = "2770";
+          };
+        });
+
         systemd.services = lib.mapAttrs (
           _:
           {
@@ -452,9 +477,15 @@ in
             user = "postgres";
           };
         };
-        # If PostgreSQL runs on the same machine, any restore will have to be done with that user.
-        # Keeping the lock file in a directory writeable by the postgres user prevents errors.
-        services.pgbackrest.commands.restore.lock-path = "/tmp/postgresql";
+        # postgresql is running with ProtectSystem=strict which disallows
+        # writing to e.g. /run. This punches holes into that so that it can
+        # write into the groupPaths as necessary.
+        systemd.services.postgresql.serviceConfig.ReadWritePaths = map (path: "-${path}") (
+          lib.unique (
+            groupPaths ++ lib.optional (cfg.repos.localhost.path or null != null) cfg.repos.localhost.path
+          )
+        );
+
         services.postgresql.identMap = ''
           postgres pgbackrest postgres
         '';
