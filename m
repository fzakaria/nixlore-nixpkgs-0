From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos/nordvpn: load tun/wireguard kernel modules explicitly
Date: Tue, 29 Sep 2026 14:42:21 +0000
Message-ID: <568291.patch.4c0bed7dabbc@nixpkgs.nixlore.dev>
In-Reply-To: <568291@nixpkgs.nixlore.dev>
References: <568291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568291/commits/4c0bed7dabbc1a2c4d5658ac095e42f87e4d26af
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously relied on them being loaded some other way.

Co-authored-by: different-error <tundra.louse2584@eagereverest.com>
Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
---
 nixos/modules/services/networking/nordvpn.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 02c3379c89c1..13ddb51452ea 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -99,6 +99,11 @@ in
       nordvpn
     ];
 
+    boot.kernelModules = [
+      "tun" # needed by openvpn
+      "wireguard" # needed by nordlynx
+    ];
+
     systemd.services.nordvpnd = {
       after = [ "network-online.target" ];
       description = "NordVPN daemon.";
