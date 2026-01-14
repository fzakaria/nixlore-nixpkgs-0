From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] nixos/systemd-networkd: Add missing UseDNR option
Date: Wed, 14 Jan 2026 21:22:45 +0000
Message-ID: <480166.patch.59d0fa5528fc@nixpkgs.nixlore.dev>
In-Reply-To: <480166@nixpkgs.nixlore.dev>
References: <480166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480166/commits/59d0fa5528fc8b39d7a43c04b706ae3a59b86826
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 1391e05bbebf..d8e7c082458d 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1060,6 +1060,7 @@ let
       sectionDHCPv4 = checkUnitConfig "DHCPv4" [
         (assertOnlyFields [
           "UseDNS"
+          "UseDNR"
           "RoutesToDNS"
           "UseNTP"
           "UseSIP"
@@ -1100,6 +1101,7 @@ let
           "UseCaptivePortal"
         ])
         (assertValueOneOf "UseDNS" boolValues)
+        (assertValueOneOf "UseDNR" boolValues)
         (assertValueOneOf "RoutesToDNS" boolValues)
         (assertValueOneOf "UseNTP" boolValues)
         (assertValueOneOf "UseSIP" boolValues)
@@ -1139,6 +1141,7 @@ let
         (assertOnlyFields [
           "UseAddress"
           "UseDNS"
+          "UseDNR"
           "UseNTP"
           "SendHostname"
           "UseHostname"
@@ -1165,6 +1168,7 @@ let
         ])
         (assertValueOneOf "UseAddress" boolValues)
         (assertValueOneOf "UseDNS" boolValues)
+        (assertValueOneOf "UseDNR" boolValues)
         (assertValueOneOf "UseNTP" boolValues)
         (assertValueOneOf "SendHostname" boolValues)
         (assertValueOneOf "UseHostname" boolValues)
@@ -1204,6 +1208,7 @@ let
       sectionIPv6AcceptRA = checkUnitConfig "IPv6AcceptRA" [
         (assertOnlyFields [
           "UseDNS"
+          "UseDNR"
           "UseDomains"
           "RouteTable"
           "UseAutonomousPrefix"
@@ -1227,6 +1232,7 @@ let
           "UseRedirect"
         ])
         (assertValueOneOf "UseDNS" boolValues)
+        (assertValueOneOf "UseDNR" boolValues)
         (assertValueOneOf "UseDomains" (boolValues ++ [ "route" ]))
         (assertRange "RouteTable" 0 4294967295)
         (assertValueOneOf "UseAutonomousPrefix" boolValues)
