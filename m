From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixosTests.taskchampion-sync-server: use containers
Date: Mon, 19 Oct 2026 12:10:34 +0000
Message-ID: <575978.patch.0472471adca9@nixpkgs.nixlore.dev>
In-Reply-To: <575978@nixpkgs.nixlore.dev>
References: <575978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575978/commits/0472471adca93d1974ff65796b9c93eb0027de7f
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reduce test overheads and closure sizes by running the NixOS syncthing
tests using containers where possible, rather than fully-fledged VMs.
---
 nixos/tests/taskchampion-sync-server.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/taskchampion-sync-server.nix b/nixos/tests/taskchampion-sync-server.nix
index 8e73fe4ea12a..fd311c3d3291 100644
--- a/nixos/tests/taskchampion-sync-server.nix
+++ b/nixos/tests/taskchampion-sync-server.nix
@@ -2,7 +2,7 @@
 {
   name = "taskchampion-sync-server";
 
-  nodes = {
+  containers = {
     server = {
       services.taskchampion-sync-server.enable = true;
       services.taskchampion-sync-server.host = "0.0.0.0";
@@ -15,9 +15,9 @@
       };
   };
   testScript =
-    { nodes, ... }:
+    { containers, ... }:
     let
-      cfg = nodes.server.services.taskchampion-sync-server;
+      cfg = containers.server.services.taskchampion-sync-server;
       port = toString cfg.port;
       # Generated with uuidgen
       uuid = "bf01376e-04a4-435a-9263-608567531af3";
