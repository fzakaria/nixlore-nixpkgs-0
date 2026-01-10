From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/16] xorg.iceauth: remove from xorg scope
Date: Sat, 10 Jan 2026 11:10:23 +0000
Message-ID: <478700.patch.1207321b7a7d@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700/commits/1207321b7a7dba7411c6fbcc9ba7f662b2387fae
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/xserver.nix | 3 ++-
 pkgs/servers/x11/xorg/default.nix      | 2 --
 pkgs/servers/x11/xorg/overrides.nix    | 1 +
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 33343b5b54fd..f3fd3e6c5596 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -3,6 +3,7 @@
   lib,
   utils,
   pkgs,
+  iceauth,
   ...
 }:
 
@@ -835,7 +836,7 @@ in
         xorg.xrandr
         xorg.xrdb
         xorg.setxkbmap
-        xorg.iceauth # required for KDE applications (it's called by dcopserver)
+        iceauth # required for KDE applications (it's called by dcopserver)
         xorg.xlsclients
         xorg.xset
         xorg.xsetroot
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index 36741f36ac26..50ee271004da 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -38,7 +38,6 @@
   font-util,
   font-winitzki-cyrillic,
   font-xfree86-type1,
-  iceauth,
   ico,
   imake,
   libapplewm,
@@ -207,7 +206,6 @@
 self: with self; {
 
   inherit
-    iceauth
     ico
     imake
     libdmx
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 809aac56ab65..c6e4b108a7dc 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -111,6 +111,7 @@ self: super:
   libXtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
   fonttosfnt = lib.warnOnInstantiate "fonttosfnt has been removed from xorg namespace, use pkgs.fonttosfnt instead" pkgs.fonttosfnt; # added 2026-01-10
   gccmakedep = lib.warnOnInstantiate "gccmakedep has been removed from xorg namespace, use pkgs.gccmakedep instead" pkgs.gccmakedep; # added 2026-01-10
+  iceauth = lib.warnOnInstantiate "iceauth has been removed from xorg namespace, use pkgs.iceauth instead" pkgs.iceauth; # added 2026-01-10
   luit = lib.warnOnInstantiate "luit has been removed from xorg namespace, use pkgs.luit instead" pkgs.luit; # added 2026-01-10
   xf86videoglide = throw "The Xorg Glide video driver has been archived upstream due to being obsolete"; # added 2025-12-13
   xf86videoglint = throw ''
