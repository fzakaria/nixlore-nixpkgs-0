From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixos/systemd-networkd: Add missing UseCaptivePortal option
Date: Wed, 14 Jan 2026 21:22:43 +0000
Message-ID: <480166.patch.09ca9cdb0ca0@nixpkgs.nixlore.dev>
In-Reply-To: <480166@nixpkgs.nixlore.dev>
References: <480166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480166/commits/09ca9cdb0ca0e561226706fd0b03a517f88b4228
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index be10d7ddfd21..94067a6dde0d 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1097,6 +1097,7 @@ let
           "Use6RD"
           "NetLabel"
           "NFTSet"
+          "UseCaptivePortal"
         ])
         (assertValueOneOf "UseDNS" boolValues)
         (assertValueOneOf "RoutesToDNS" boolValues)
@@ -1131,6 +1132,7 @@ let
           "infinity"
         ])
         (assertValueOneOf "Use6RD" boolValues)
+        (assertValueOneOf "UseCaptivePortal" boolValues)
       ];
 
       sectionDHCPv6 = checkUnitConfig "DHCPv6" [
@@ -1159,6 +1161,7 @@ let
           "SendRelease"
           "NetLabel"
           "NFTSet"
+          "UseCaptivePortal"
         ])
         (assertValueOneOf "UseAddress" boolValues)
         (assertValueOneOf "UseDNS" boolValues)
@@ -1177,6 +1180,7 @@ let
         (assertInt "IAID")
         (assertValueOneOf "UseDelegatedPrefix" boolValues)
         (assertValueOneOf "SendRelease" boolValues)
+        (assertValueOneOf "UseCaptivePortal" boolValues)
       ];
 
       sectionDHCPPrefixDelegation = checkUnitConfig "DHCPPrefixDelegation" [
@@ -1219,6 +1223,7 @@ let
           "UsePREF64"
           "NetLabel"
           "NFTSet"
+          "UseCaptivePortal"
         ])
         (assertValueOneOf "UseDNS" boolValues)
         (assertValueOneOf "UseDomains" (boolValues ++ [ "route" ]))
@@ -1230,6 +1235,7 @@ let
         (assertValueOneOf "UseGateway" boolValues)
         (assertValueOneOf "UseRoutePrefix" boolValues)
         (assertValueOneOf "UsePREF64" boolValues)
+        (assertValueOneOf "UseCaptivePortal" boolValues)
       ];
 
       sectionDHCPServer = checkUnitConfig "DHCPServer" [
