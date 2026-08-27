From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pgbackrest: support asynchronous archiving as the postgres user
Date: Thu, 27 Aug 2026 07:19:44 +0000
Message-ID: <556939.patch.9b8e97a60c14@nixpkgs.nixlore.dev>
In-Reply-To: <556939@nixpkgs.nixlore.dev>
References: <556939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556939/commits/9b8e97a60c142643655e5b8d91308b44ddebef33
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using async archiving, e.g. commands.archive-push.archive-async =
true; additional files are written to a spool directory. Since the
archive commands are run by the postgres user, we have to give that user
access to the spool directory.
---
 nixos/modules/services/backup/pgbackrest.nix | 27 ++++++++++++++++++--
 nixos/tests/pgbackrest/sftp.nix              |  8 ++++++
 2 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
index aef95bf5dff8..33bd33570612 100644
--- a/nixos/modules/services/backup/pgbackrest.nix
+++ b/nixos/modules/services/backup/pgbackrest.nix
@@ -101,6 +101,19 @@ let
   # paths that need to be accessed by all members of the pgbackrest group,
   # e.g. the postgresql user and the pgbackrest user
   groupPaths = pathsFor "lock-path";
+
+  # only exists when archiving asynchronously
+  archiveAsync = lib.any (v: v == true || v == "y") (
+    [ (cfg.settings.archive-async or false) ]
+    ++ lib.mapAttrsToList (_: command: command.archive-async or false) cfg.commands
+  );
+
+  spoolPaths = lib.optionals archiveAsync (
+    let
+      paths = pathsFor "spool-path";
+    in
+    if paths == [ ] then [ "/var/spool/pgbackrest" ] else paths
+  );
 in
 
 {
@@ -480,13 +493,23 @@ in
         };
         # postgresql is running with ProtectSystem=strict which disallows
         # writing to e.g. /run. This punches holes into that so that it can
-        # write into the groupPaths as necessary.
+        # write into the groupPaths and the spool as necessary.
         systemd.services.postgresql.serviceConfig.ReadWritePaths = map (path: "-${path}") (
           lib.unique (
-            groupPaths ++ lib.optional (cfg.repos.localhost.path or null != null) cfg.repos.localhost.path
+            groupPaths
+            ++ spoolPaths
+            ++ lib.optional (cfg.repos.localhost.path or null != null) cfg.repos.localhost.path
           )
         );
 
+        # spool is only ever written to by postgres
+        systemd.tmpfiles.settings.pgbackrest = lib.genAttrs spoolPaths (_: {
+          d = {
+            user = "postgres";
+            group = "postgres";
+            mode = "0700";
+          };
+        });
         services.postgresql.identMap = ''
           postgres pgbackrest postgres
         '';
diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
index efc2b2b7aa69..3e4fd63f99ed 100644
--- a/nixos/tests/pgbackrest/sftp.nix
+++ b/nixos/tests/pgbackrest/sftp.nix
@@ -35,6 +35,10 @@ in
           sftp-private-key-file = "/var/lib/pgbackrest/sftp_key";
         };
 
+        # testing async archiving here. synchronous archiving is covered by
+        # ./posix.nix.
+        commands.archive-push.archive-async = true;
+
         stanzas.default.jobs.future = {
           schedule = "3000-01-01";
           type = "diff";
@@ -78,8 +82,12 @@ in
 
       with subtest("backup/restore works with local instance/remote repo (SFTP)"):
         primary.succeed("sudo -u pgbackrest pgbackrest --stanza=default stanza-create", timeout=10)
+
+        # 'check' switches a WAL segment and triggers & blocks an async push
         primary.succeed("sudo -u pgbackrest pgbackrest --stanza=default check")
 
+        assert "postgres 700" in primary.succeed("stat -c '%U %a' /var/spool/pgbackrest")
+
         primary.systemctl("start pgbackrest-default-future")
 
         # corrupt cluster
