From: "bokicoder" <1556588440@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "nixos/blueman: Add option to enable Blueman tray applet"
Date: Sun, 17 May 2026 16:07:32 +0000
Message-ID: <521288.patch.43927d543032@nixpkgs.nixlore.dev>
In-Reply-To: <521288@nixpkgs.nixlore.dev>
References: <521288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521288/commits/43927d54303274cd68a2df615eaddb12a15da0b9
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/blueman.nix | 16 ----------------
 1 file changed, 16 deletions(-)

diff --git a/nixos/modules/services/desktops/blueman.nix b/nixos/modules/services/desktops/blueman.nix
index 8f62dc6b05ae..2b92d226dfa4 100644
--- a/nixos/modules/services/desktops/blueman.nix
+++ b/nixos/modules/services/desktops/blueman.nix
@@ -13,12 +13,6 @@ in
   options = {
     services.blueman = {
       enable = lib.mkEnableOption "blueman, a bluetooth manager";
-
-      withApplet = lib.mkOption {
-        type = lib.types.bool;
-        default = true;
-        description = "Whether to spawn the Blueman tray applet.";
-      };
     };
   };
 
@@ -30,15 +24,5 @@ in
     services.dbus.packages = [ pkgs.blueman ];
 
     systemd.packages = [ pkgs.blueman ];
-
-    systemd.user.services.blueman-applet = lib.mkIf cfg.withApplet {
-      description = "Blueman tray applet";
-      wantedBy = [ "graphical-session.target" ];
-      partOf = [ "graphical-session.target" ];
-      serviceConfig = {
-        ExecStart = "${pkgs.blueman}/bin/blueman-applet";
-        Restart = "on-failure";
-      };
-    };
   };
 }
