From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.mealie: migrate to systemd-nspawn
Date: Sun, 25 Oct 2026 19:22:55 +0000
Message-ID: <578948.patch.86b704c8d400@nixpkgs.nixlore.dev>
In-Reply-To: <578948@nixpkgs.nixlore.dev>
References: <578948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578948/commits/86b704c8d4004f9f5ccc92ec9b3d14262443ba6c
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mealie.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/nixos/tests/mealie.nix b/nixos/tests/mealie.nix
index 3cb8fa23857b..f259f81d663f 100644
--- a/nixos/tests/mealie.nix
+++ b/nixos/tests/mealie.nix
@@ -9,7 +9,7 @@
     ];
   };
 
-  nodes =
+  containers =
     let
       sqlite = {
         services.mealie = {
@@ -99,12 +99,8 @@
 
     postgres.start()
     test_mealie(postgres)
-    postgres.send_monitor_command("quit")
-    postgres.wait_for_shutdown()
 
     sqlite.start()
     test_mealie(sqlite)
-    sqlite.send_monitor_command("quit")
-    sqlite.wait_for_shutdown()
   '';
 }
