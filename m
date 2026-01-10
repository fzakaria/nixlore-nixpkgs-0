From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] treewide: rename all references to xorg.xmessage to xmessage
Date: Sat, 10 Jan 2026 21:51:47 +0000
Message-ID: <478832.patch.6e0fdb095689@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/6e0fdb095689a16a60fdb16b0c54af8162669702
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/modules/services/monitoring/smartd.nix                | 2 +-
 nixos/modules/services/x11/window-managers/xmonad.nix       | 2 +-
 pkgs/by-name/fb/fbmenugen/package.nix                       | 6 +++---
 pkgs/by-name/xq/xquartz/package.nix                         | 3 ++-
 .../development/python-modules/pyvirtualdisplay/default.nix | 3 ++-
 pkgs/kde/plasma/plasma-workspace/default.nix                | 5 +++--
 6 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index 388b0829f742..4eaf17be76d1 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -57,7 +57,7 @@ let
 
       $SMARTD_FULLMESSAGE
       EOF
-      } | ${pkgs.xorg.xmessage}/bin/xmessage -file - 2>/dev/null &
+      } | ${pkgs.xmessage}/bin/xmessage -file - 2>/dev/null &
     ''}
   '';
 
diff --git a/nixos/modules/services/x11/window-managers/xmonad.nix b/nixos/modules/services/x11/window-managers/xmonad.nix
index 78cfce01201c..29b739db5510 100644
--- a/nixos/modules/services/x11/window-managers/xmonad.nix
+++ b/nixos/modules/services/x11/window-managers/xmonad.nix
@@ -53,7 +53,7 @@ let
           --set XMONAD_GHC "${xmonadEnv}/bin/ghc" \
         ''
         + ''
-          --set XMONAD_XMESSAGE "${pkgs.xorg.xmessage}/bin/xmessage"
+          --set XMONAD_XMESSAGE "${pkgs.xmessage}/bin/xmessage"
         ''
       );
 
diff --git a/pkgs/by-name/fb/fbmenugen/package.nix b/pkgs/by-name/fb/fbmenugen/package.nix
index 5e56e114376f..9d9fe7d7b1a5 100644
--- a/pkgs/by-name/fb/fbmenugen/package.nix
+++ b/pkgs/by-name/fb/fbmenugen/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   perlPackages,
   replaceVars,
-  xorg,
+  xmessage,
   wrapGAppsHook3,
   gitUpdater,
 }:
@@ -24,7 +24,7 @@ perlPackages.buildPerlPackage rec {
 
   patches = [
     (replaceVars ./0001-Fix-paths.patch {
-      xmessage = xorg.xmessage;
+      xmessage = xmessage;
       inherit fluxbox gnused;
       # replaced in postPatch
       fbmenugen = null;
@@ -46,7 +46,7 @@ perlPackages.buildPerlPackage rec {
     perlPackages.Gtk3
     perlPackages.LinuxDesktopFiles
     perlPackages.perl
-    xorg.xmessage
+    xmessage
   ];
 
   dontConfigure = true;
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 7c938b258c23..35c458192491 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xmessage,
   xlsclients,
   xlsatoms,
   xkill,
@@ -180,7 +181,7 @@ let
     xkill
     xlsatoms
     xlsclients
-    xorg.xmessage
+    xmessage
     xorg.xmodmap
     xorg.xpr
     xorg.xprop
diff --git a/pkgs/development/python-modules/pyvirtualdisplay/default.nix b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
index 5f49de0c8037..a9768b8ee620 100644
--- a/pkgs/development/python-modules/pyvirtualdisplay/default.nix
+++ b/pkgs/development/python-modules/pyvirtualdisplay/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   replaceVars,
   xorg,
+  xmessage,
   xdpyinfo,
   xauth,
 
@@ -53,7 +54,7 @@ buildPythonPackage rec {
     pytestCheckHook
     (vncdo.overridePythonAttrs { doCheck = false; })
     xorg.xorgserver
-    xorg.xmessage
+    xmessage
     xorg.xvfb
   ];
 
diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index ebfa90da040d..e8c9adb6b277 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -4,6 +4,7 @@
   replaceVars,
   fontconfig,
   xorg,
+  xmessage,
   lsof,
   pkg-config,
   spirv-tools,
@@ -26,7 +27,7 @@ mkKdeDerivation {
       fcMatch = lib.getExe' fontconfig "fc-match";
       lsof = lib.getExe lsof;
       qdbus = lib.getExe' qttools "qdbus";
-      xmessage = lib.getExe xorg.xmessage;
+      xmessage = lib.getExe xmessage;
       xrdb = lib.getExe xorg.xrdb;
       # @QtBinariesDir@ only appears in the *removed* lines of the diff
       QtBinariesDir = null;
@@ -67,7 +68,7 @@ mkKdeDerivation {
   # Hardcoded as QStrings, which are UTF-16 so Nix can't pick these up automatically
   postFixup = ''
     mkdir -p $out/nix-support
-    echo "${lsof} ${xorg.xmessage} ${xorg.xrdb}" > $out/nix-support/depends
+    echo "${lsof} ${xmessage} ${xorg.xrdb}" > $out/nix-support/depends
   '';
 
   passthru.providedSessions = [
