From: "n" <54501296+2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/blueman: Add option to enable Blueman tray applet
Date: Mon, 29 Dec 2025 18:11:09 +0000
Message-ID: <475107.patch.edee972a6e4e@nixpkgs.nixlore.dev>
In-Reply-To: <475107@nixpkgs.nixlore.dev>
References: <475107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475107/commits/edee972a6e4e5781629dd23967bc95fb4249a235
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktops/blueman.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/nixos/modules/services/desktops/blueman.nix b/nixos/modules/services/desktops/blueman.nix
index 2b92d226dfa4..8f62dc6b05ae 100644
--- a/nixos/modules/services/desktops/blueman.nix
+++ b/nixos/modules/services/desktops/blueman.nix
@@ -13,6 +13,12 @@ in
   options = {
     services.blueman = {
       enable = lib.mkEnableOption "blueman, a bluetooth manager";
+
+      withApplet = lib.mkOption {
+        type = lib.types.bool;
+        default = true;
+        description = "Whether to spawn the Blueman tray applet.";
+      };
     };
   };
 
@@ -24,5 +30,15 @@ in
     services.dbus.packages = [ pkgs.blueman ];
 
     systemd.packages = [ pkgs.blueman ];
+
+    systemd.user.services.blueman-applet = lib.mkIf cfg.withApplet {
+      description = "Blueman tray applet";
+      wantedBy = [ "graphical-session.target" ];
+      partOf = [ "graphical-session.target" ];
+      serviceConfig = {
+        ExecStart = "${pkgs.blueman}/bin/blueman-applet";
+        Restart = "on-failure";
+      };
+    };
   };
 }
