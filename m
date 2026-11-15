From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] muffin: 6.6.3 -> 6.8.6
Date: Sun, 15 Nov 2026 05:49:15 +0000
Message-ID: <588480.patch.786357217e0a@nixpkgs.nixlore.dev>
In-Reply-To: <588480@nixpkgs.nixlore.dev>
References: <588480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588480/commits/786357217e0a3347b7fdc90006182dd9f42bfda0
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/muffin/compare/6.6.3...6.8.6
---
 .../x11/desktop-managers/cinnamon.nix         |  3 +++
 pkgs/by-name/mu/muffin/fix-paths.patch        |  8 +++----
 pkgs/by-name/mu/muffin/package.nix            | 21 ++++++++++++-------
 3 files changed, 20 insertions(+), 12 deletions(-)

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index 9057ac56ec74..a3e52a30deb5 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -163,6 +163,8 @@ in
         cinnamon-screensaver = { };
       };
 
+      services.udev.packages = [ pkgs.muffin ];
+
       environment.systemPackages =
         with pkgs;
         (
@@ -210,6 +212,7 @@ in
 
             # other
             glib # for gsettings
+            muffin # for cinnamon-list-windows
             xdg-user-dirs
           ]
           ++ utils.removePackagesByName [
diff --git a/pkgs/by-name/mu/muffin/fix-paths.patch b/pkgs/by-name/mu/muffin/fix-paths.patch
index 6ac0a431f61f..773cc3f2627b 100644
--- a/pkgs/by-name/mu/muffin/fix-paths.patch
+++ b/pkgs/by-name/mu/muffin/fix-paths.patch
@@ -1,13 +1,13 @@
 diff --git a/src/core/util.c b/src/core/util.c
-index 57b73747d..f424cc81c 100644
+index d8f05aa92..f424cc81c 100644
 --- a/src/core/util.c
 +++ b/src/core/util.c
-@@ -636,7 +636,7 @@ meta_show_dialog (const char *type,
+@@ -628,7 +628,7 @@ meta_show_dialog (const char *type,
  
    args = g_ptr_array_new ();
  
--  append_argument (args, "zenity");
-+  append_argument (args, "@zenity@/bin/zenity");
+-  append_argument (args, "xenity");
++  append_argument (args, "@xenity@/bin/xenity");
    append_argument (args, type);
  
    if (display)
diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
index e8de00d00c28..4201103bfa48 100644
--- a/pkgs/by-name/mu/muffin/package.nix
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -5,7 +5,6 @@
   replaceVars,
   cairo,
   cinnamon-desktop,
-  dbus,
   desktop-file-utils,
   egl-wayland,
   glib,
@@ -16,7 +15,6 @@
   libcanberra,
   libdrm,
   libgbm,
-  libgnomekbd,
   libgudev,
   libinput,
   libstartup_notification,
@@ -24,6 +22,7 @@
   libxcvt,
   libxdamage,
   libxkbcommon,
+  libxkbfile,
   libxtst,
   mesa-gl-headers,
   meson,
@@ -36,14 +35,18 @@
   wayland-protocols,
   wayland-scanner,
   wrapGAppsHook3,
+  xenity,
+  xkeyboard-config,
   xorg-server,
   xwayland,
-  zenity,
 }:
 
+let
+  pythonEnv = python3.withPackages (ps: [ ps.pygobject3 ]);
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "muffin";
-  version = "6.6.3";
+  version = "6.8.6";
 
   outputs = [
     "out"
@@ -55,12 +58,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "linuxmint";
     repo = "muffin";
     rev = finalAttrs.version;
-    hash = "sha256-PNL6PAZinds+kqCUCesJkTS+93juhm35sPE7RFUdxeU=";
+    hash = "sha256-QgLBqb+VuYOxsAkiFw/leL8vQK6nlmIiYgTs2uHiIv8=";
   };
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      inherit zenity;
+      inherit xenity;
     })
   ];
 
@@ -79,14 +82,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cairo
     cinnamon-desktop
-    dbus
     egl-wayland
     glib
     gtk3
     libcanberra
     libdrm
     libgbm
-    libgnomekbd
     libgudev
     libinput
     libstartup_notification
@@ -94,10 +95,13 @@ stdenv.mkDerivation (finalAttrs: {
     libxcvt
     libxdamage
     libxkbcommon
+    libxkbfile
     pipewire
+    pythonEnv
     udev
     wayland
     wayland-protocols
+    xkeyboard-config
     xwayland
   ];
 
@@ -113,6 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Based on Mint's debian/rules.
     "-Dwayland_eglstream=true"
     "-Dxwayland_path=${lib.getExe xwayland}"
+    "-Dudev_dir=${placeholder "out"}/lib/udev"
   ];
 
   postPatch = ''
