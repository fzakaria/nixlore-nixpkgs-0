From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/networkmanager: fix dnsmasq dhcp server in hotspot
Date: Sat, 17 Oct 2026 19:46:59 +0000
Message-ID: <575375.patch.37b889fba1c7@nixpkgs.nixlore.dev>
In-Reply-To: <575375@nixpkgs.nixlore.dev>
References: <575375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575375/commits/37b889fba1c78f86f263a724219104dbe5e9c33b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

dnsmasq[493724]: chown of PID file /var/run/nm-dnsmasq-wlp0s20f3.pid failed: please add capability CAP_CHOWN
---
 nixos/modules/services/networking/networkmanager.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index 043ffd64b030..4a4eb003f22f 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -632,6 +632,8 @@ in
       aliases = [ "dbus-org.freedesktop.NetworkManager.service" ];
 
       serviceConfig = {
+        # required for dnsmasq DHCP server when doing a hotspot
+        CapabilityBoundingSet = "CAP_CHOWN";
         StateDirectory = "NetworkManager";
         StateDirectoryMode = 755; # not sure if this really needs to be 755
       };
