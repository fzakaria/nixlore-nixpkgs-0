From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pgbackrest: log to a file by default
Date: Wed, 26 Aug 2026 11:05:55 +0000
Message-ID: <556699.patch.6c3deeed40b7@nixpkgs.nixlore.dev>
In-Reply-To: <556699@nixpkgs.nixlore.dev>
References: <556699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556699/commits/6c3deeed40b73fbeeffa05da1c641318a722a9ed
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, we set `log-level-file = lib.mkDefault "off";`. Without logs
its hard to debug problems. This PR enables logging to file by default.
The log files need to be accessible by the pgbackrest user as well as
the postgresql user since its archive commands write logs as well.

Assisted-by: Claude Code (Claude Opus 5)
---
 .../manual/release-notes/rl-2611.section.md    |  2 ++
 nixos/modules/services/backup/pgbackrest.nix   | 18 ++++++++++++++++--
 nixos/tests/pgbackrest/sftp.nix                |  7 +++++++
 3 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 12321f458c8e..475d1f6bb443 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -227,6 +227,8 @@
 
 - `services.pgbackrest` now keeps its lock files in {file}`/run/pgbackrest` instead of {file}`/tmp`, so that pgbackrest and the postgres user share access to them.
 
+- `services.pgbackrest` now writes a log file by default, in {file}`/var/log/pgbackrest`, rotated weekly: `log-level-file` defaults to `info` instead of `off`.
+
 - `komodo` has been updated to the v2 release line (2.x). See the [upstream v1 → v2 upgrade guide](https://github.com/moghtech/komodo/releases/tag/v2.0.0).
 
 - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
index aef95bf5dff8..574327039d0d 100644
--- a/nixos/modules/services/backup/pgbackrest.nix
+++ b/nixos/modules/services/backup/pgbackrest.nix
@@ -100,7 +100,7 @@ let
 
   # paths that need to be accessed by all members of the pgbackrest group,
   # e.g. the postgresql user and the pgbackrest user
-  groupPaths = pathsFor "lock-path";
+  groupPaths = pathsFor "log-path" ++ pathsFor "lock-path";
 in
 
 {
@@ -394,7 +394,8 @@ in
       {
         services.pgbackrest.settings = {
           log-level-console = lib.mkDefault "info";
-          log-level-file = lib.mkDefault "off";
+          log-level-file = lib.mkDefault "info";
+          log-path = lib.mkDefault "/var/log/pgbackrest";
           lock-path = lib.mkDefault "/run/pgbackrest";
           cmd-ssh = lib.getExe pkgs.openssh;
         };
@@ -424,6 +425,19 @@ in
           };
         });
 
+        # pgBackRest appends to its log files and never rotates them itself.
+        services.logrotate.settings.pgbackrest = {
+          files = map (path: "${path}/*.log") (pathsFor "log-path");
+          # The log directory is group writable, which logrotate refuses to
+          # touch as root.
+          su = "pgbackrest pgbackrest";
+          frequency = "weekly";
+          rotate = 4;
+          compress = true;
+          missingok = true;
+          notifempty = true;
+        };
+
         systemd.services = lib.mapAttrs (
           _:
           {
diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
index efc2b2b7aa69..9c7aa98724e0 100644
--- a/nixos/tests/pgbackrest/sftp.nix
+++ b/nixos/tests/pgbackrest/sftp.nix
@@ -80,6 +80,9 @@ in
         primary.succeed("sudo -u pgbackrest pgbackrest --stanza=default stanza-create", timeout=10)
         primary.succeed("sudo -u pgbackrest pgbackrest --stanza=default check")
 
+        # ensure pgbackrest user could write logs
+        primary.succeed("test -s /var/log/pgbackrest/default-stanza-create.log")
+
         primary.systemctl("start pgbackrest-default-future")
 
         # corrupt cluster
@@ -88,6 +91,10 @@ in
 
         primary.succeed("sudo -u postgres pgbackrest --stanza=default restore --delta")
 
+        # ensure postgres user could write logs
+        primary.succeed("test -s /var/log/pgbackrest/default-restore.log")
+        primary.fail("grep -q ERROR /var/log/pgbackrest/*.log")
+
         primary.systemctl("start postgresql")
         primary.wait_for_unit("postgresql.target")
         assert "hello world" in primary.succeed("sudo -u postgres psql -c 'TABLE t;'")
