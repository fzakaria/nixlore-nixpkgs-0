From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gtk-icon-cache: enable for any graphical desktop
Date: Fri, 21 Aug 2026 12:48:41 +0000
Message-ID: <555052.patch.a2b515c28d0b@nixpkgs.nixlore.dev>
In-Reply-To: <555052@nixpkgs.nixlore.dev>
References: <555052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555052/commits/a2b515c28d0b2fcdc92dd5cab06fea0bee249e47
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default was keyed on services.xserver.enable, which was described as a
temporary approximation when the module landed in #48116:

  Right, _for now_ I pushed the approximation via `xserver.enable`.
  Wayland probably works on NixOS.

services.graphical-desktop is the option that discussion asked for, and
Wayland sessions already set it via programs/wayland/wayland-session.nix.
Key the icon cache off it instead, so sway, hyprland, niri and friends --
and GNOME on Wayland without services.xserver.enable -- get icon theme
caches too. Headless systems are unaffected.

Assisted-by: claude-code with claude-opus-5[1m]-high
---
 nixos/modules/config/gtk/gtk-icon-cache.nix       | 6 ++++--
 nixos/modules/services/misc/graphical-desktop.nix | 2 ++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/config/gtk/gtk-icon-cache.nix b/nixos/modules/config/gtk/gtk-icon-cache.nix
index 5b43417ef6ed..0d877a54244d 100644
--- a/nixos/modules/config/gtk/gtk-icon-cache.nix
+++ b/nixos/modules/config/gtk/gtk-icon-cache.nix
@@ -8,10 +8,12 @@
   options = {
     gtk.iconCache.enable = lib.mkOption {
       type = lib.types.bool;
-      default = config.services.xserver.enable;
-      defaultText = lib.literalExpression "config.services.xserver.enable";
+      default = false;
       description = ''
         Whether to build icon theme caches for GTK applications.
+
+        This option should be enabled by default by the corresponding modules,
+        so you do not usually have to set it yourself.
       '';
     };
   };
diff --git a/nixos/modules/services/misc/graphical-desktop.nix b/nixos/modules/services/misc/graphical-desktop.nix
index 906601d1fc0c..13401b3f4c36 100644
--- a/nixos/modules/services/misc/graphical-desktop.nix
+++ b/nixos/modules/services/misc/graphical-desktop.nix
@@ -47,6 +47,8 @@ in
 
     fonts.enableDefaultPackages = lib.mkDefault true;
 
+    gtk.iconCache.enable = lib.mkDefault true;
+
     hardware.graphics.enable = lib.mkDefault true;
 
     programs.gnupg.agent.pinentryPackage = lib.mkOverride 1100 pkgs.pinentry-gnome3;
