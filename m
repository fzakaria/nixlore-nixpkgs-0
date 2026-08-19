From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] nixosTests.taskchampion-sync-server: fix since DynamicUser
Date: Wed, 19 Aug 2026 10:13:19 +0000
Message-ID: <554240.patch.7261c081a267@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/7261c081a2670511edeb65ff57e65172c5109a21
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed since 95fc26d18a19207b20acfee182db120efc36d1d3 (#494338)
---
 nixos/tests/taskchampion-sync-server.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/taskchampion-sync-server.nix b/nixos/tests/taskchampion-sync-server.nix
index 489b28a12a2b..8e73fe4ea12a 100644
--- a/nixos/tests/taskchampion-sync-server.nix
+++ b/nixos/tests/taskchampion-sync-server.nix
@@ -42,6 +42,13 @@
 
       # Useful for debugging
       client.copy_from_machine("/root/.task", "client")
-      server.copy_from_machine("${cfg.dataDir}", "server")
+      server.copy_from_machine(
+          # Ever since DynamicUser defaults to true[1], dataDir is a symlink
+          # into /var/lib/private, and symlink resolving is needed.
+          #
+          # [1]: https://github.com/NixOS/nixpkgs/commit/95fc26d18a19207b20acfee182db120efc36d1d3
+          server.succeed("readlink -f ${cfg.dataDir}").strip(),
+          "server",
+      )
     '';
 }
