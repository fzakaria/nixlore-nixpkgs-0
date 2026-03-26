From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] nixos/systemd-networkd: Add missing options to VLAN
Date: Thu, 26 Mar 2026 20:55:52 +0000
Message-ID: <503851.patch.8da0dbfcab21@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/8da0dbfcab2126e6d307c7f78d336aff07229d56
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index c8dadd09e9ce..413429f582de 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -291,13 +291,20 @@ let
         sectionVLAN = checkUnitConfig "VLAN" [
           (assertOnlyFields [
             "Id"
+            "Protocol"
             "GVRP"
             "MVRP"
             "LooseBinding"
             "ReorderHeader"
+            "EgressQOSMaps"
+            "IngressQOSMaps"
           ])
           (assertInt "Id")
           (assertRange "Id" 0 4094)
+          (assertValueOneOf "Protocol" [
+            "802.1q"
+            "802.1ad"
+          ])
           (assertValueOneOf "GVRP" boolValues)
           (assertValueOneOf "MVRP" boolValues)
           (assertValueOneOf "LooseBinding" boolValues)
