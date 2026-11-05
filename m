From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] barman: add debtquity as maintainer
Date: Thu, 05 Nov 2026 08:13:35 +0000
Message-ID: <583510.patch.e9f940440aae@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/e9f940440aaeb6c210210b9b658bda2b608171d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* adopt package as maintainer
* clean up `meta`
---
 pkgs/by-name/ba/barman/package.nix | 38 +++++++++++++++++++++++++++---
 1 file changed, 35 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/barman/package.nix b/pkgs/by-name/ba/barman/package.nix
index 37f007680c1a..9f177a51f304 100644
--- a/pkgs/by-name/ba/barman/package.nix
+++ b/pkgs/by-name/ba/barman/package.nix
@@ -76,11 +76,43 @@ python3Packages.buildPythonApplication (finalAttrs: {
 
   meta = {
     description = "Backup and Recovery Manager for PostgreSQL";
-    homepage = "https://www.pgbarman.org/";
+    longDescription = ''
+      **Barman** (Backup and Recovery Manager) is an open-source administration
+      tool for disaster recovery of PostgreSQL servers written in Python.
+
+      The main features and goals of Barman are:
+
+      * Full hot physical backup of a PostgreSQL server
+      * Point-In-Time-Recovery (PITR)
+      * Management of multiple PostgreSQL servers
+      * Remote backup via rsync/SSH or `pg_basebackup` (including a 9.2+ standby)
+      * Support for both local and remote (via SSH) recovery
+      * Support for both WAL archiving and streaming
+      * Support for synchronous WAL streaming (“zero data loss”, RPO=0)
+      * Incremental backup and recovery
+      * Incremental backup and recovery
+      * Parallel backup and recovery
+      * Hub of WAL files for enhanced integration with standby servers
+      * Management of retention policies for backups and WAL files
+      * Server status and information
+      * Compression of WAL files (bzip2, gzip or custom)
+      * Management of base backups and WAL files through a catalogue
+      * A simple INI configuration file
+      * Totally written in Python
+      * Relocation of PGDATA and tablespaces at recovery time
+      * General and disk usage information of backups
+      * Server diagnostics for backup
+      * Integration with standard archiving tools (e.g. tar)
+      * Pre/Post backup hook scripts
+      * Local storage of metadata
+    '';
+    homepage = "https://pgbarman.org";
     changelog = "https://github.com/EnterpriseDB/barman/blob/${finalAttrs.src.tag}/RELNOTES.md";
-    mainProgram = "barman";
     license = lib.licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      debtquity
+    ];
+    mainProgram = "barman";
     platforms = lib.platforms.unix;
   };
 })
