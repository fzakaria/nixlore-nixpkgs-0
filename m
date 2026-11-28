From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/matterjs-server: inherit maintainers, switch to systemd-nspawn container
Date: Sat, 28 Nov 2026 22:05:57 +0000
Message-ID: <594739.patch.03a6e136f519@nixpkgs.nixlore.dev>
In-Reply-To: <594739@nixpkgs.nixlore.dev>
References: <594739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594739/commits/03a6e136f519c2388417f77e61f365a88990d665
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51e2a4acd2a093b7b8c6150e1d1cf3d67bd0303e)
---
 nixos/tests/matterjs-server.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/matterjs-server.nix b/nixos/tests/matterjs-server.nix
index 229dd5edbd11..2937a65a26bd 100644
--- a/nixos/tests/matterjs-server.nix
+++ b/nixos/tests/matterjs-server.nix
@@ -1,15 +1,17 @@
-{ lib, ... }:
+{ pkgs, ... }:
 
 {
   name = "matterjs-server";
-  meta.maintainers = with lib.maintainers; [ kranzes ];
+  meta = {
+    inherit (pkgs.matterjs-server.meta) maintainers;
+  };
 
-  nodes.machine.services.matterjs-server.enable = true;
+  containers.machine.services.matterjs-server.enable = true;
 
   testScript =
-    { nodes, ... }:
+    { containers, ... }:
     let
-      inherit (nodes.machine.services.matterjs-server) listenAddress port package;
+      inherit (containers.machine.services.matterjs-server) listenAddress port package;
     in
     ''
       import json
