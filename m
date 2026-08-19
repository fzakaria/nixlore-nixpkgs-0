From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/gnome: add glycin-thumbnailer and gst-thumbnailers
Date: Wed, 19 Aug 2026 17:16:47 +0000
Message-ID: <554380.patch.fc917a9b60f2@nixpkgs.nixlore.dev>
In-Reply-To: <554380@nixpkgs.nixlore.dev>
References: <554380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554380/commits/fc917a9b60f25011b207a6f277b6a81aada86118
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the new multimedia thumbnailers developed for GNOME.

gst-thumbnailers in particular is useful because it adds support for
video thumbnailing back to GNOME. Video thumbnailing was previously
provided by totem, but totem isn't shipped by default anymore as it was
replaced by showtime.

Adding them to `optionalPackages` as they are not core apps as per [1].

[1] https://gitlab.gnome.org/GNOME/gnome-build-meta/-/blob/6be2940aa35c91133a909f8462a36cdd66defafb/elements/core/meta-gnome-core-apps.bst

(cherry picked from commit a13398a4e7d060143ced2b03929aabb88b83e69a)
---
 nixos/modules/services/desktop-managers/gnome.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/gnome.nix b/nixos/modules/services/desktop-managers/gnome.nix
index 3747a491098f..a56325fe7201 100644
--- a/nixos/modules/services/desktop-managers/gnome.nix
+++ b/nixos/modules/services/desktop-managers/gnome.nix
@@ -435,6 +435,7 @@ in
           optionalPackages = [
             pkgs.adwaita-icon-theme
             nixos-background-info
+            pkgs.glycin-thumbnailer # Image thumbnailers
             pkgs.gnome-backgrounds
             pkgs.gnome-bluetooth
             pkgs.gnome-color-manager
@@ -443,6 +444,7 @@ in
             pkgs.gnome-user-docs
             pkgs.glib # for gsettings program
             pkgs.gnome-menus
+            pkgs.gst-thumbnailers # Audio and video thumbnailers
             pkgs.gtk3.out # for gtk-launch program
             pkgs.xdg-user-dirs # Update user dirs as described in https://freedesktop.org/wiki/Software/xdg-user-dirs/
             pkgs.xdg-user-dirs-gtk # Used to create the default bookmarks
