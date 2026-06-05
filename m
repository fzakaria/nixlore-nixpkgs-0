From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/initrd-openvpn: use inherit instead of broad with
Date: Fri, 05 Jun 2026 20:23:28 +0000
Message-ID: <528563.patch.a1466d663b43@nixpkgs.nixlore.dev>
In-Reply-To: <528563@nixpkgs.nixlore.dev>
References: <528563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528563/commits/a1466d663b434b6e01d8d2f30da69c093def46a8
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

with lib; at the top of the file brings in the full lexical scope of lib.
which has performance implications on eval time
---
 nixos/modules/system/boot/initrd-openvpn.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/system/boot/initrd-openvpn.nix b/nixos/modules/system/boot/initrd-openvpn.nix
index 450cff92440c..43708ea75dbc 100644
--- a/nixos/modules/system/boot/initrd-openvpn.nix
+++ b/nixos/modules/system/boot/initrd-openvpn.nix
@@ -4,11 +4,13 @@
   pkgs,
   ...
 }:
-
-with lib;
-
 let
-
+  inherit (lib)
+    literalExpression
+    mkIf
+    mkOption
+    types
+    ;
   cfg = config.boot.initrd.network.openvpn;
 
 in
