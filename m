From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] postgresql: implement streaming backup contract consumer
Date: Sun, 10 Aug 2025 13:48:16 +0000
Message-ID: <432529.patch.683ce9c886d0@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/683ce9c886d02caabe6ff050af0d9a791ac8aa3c
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/postgresql.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
index f4b309fbe4b6..0f90571cd39c 100644
--- a/nixos/modules/services/databases/postgresql.nix
+++ b/nixos/modules/services/databases/postgresql.nix
@@ -627,6 +627,10 @@ in
           this value would lead to breakage while setting up databases.
         '';
       };
+
+      streamingBackup = mkOption {
+        type = config.contracts.streamingBackup.consumer;
+      };
     };
 
   };
@@ -957,6 +961,18 @@ in
         ) cfg.ensureUsers}
       '';
     };
+
+    services.postgresql.streamingBackup = {
+      input.backupName = "postgres.sql";
+
+      input.backupCmd = ''
+        ${pkgs.sudo}/bin/sudo -u ${cfg.superUser} ${pkgs.postgresql}/bin/pg_dumpall -U ${cfg.superUser} | ${pkgs.gzip}/bin/gzip --rsyncable
+      '';
+
+      input.restoreCmd = ''
+        ${pkgs.gzip}/bin/gunzip | ${pkgs.sudo}/bin/sudo -u ${cfg.superUser} ${pkgs.postgresql}/bin/psql postgres -U ${cfg.superUser}
+      '';
+    };
   };
 
   meta.doc = ./postgresql.md;
