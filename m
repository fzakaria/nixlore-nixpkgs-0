From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/networkmanager: enable firewalld support
Date: Thu, 20 Nov 2025 14:49:56 +0000
Message-ID: <463498.patch.825b77b8fffc@nixpkgs.nixlore.dev>
In-Reply-To: <463498@nixpkgs.nixlore.dev>
References: <463498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463498/commits/825b77b8fffc4f02f821fd862eb677e8830ae065
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/networkmanager.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
index b6253a129e80..9295157b793b 100644
--- a/nixos/modules/services/networking/networkmanager.nix
+++ b/nixos/modules/services/networking/networkmanager.nix
@@ -698,6 +698,8 @@ in
 
     services.dbus.packages = packages ++ pluginDbusDeps ++ optional (cfg.dns == "dnsmasq") pkgs.dnsmasq;
 
+    services.firewalld.packages = packages;
+
     services.udev.packages = packages;
 
     systemd.services.NetworkManager.path = pluginRuntimeDeps;
