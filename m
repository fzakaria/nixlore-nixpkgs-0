From: "weriomat" <engel@weriomat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgmatic: add sqlite binaries if required
Date: Thu, 25 Dec 2025 21:54:15 +0000
Message-ID: <474200.patch.490d1e55cfd4@nixpkgs.nixlore.dev>
In-Reply-To: <474200@nixpkgs.nixlore.dev>
References: <474200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474200/commits/490d1e55cfd4a82a7f2fd4b4d04bb4715cd358d5
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/borgmatic.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index 21f9c5eea46b..d2d2bcbd7f84 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -54,6 +54,16 @@ let
         }
         // d
       ) s.mysql_databases;
+    })
+    // (lib.optionalAttrs (s ? sqlite_databases && s.sqlite_databases != [ ]) {
+      sqlite_databases = map (
+        d:
+        {
+          sqlite_command = lib.getExe pkgs.sqlite;
+          sqlite_restore_command = lib.getExe pkgs.sqlite;
+        }
+        // d
+      ) s.sqlite_databases;
     });
 
   repository =
