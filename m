From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nixos/systemd-networkd: Add missing UseRedirect option
Date: Wed, 14 Jan 2026 21:22:44 +0000
Message-ID: <480166.patch.4fb5d816d136@nixpkgs.nixlore.dev>
In-Reply-To: <480166@nixpkgs.nixlore.dev>
References: <480166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480166/commits/4fb5d816d1362f895d4752df6f758ed66108b51e
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 94067a6dde0d..1391e05bbebf 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1224,6 +1224,7 @@ let
           "NetLabel"
           "NFTSet"
           "UseCaptivePortal"
+          "UseRedirect"
         ])
         (assertValueOneOf "UseDNS" boolValues)
         (assertValueOneOf "UseDomains" (boolValues ++ [ "route" ]))
@@ -1236,6 +1237,7 @@ let
         (assertValueOneOf "UseRoutePrefix" boolValues)
         (assertValueOneOf "UsePREF64" boolValues)
         (assertValueOneOf "UseCaptivePortal" boolValues)
+        (assertValueOneOf "UseRedirect" boolValues)
       ];
 
       sectionDHCPServer = checkUnitConfig "DHCPServer" [
