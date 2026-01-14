From: "Steven Allen" <steven@stebalien.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nixos/systemd-networkd: Add missing UseRetransmissionTime option
Date: Wed, 14 Jan 2026 21:22:48 +0000
Message-ID: <480166.patch.05c7d124f30e@nixpkgs.nixlore.dev>
In-Reply-To: <480166@nixpkgs.nixlore.dev>
References: <480166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480166/commits/05c7d124f30eea931ccd2d147449c2ae9206c623
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 2bf1ac8d0531..fd1fa65ef945 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1232,6 +1232,7 @@ let
           "UseRedirect"
           "UseHopLimit"
           "UseReachableTime"
+          "UseRetransmissionTime"
         ])
         (assertValueOneOf "UseDNS" boolValues)
         (assertValueOneOf "UseDNR" boolValues)
@@ -1248,6 +1249,7 @@ let
         (assertValueOneOf "UseRedirect" boolValues)
         (assertValueOneOf "UseHopLimit" boolValues)
         (assertValueOneOf "UseReachableTime" boolValues)
+        (assertValueOneOf "UseRetransmissionTime" boolValues)
       ];
 
       sectionDHCPServer = checkUnitConfig "DHCPServer" [
