From: "programmerlexi" <lexi@reyer.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/niri: add an option to control inclusion of gnome-keyring
Date: Mon, 10 Aug 2026 11:10:05 +0000
Message-ID: <551099.patch.86a160165de8@nixpkgs.nixlore.dev>
In-Reply-To: <551099@nixpkgs.nixlore.dev>
References: <551099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551099/commits/86a160165de82475ff38ee4a1dd1893c517ead9f
X-GitHub-Login: programmerlexi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/wayland/niri.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/wayland/niri.nix b/nixos/modules/programs/wayland/niri.nix
index 67869517d706..e1f2cc5564f7 100644
--- a/nixos/modules/programs/wayland/niri.nix
+++ b/nixos/modules/programs/wayland/niri.nix
@@ -16,6 +16,10 @@ in
     useNautilus = lib.mkEnableOption "Nautilus as file-chooser for xdg-desktop-portal-gnome" // {
       default = true;
     };
+
+    useGnomeKeyring = lib.mkEnableOption "GNOME Keyring as a secret service" // {
+      default = true;
+    };
   };
 
   config = lib.mkIf cfg.enable (
@@ -43,7 +47,7 @@ in
 
           # Recommended by upstream
           # https://github.com/YaLTeR/niri/wiki/Important-Software#portals
-          gnome.gnome-keyring.enable = lib.mkDefault true;
+          gnome.gnome-keyring.enable = lib.mkIf cfg.useGnomeKeyring (lib.mkDefault true);
         };
 
         systemd.packages = [ cfg.package ];
@@ -71,7 +75,7 @@ in
             "org.freedesktop.impl.portal.Access" = "gtk";
             "org.freedesktop.impl.portal.FileChooser" = lib.mkIf (!cfg.useNautilus) "gtk";
             "org.freedesktop.impl.portal.Notification" = "gtk";
-            "org.freedesktop.impl.portal.Secret" = "gnome-keyring";
+            "org.freedesktop.impl.portal.Secret" = lib.mkIf cfg.useGnomeKeyring "gnome-keyring";
           };
 
           # Recommended by upstream, required for screencast support
