From: "Albin Parou" <albin.parou@exoscale.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] services/xserver: add missing prefix for xf86-input-evdev
Date: Mon, 26 Jan 2026 17:09:52 +0000
Message-ID: <484080.patch.bbdedaf8428e@nixpkgs.nixlore.dev>
In-Reply-To: <484080@nixpkgs.nixlore.dev>
References: <484080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484080/commits/bbdedaf8428e76b119ea8628676135aeccfd9a4d
X-GitHub-Login: Fumesover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 7c16d2ea8900..3f5a169eeae9 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -877,7 +877,7 @@ in
           cfgPath = "X11/xorg.conf.d/10-evdev.conf";
         in
         {
-          ${cfgPath}.source = xf86-input-evdev.out + "/share/" + cfgPath;
+          ${cfgPath}.source = pkgs.xf86-input-evdev.out + "/share/" + cfgPath;
         }
       );
 
