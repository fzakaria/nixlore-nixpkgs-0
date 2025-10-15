From: "Lennis" <x@lennis.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gdm: Add accentColor and cursorTheme options
Date: Wed, 15 Oct 2025 06:43:44 +0000
Message-ID: <452174.patch.b840599dd29b@nixpkgs.nixlore.dev>
In-Reply-To: <452174@nixpkgs.nixlore.dev>
References: <452174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452174/commits/b840599dd29b7883bfd943659ea77c0a5a79c0dc
X-GitHub-Login: lennis-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/display-managers/gdm.nix | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/nixos/modules/services/display-managers/gdm.nix b/nixos/modules/services/display-managers/gdm.nix
index bdf1822c4816..8ca82a9a717e 100644
--- a/nixos/modules/services/display-managers/gdm.nix
+++ b/nixos/modules/services/display-managers/gdm.nix
@@ -169,6 +169,50 @@ in
         '';
       };
 
+      accentColor = lib.mkOption {
+        type = lib.types.nullOr (
+          lib.types.enum [
+            "blue"
+            "teal"
+            "green"
+            "yellow"
+            "orange"
+            "red"
+            "pink"
+            "purple"
+            "slate"
+          ] # https://github.com/GNOME/gsettings-desktop-schemas/blob/master/schemas/org.gnome.desktop.interface.gschema.xml.in
+        );
+        default = null;
+        description = ''
+          If not null, set the accent color for GDM.
+          This is useful if you use a custom accent color and want to have the same in GDM.
+        '';
+      };
+
+      cursorTheme = lib.mkOption {
+        type = lib.types.nullOr (
+          lib.types.submodule {
+            options = {
+              name = lib.mkOption {
+                type = lib.types.str;
+                description = "Name of the cursor theme.";
+              };
+              package = lib.mkOption {
+                type = lib.types.nullOr lib.types.package;
+                default = null;
+                description = "If not null, the package providing the cursor theme. If null it is assumed to be in the system profile.";
+              };
+            };
+          }
+        );
+        default = null;
+        description = ''
+          If not null, set the cursor theme for GDM.
+          This is useful if you use a custom cursor theme and want to have the same in GDM.
+        '';
+      };
+
     };
 
   };
@@ -241,6 +285,11 @@ in
     environment.systemPackages = [
       pkgs.adwaita-icon-theme
       pkgs.gdm # For polkit rules
+      lib.optionals
+      (cfg.cursorTheme != null && cfg.cursorTheme.package != null)
+      [
+        cfg.cursorTheme.package
+      ] # For cursor theme
     ];
 
     # We dont use the upstream gdm service
@@ -317,6 +366,20 @@ in
           };
         }
       ]
+      ++ lib.optionals (cfg.cursorTheme != null) [
+        {
+          settings."org/gnome/desktop/interface" = {
+            cursor-theme = cfg.cursorTheme.name;
+          };
+        }
+      ]
+      ++ lib.optionals (cfg.accentColor != null) [
+        {
+          settings."org/gnome/desktop/interface" = {
+            accent-color = cfg.accentColor;
+          };
+        }
+      ]
       ++ [ "${gdm}/share/gdm/greeter-dconf-defaults" ];
 
     # Use AutomaticLogin if delay is zero, because it's immediate.
