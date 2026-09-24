From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.postgresql.wal2json: fix broken test
Date: Thu, 24 Sep 2026 05:32:05 +0000
Message-ID: <566397.patch.9d5173db3134@nixpkgs.nixlore.dev>
In-Reply-To: <566397@nixpkgs.nixlore.dev>
References: <566397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566397/commits/9d5173db3134f69bb98dd158e12ed8a921262313
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 nixos/tests/postgresql/wal2json.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/tests/postgresql/wal2json.nix b/nixos/tests/postgresql/wal2json.nix
index 511b1a7a2e8c..e1f8cf248c54 100644
--- a/nixos/tests/postgresql/wal2json.nix
+++ b/nixos/tests/postgresql/wal2json.nix
@@ -22,6 +22,7 @@ let
               wal_level = "logical";
               max_replication_slots = "10";
               max_wal_senders = "10";
+              output_plugin_libraries = "wal2json";
             };
           };
         };
