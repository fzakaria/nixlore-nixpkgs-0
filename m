From: "transcaffeine" <transcaffeine@finally.coffee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/17] nixos/tests/netbox: Adjust (upgrade) test for 4.3.0+, drop tests for 3.7
Date: Sun, 10 Aug 2025 09:16:41 +0000
Message-ID: <432472.patch.d4b723b59c66@nixpkgs.nixlore.dev>
In-Reply-To: <432472@nixpkgs.nixlore.dev>
References: <432472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432472/commits/d4b723b59c660be49302c9d036063bf0db6d8d36
X-GitHub-Login: transcaffeine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8a244f67c68d02861f58381b6c84e13a44020e5c)
---
 nixos/tests/all-tests.nix               | 2 +-
 nixos/tests/web-apps/netbox-upgrade.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 6eb52ca5c223..c65b17b8c88c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -893,9 +893,9 @@ in
   networking.scripted = handleTest ./networking/networkd-and-scripted.nix { networkd = false; };
   networking.networkd = handleTest ./networking/networkd-and-scripted.nix { networkd = true; };
   networking.networkmanager = handleTest ./networking/networkmanager.nix { };
-  netbox_3_7 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_3_7; };
   netbox_4_1 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_1; };
   netbox_4_2 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_2; };
+  netbox_4_3 = handleTest ./web-apps/netbox/default.nix { netbox = pkgs.netbox_4_3; };
   netbox-upgrade = handleTest ./web-apps/netbox-upgrade.nix { };
   # TODO: put in networking.nix after the test becomes more complete
   networkingProxy = handleTest ./networking-proxy.nix { };
diff --git a/nixos/tests/web-apps/netbox-upgrade.nix b/nixos/tests/web-apps/netbox-upgrade.nix
index 417df2a32af0..e126fcada078 100644
--- a/nixos/tests/web-apps/netbox-upgrade.nix
+++ b/nixos/tests/web-apps/netbox-upgrade.nix
@@ -1,8 +1,8 @@
 import ../make-test-python.nix (
   { lib, pkgs, ... }:
   let
-    oldNetbox = "netbox_4_1";
-    newNetbox = "netbox_4_2";
+    oldNetbox = "netbox_4_2";
+    newNetbox = "netbox_4_3";
 
     apiVersion =
       version:
