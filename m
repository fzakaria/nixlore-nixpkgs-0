From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/systemd-networkd: Add missing UseReachableTime option
Date: Wed, 14 Jan 2026 21:22:47 +0000
Message-ID: <480166.patch.d6a9c47e0f2d@nixpkgs.nixlore.dev>
In-Reply-To: <480166@nixpkgs.nixlore.dev>
References: <480166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480166/commits/d6a9c47e0f2d6e9116e3669e0081ba90cd49b725
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 17b4453cf538..2bf1ac8d0531 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1231,6 +1231,7 @@ let
           "UseCaptivePortal"
           "UseRedirect"
           "UseHopLimit"
+          "UseReachableTime"
         ])
         (assertValueOneOf "UseDNS" boolValues)
         (assertValueOneOf "UseDNR" boolValues)
@@ -1246,6 +1247,7 @@ let
         (assertValueOneOf "UseCaptivePortal" boolValues)
         (assertValueOneOf "UseRedirect" boolValues)
         (assertValueOneOf "UseHopLimit" boolValues)
+        (assertValueOneOf "UseReachableTime" boolValues)
       ];
 
       sectionDHCPServer = checkUnitConfig "DHCPServer" [
