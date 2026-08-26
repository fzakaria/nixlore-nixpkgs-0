From: "Michael Schneider" <michael@m1-s.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pgbackrest: make the SFTP key reachable by postgres
Date: Wed, 26 Aug 2026 09:30:05 +0000
Message-ID: <556686.patch.08932bc95b96@nixpkgs.nixlore.dev>
In-Reply-To: <556686@nixpkgs.nixlore.dev>
References: <556686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556686/commits/08932bc95b96e589b8dd8920c06e3feff69c4e53
X-GitHub-Login: m1-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually, the key to the SFTP repository sits in the home directory of
the pgBackRest user. By default this has mode 700 which means its not
accessible by the postgres user. However, postgres needs to access the
key when running archive-push or archive-get. So this PR changes the
mode on the home directory of the pgBackRest user to 710 so that the
postgres user (who is in the pgBackRest group) can navigate the home
directory.

The sftp test worked around this by setting chmod 770 ~ explicitly.
Since this is now covered by the nixos module, the test only needs to
set the permission on the key file itself.

Assisted-by: Claude Code (Claude Opus 5)
---
 nixos/modules/services/backup/pgbackrest.nix | 3 +++
 nixos/tests/pgbackrest/sftp.nix              | 2 +-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/pgbackrest.nix b/nixos/modules/services/backup/pgbackrest.nix
index bb5c45604926..8822a41f367b 100644
--- a/nixos/modules/services/backup/pgbackrest.nix
+++ b/nixos/modules/services/backup/pgbackrest.nix
@@ -396,6 +396,9 @@ in
           useDefaultShell = true;
           createHome = true;
           home = cfg.repos.localhost.path or "/var/lib/pgbackrest";
+          # share access to the SFTP key with the pgBackRest group,
+          # e.g. the postgresql user
+          homeMode = lib.mkIf config.services.postgresql.enable "710";
         };
         users.groups.pgbackrest = { };
 
diff --git a/nixos/tests/pgbackrest/sftp.nix b/nixos/tests/pgbackrest/sftp.nix
index efc2b2b7aa69..2e1797305fec 100644
--- a/nixos/tests/pgbackrest/sftp.nix
+++ b/nixos/tests/pgbackrest/sftp.nix
@@ -73,7 +73,7 @@ in
         HOME="/var/lib/pgbackrest"
         cat ${snakeOilPrivateKey} > ~/sftp_key
         chown -R pgbackrest:pgbackrest ~/sftp_key
-        chmod 770 ~
+        chmod 640 ~/sftp_key
       """))
 
       with subtest("backup/restore works with local instance/remote repo (SFTP)"):
