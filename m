From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos/systemd-networkd: Add missing UseHopLimit option
Date: Wed, 14 Jan 2026 21:22:46 +0000
Message-ID: <480166.patch.29b777151ebe@nixpkgs.nixlore.dev>
In-Reply-To: <480166@nixpkgs.nixlore.dev>
References: <480166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480166/commits/29b777151ebebf97a70fadc636423851e21fbfd1
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index d8e7c082458d..17b4453cf538 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1230,6 +1230,7 @@ let
           "NFTSet"
           "UseCaptivePortal"
           "UseRedirect"
+          "UseHopLimit"
         ])
         (assertValueOneOf "UseDNS" boolValues)
         (assertValueOneOf "UseDNR" boolValues)
@@ -1244,6 +1245,7 @@ let
         (assertValueOneOf "UsePREF64" boolValues)
         (assertValueOneOf "UseCaptivePortal" boolValues)
         (assertValueOneOf "UseRedirect" boolValues)
+        (assertValueOneOf "UseHopLimit" boolValues)
       ];
 
       sectionDHCPServer = checkUnitConfig "DHCPServer" [
