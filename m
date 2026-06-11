From: "PukPukov" <kvasov.les@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amnezia-vpn: fix VLESS
Date: Thu, 11 Jun 2026 11:48:13 +0000
Message-ID: <530707.patch.5230bbc776fc@nixpkgs.nixlore.dev>
In-Reply-To: <530707@nixpkgs.nixlore.dev>
References: <530707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530707/commits/5230bbc776fc186b1217e8fba2311ff55223721b
X-GitHub-Login: PukPukov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/amnezia-vpn.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/programs/amnezia-vpn.nix b/nixos/modules/programs/amnezia-vpn.nix
index 22db93bde51c..e9938fe7eaed 100644
--- a/nixos/modules/programs/amnezia-vpn.nix
+++ b/nixos/modules/programs/amnezia-vpn.nix
@@ -17,7 +17,8 @@ in
     environment.systemPackages = [ cfg.package ];
     services.dbus.packages = [ cfg.package ];
     services.resolved.enable = true;
-
+    networking.firewall.checkReversePath = "loose";
+    
     systemd = {
       packages = [ cfg.package ];
       services."AmneziaVPN" = {
