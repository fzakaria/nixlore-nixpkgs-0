From: "Rens Oliemans" <hallo@rensoliemans.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: explain persistentTimer option in borgbackups
Date: Fri, 23 Jan 2026 09:41:46 +0000
Message-ID: <482993.patch.473b779e5431@nixpkgs.nixlore.dev>
In-Reply-To: <482993@nixpkgs.nixlore.dev>
References: <482993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482993/commits/473b779e5431451a208231022ca162122944336b
X-GitHub-Login: RensOliemans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

borgbackup.nix [1] considers a backup as remote when the repo path is
not a local path and if `persistentTimer` is `true`. This commit
explains this link in the manual.

[1]: https://github.com/NixOS/nixpkgs/blob/nixos-25.11/nixos/modules/services/backup/borgbackup.nix#L199
---
 nixos/modules/services/backup/borgbackup.md | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgbackup.md b/nixos/modules/services/backup/borgbackup.md
index 42ba3cc3799a..a2e43a753712 100644
--- a/nixos/modules/services/backup/borgbackup.md
+++ b/nixos/modules/services/backup/borgbackup.md
@@ -150,9 +150,15 @@ To backup your home directory to borgbase you have to:
                 environment = { BORG_RSH = "ssh -i /run/keys/id_ed25519_borgbase"; };
                 compression = "auto,lzma";
                 startAt = "daily";
+                persistentTimer = true;
             };
           };
-        }}
+        }
+
+    The
+    [persistentTimer](https://search.nixos.org/options?show=services.borgbackup.jobs.%3Cname%3E.persistentTimer)
+    option is recommended for remote backups since this instructs the
+    backup timer to wait before the network is online.
 
 ## Vorta backup client for the desktop {#opt-services-backup-borgbackup-vorta}
 
