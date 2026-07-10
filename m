From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/oo7: install oo7-cli
Date: Fri, 10 Jul 2026 22:39:20 +0000
Message-ID: <540535.patch.5aeb968c0b9e@nixpkgs.nixlore.dev>
In-Reply-To: <540535@nixpkgs.nixlore.dev>
References: <540535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540535/commits/5aeb968c0b9e242f15f24b4a53e2e9efa5a75dad
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/oo7.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
index 29c95ccf91a3..739f2cc69ac0 100644
--- a/nixos/modules/services/desktops/oo7.nix
+++ b/nixos/modules/services/desktops/oo7.nix
@@ -15,6 +15,8 @@ in
   };
 
   config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ pkgs.oo7 ];
+
     services.dbus.packages = [ pkgs.oo7-server ];
 
     systemd.packages = [ pkgs.oo7-server ];
