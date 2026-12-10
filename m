From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] nixos/zoom-us: take portals only from xdg.portal.extraPortals
Date: Thu, 10 Dec 2026 17:36:46 +0000
Message-ID: <600436.patch.774d69644ef9@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/774d69644ef9450fd513f7e54a0dc5f87da3f594
X-GitHub-Login: bfortz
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
