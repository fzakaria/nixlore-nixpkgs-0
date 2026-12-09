From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] nixos/zoom-us: take portals only from xdg.portal.extraPortals
Date: Wed, 09 Dec 2026 16:47:17 +0000
Message-ID: <599919.patch.4fe35fafdbb1@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/4fe35fafdbb16e962127fd24cc45a76e291b81ea
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/zoom-us.nix | 28 +---------------------------
 1 file changed, 1 insertion(+), 27 deletions(-)

diff --git a/nixos/modules/programs/zoom-us.nix b/nixos/modules/programs/zoom-us.nix
index 5398d1be4f20..a8674f3645bd 100644
--- a/nixos/modules/programs/zoom-us.nix
+++ b/nixos/modules/programs/zoom-us.nix
@@ -23,33 +23,7 @@
             || (config.services.pipewire.enable && config.services.pipewire.pulse.enable)
           );
 
-        # Support Plasma 6 desktop environment if it's enabled on the system.
-        plasma6XdgDesktopPortalSupport =
-          prev.plasma6XdgDesktopPortalSupport or config.services.desktopManager.plasma6.enable;
-
-        # Support LXQT desktop environment if it's enabled on the system.
-        # There's also `config.services.xserver.desktopManager.lxqt.enable`
-        lxqtXdgDesktopPortalSupport = prev.lxqtXdgDesktopPortalSupport or config.xdg.portal.lxqt.enable;
-
-        # Support GNOME desktop environment if it's enabled on the system.
-        gnomeXdgDesktopPortalSupport =
-          prev.gnomeXdgDesktopPortalSupport or config.services.desktopManager.gnome.enable;
-
-        # Support Hyprland desktop for Wayland if it's enabled on the system.
-        hyprlandXdgDesktopPortalSupport =
-          prev.hyprlandXdgDesktopPortalSupport or config.programs.hyprland.enable;
-
-        # Support `wlroots` XDG desktop portal support if it's enabled.
-        wlrXdgDesktopPortalSupport = prev.wlrXdgDesktopPortalSupport or config.xdg.portal.wlr.enable;
-
-        # Support xapp XDG desktop portals if the Cinnamon desktop environment is enabled.
-        # The site claims that it's also used for Xfce4 and MATE; consider adding those to the
-        # default in the future.
-        xappXdgDesktopPortalSupport =
-          prev.xappXdgDesktopPortalSupport or config.services.desktopManager.cinnamon.enable;
-
-        # Finally, if the `xdg.portal.enable` option is set somehow, use the `targetPkgs` function
-        # to add those relevant packages in.
+        # Unlike per-desktop flags, this honors overrides such as `programs.hyprland.portalPackage`.
         targetPkgs =
           prev.targetPkgs or (
             pkgs:
