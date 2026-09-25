From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nixos/openvswitch: add booxter as maintainer
Date: Fri, 25 Sep 2026 02:37:39 +0000
Message-ID: <566699.patch.335ad1fc5c61@nixpkgs.nixlore.dev>
In-Reply-To: <566699@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699/commits/335ad1fc5c616d49268b2fe5ff47b0bf305f012a
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/openvswitch.nix | 5 ++++-
 nixos/tests/openvswitch.nix                  | 3 +++
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/openvswitch.nix b/nixos/modules/virtualisation/openvswitch.nix
index 03f47a0ca596..45e76b77c13e 100644
--- a/nixos/modules/virtualisation/openvswitch.nix
+++ b/nixos/modules/virtualisation/openvswitch.nix
@@ -174,6 +174,9 @@ in
     '')
   ];
 
-  meta.maintainers = with maintainers; [ netixx ];
+  meta.maintainers = with maintainers; [
+    booxter
+    netixx
+  ];
 
 }
diff --git a/nixos/tests/openvswitch.nix b/nixos/tests/openvswitch.nix
index 2403da089c73..43e62111caee 100644
--- a/nixos/tests/openvswitch.nix
+++ b/nixos/tests/openvswitch.nix
@@ -1,5 +1,8 @@
+{ lib, ... }:
+
 {
   name = "openvswitch";
+  meta.maintainers = [ lib.maintainers.booxter ];
 
   nodes = {
     node1 = {
