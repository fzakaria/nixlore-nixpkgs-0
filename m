From: "Nico Boehr" <github-nr-b@nicoboehr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-networkd: Add missing RapidCommit option to DHCPServer
Date: Thu, 26 Mar 2026 23:15:35 +0000
Message-ID: <503885.patch.8b4d6edb0f97@nixpkgs.nixlore.dev>
In-Reply-To: <503885@nixpkgs.nixlore.dev>
References: <503885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503885/commits/8b4d6edb0f97664a2d4ee998bc7886dba78c7d45
X-GitHub-Login: nr-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index c8dadd09e9ce..21a800f85337 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1289,6 +1289,7 @@ let
           "BootFilename"
           "IPv6OnlyPreferredSec"
           "PersistLeases"
+          "RapidCommit"
         ])
         (assertInt "PoolOffset")
         (assertMinimum "PoolOffset" 0)
@@ -1304,6 +1305,7 @@ let
         (assertValueOneOf "EmitTimezone" boolValues)
         (assertValueOneOf "BindToInterface" boolValues)
         (assertValueOneOf "PersistLeases" (boolValues ++ [ "runtime" ]))
+        (assertValueOneOf "RapidCommit" boolValues)
       ];
 
       sectionIPv6SendRA = checkUnitConfig "IPv6SendRA" [
