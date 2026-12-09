From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] zoom-us: deprecate the XDG desktop portal arguments
Date: Wed, 09 Dec 2026 16:47:27 +0000
Message-ID: <599919.patch.f1ff4fc25d09@nixpkgs.nixlore.dev>
In-Reply-To: <599919@nixpkgs.nixlore.dev>
References: <599919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599919/commits/f1ff4fc25d095f52d140fa1a5c3f9814c4e6a895
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2705.section.md |  2 +
 pkgs/by-name/zo/zoom-us/package.nix  | 89 ++++++++++++++++------------
 2 files changed, 53 insertions(+), 38 deletions(-)

diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index 0af23987f66d..e8e512b66b72 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -66,6 +66,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `zoom-us`'s `*XdgDesktopPortalSupport` arguments are deprecated in favor of `targetPkgs`.
+
 - `godot-mono` now supports using a dotnet version other than the one it was built with. To do so, override `useDotnetFromEnv` to `true` in the package and add your desired dotnet version (or versions using `dotnetCorePackages.combinePackages`) to your build time environment, e.g. in `stdenv.mkDerivation`'s `nativeBuildInputs`.
 
 ## Nixpkgs Library {#sec-nixpkgs-release-27.05-lib}
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 0fe22dba5061..eddef8341846 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -12,33 +12,14 @@
   # Support pulseaudio by default
   pulseaudioSupport ? true,
 
-  # Whether to support XDG portals at all
-  xdgDesktopPortalSupport ? (
-    plasma6XdgDesktopPortalSupport
-    || lxqtXdgDesktopPortalSupport
-    || gnomeXdgDesktopPortalSupport
-    || hyprlandXdgDesktopPortalSupport
-    || wlrXdgDesktopPortalSupport
-    || xappXdgDesktopPortalSupport
-  ),
-
-  # This is Plasma 6 (KDE) XDG portal support
-  plasma6XdgDesktopPortalSupport ? false,
-
-  # This is LXQT XDG portal support
-  lxqtXdgDesktopPortalSupport ? false,
-
-  # This is GNOME XDG portal support
-  gnomeXdgDesktopPortalSupport ? false,
-
-  # This is Hyprland XDG portal support
-  hyprlandXdgDesktopPortalSupport ? false,
-
-  # This is `wlroots` XDG portal support
-  wlrXdgDesktopPortalSupport ? false,
-
-  # This is Xapp XDG portal support, used for GTK and various Cinnamon/MATE/Xfce4 infrastructure.
-  xappXdgDesktopPortalSupport ? false,
+  # Deprecated in favor of `targetPkgs`.
+  xdgDesktopPortalSupport ? null,
+  plasma6XdgDesktopPortalSupport ? null,
+  lxqtXdgDesktopPortalSupport ? null,
+  gnomeXdgDesktopPortalSupport ? null,
+  hyprlandXdgDesktopPortalSupport ? null,
+  wlrXdgDesktopPortalSupport ? null,
+  xappXdgDesktopPortalSupport ? null,
 
   # This function can be overridden to add in extra packages
   targetPkgs ? pkgs: [ ],
@@ -46,11 +27,50 @@
   # This list can be overridden to add in extra packages
   # that are independent of the underlying package attrset
   targetPkgsFixed ? [ ],
-}:
+}@args:
 
 let
   inherit (stdenv.hostPlatform) system;
 
+  desktopPortals = {
+    gnomeXdgDesktopPortalSupport = [
+      "xdg-desktop-portal-gnome"
+      "xdg-desktop-portal-gtk"
+    ];
+    hyprlandXdgDesktopPortalSupport = [ "xdg-desktop-portal-hyprland" ];
+    lxqtXdgDesktopPortalSupport = [ "lxqt.xdg-desktop-portal-lxqt" ];
+    plasma6XdgDesktopPortalSupport = [ "kdePackages.xdg-desktop-portal-kde" ];
+    wlrXdgDesktopPortalSupport = [ "xdg-desktop-portal-wlr" ];
+    xappXdgDesktopPortalSupport = [ "xdg-desktop-portal-xapp" ];
+  };
+
+  usedPortalArgs = lib.intersectAttrs (desktopPortals // { xdgDesktopPortalSupport = null; }) args;
+
+  enabledPortalArgs = lib.filterAttrs (_: enabled: enabled == true) usedPortalArgs;
+
+  enabledDesktopPortals = lib.concatLists (
+    lib.attrValues (lib.intersectAttrs enabledPortalArgs desktopPortals)
+  );
+
+  # Keeps the old default of `xdgDesktopPortalSupport`.
+  enabledPortals =
+    lib.optional (
+      if xdgDesktopPortalSupport != null then xdgDesktopPortalSupport else enabledDesktopPortals != [ ]
+    ) "xdg-desktop-portal"
+    ++ enabledDesktopPortals;
+
+  warnAboutPortalArgs =
+    let
+      names = lib.concatStringsSep ", " (lib.attrNames usedPortalArgs);
+      portals = lib.concatMapStringsSep " " (portal: "pkgs.${portal}") enabledPortals;
+    in
+    lib.warnIf (usedPortalArgs != { }) (
+      if enabledPortals == [ ] then
+        "zoom-us: drop ${names}, which will be removed in 27.11"
+      else
+        "zoom-us: replace ${names}, which will be removed in 27.11, with targetPkgs = pkgs: [ ${portals} ];"
+    );
+
   # Zoom versions are released at different times per platform and often with different versions.
   # We write them on three lines like this (rather than using {}) so that the updater script can
   # find where to edit them.
@@ -208,16 +228,9 @@ let
       pkgs.libpulseaudio
       pkgs.pulseaudio
     ]
-    ++ lib.optional xdgDesktopPortalSupport pkgs.xdg-desktop-portal
-    ++ lib.optional plasma6XdgDesktopPortalSupport pkgs.kdePackages.xdg-desktop-portal-kde
-    ++ lib.optional lxqtXdgDesktopPortalSupport pkgs.lxqt.xdg-desktop-portal-lxqt
-    ++ lib.optionals gnomeXdgDesktopPortalSupport [
-      pkgs.xdg-desktop-portal-gnome
-      pkgs.xdg-desktop-portal-gtk
-    ]
-    ++ lib.optional hyprlandXdgDesktopPortalSupport pkgs.xdg-desktop-portal-hyprland
-    ++ lib.optional wlrXdgDesktopPortalSupport pkgs.xdg-desktop-portal-wlr
-    ++ lib.optional xappXdgDesktopPortalSupport pkgs.xdg-desktop-portal-xapp
+    ++ warnAboutPortalArgs (
+      map (portal: lib.getAttrFromPath (lib.splitString "." portal) pkgs) enabledPortals
+    )
     ++ targetPkgs pkgs
     ++ targetPkgsFixed;
 
