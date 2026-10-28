From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nordvpn: order nordvpnd after its socket
Date: Wed, 28 Oct 2026 13:28:56 +0000
Message-ID: <580056.patch.71007060f654@nixpkgs.nixlore.dev>
In-Reply-To: <580056@nixpkgs.nixlore.dev>
References: <580056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580056/commits/71007060f654e43757087ff99a380da8c291ce91
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/modules/services/networking/nordvpn.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 493140829753..b9a89ac23fe5 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -105,7 +105,11 @@ in
     ];
 
     systemd.services.nordvpnd = {
-      after = [ "network-online.target" ];
+      after = [
+        "network-online.target"
+        "nordvpnd.socket"
+      ];
+      requires = [ "nordvpnd.socket" ];
       description = "NordVPN daemon.";
       path = (
         with pkgs;
@@ -138,7 +142,6 @@ in
         ProtectControlGroups = true;
         ProtectSystem = "strict";
         ReadWritePaths = "/tmp/";
-        Requires = "nordvpnd.socket";
         Restart = "on-failure";
         RestartSec = 5;
         RestrictAddressFamilies = [
