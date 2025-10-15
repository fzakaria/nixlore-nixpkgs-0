From: "Albert Larsan" <albertlarsan@albertlarsan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/systemd-networkd: Add missing option in netdev Tunnel
Date: Wed, 15 Oct 2025 10:07:06 +0000
Message-ID: <452205.patch.ec2ce20ac487@nixpkgs.nixlore.dev>
In-Reply-To: <452205@nixpkgs.nixlore.dev>
References: <452205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452205/commits/ec2ce20ac487f459423d94320fd786577a61e4df
X-GitHub-Login: albertlarsan68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It exists since systemd 254 (https://www.freedesktop.org/software/systemd/man/latest/systemd.netdev.html#IgnoreDontFragment=)
---
 nixos/modules/system/boot/networkd.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
index 2a197362211f..ef037b816156 100644
--- a/nixos/modules/system/boot/networkd.nix
+++ b/nixos/modules/system/boot/networkd.nix
@@ -376,6 +376,7 @@ let
             "TOS"
             "TTL"
             "DiscoverPathMTU"
+            "IgnoreDontFragment"
             "IPv6FlowLabel"
             "CopyDSCP"
             "EncapsulationLimit"
@@ -398,6 +399,7 @@ let
           (assertInt "TTL")
           (assertRange "TTL" 0 255)
           (assertValueOneOf "DiscoverPathMTU" boolValues)
+          (assertValueOneOf "IgnoreDontFragment" boolValues)
           (assertValueOneOf "CopyDSCP" boolValues)
           (assertValueOneOf "Mode" [
             "ip6ip6"
