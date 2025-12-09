From: "Alexandru Tocar" <alexandru.tocar@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkd: allow "runtime" as a valid value for dhcpServerConfig.PersistLeases
Date: Tue, 09 Dec 2025 01:46:26 +0000
Message-ID: <469143.patch.806f8a090c6e@nixpkgs.nixlore.dev>
In-Reply-To: <469143@nixpkgs.nixlore.dev>
References: <469143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469143/commits/806f8a090c6e6fe3439c9ac40a2c3e772ff2511d
X-GitHub-Login: alexandrutocar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/networkd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index ef037b816156..e2dafe2a1715 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -1281,7 +1281,7 @@ let
         (assertValueOneOf "EmitRouter" boolValues)
         (assertValueOneOf "EmitTimezone" boolValues)
         (assertValueOneOf "BindToInterface" boolValues)
-        (assertValueOneOf "PersistLeases" boolValues)
+        (assertValueOneOf "PersistLeases" boolValues ++ [ "runtime" ])
       ];
 
       sectionIPv6SendRA = checkUnitConfig "IPv6SendRA" [
