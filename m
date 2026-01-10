From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] treewide: rename all references to xorg.xrdb to xrdb
Date: Sat, 10 Jan 2026 21:51:53 +0000
Message-ID: <478832.patch.ac90dec6d10b@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/ac90dec6d10b075ed71e9946882056cdb735abce
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 nixos/modules/services/misc/autorandr.nix    | 2 +-
 pkgs/by-name/me/megasync/package.nix         | 4 ++--
 pkgs/by-name/po/posting/package.nix          | 4 ++--
 pkgs/by-name/xq/xquartz/package.nix          | 5 +++--
 pkgs/kde/plasma/plasma-workspace/default.nix | 5 +++--
 5 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/misc/autorandr.nix b/nixos/modules/services/misc/autorandr.nix
index bf7fa7621a78..35a610305b04 100644
--- a/nixos/modules/services/misc/autorandr.nix
+++ b/nixos/modules/services/misc/autorandr.nix
@@ -327,7 +327,7 @@ in
                     echo "Unknown profle: $AUTORANDR_CURRENT_PROFILE"
                     exit 1
                 esac
-                echo "Xft.dpi: $DPI" | ''${pkgs.xorg.xrdb}/bin/xrdb -merge
+                echo "Xft.dpi: $DPI" | ''${pkgs.xrdb}/bin/xrdb -merge
               ''';
             };
           }
diff --git a/pkgs/by-name/me/megasync/package.nix b/pkgs/by-name/me/megasync/package.nix
index cf951fb801b5..dab7f505ec8f 100644
--- a/pkgs/by-name/me/megasync/package.nix
+++ b/pkgs/by-name/me/megasync/package.nix
@@ -27,7 +27,7 @@
   readline,
   sqlite,
   wget,
-  xorg,
+  xrdb,
   zlib,
 
   nix-update-script,
@@ -131,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   preFixup = ''
-    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xorg.xrdb ]})
+    qtWrapperArgs+=(--prefix PATH : ${lib.makeBinPath [ xrdb ]})
   '';
 
   passthru = {
diff --git a/pkgs/by-name/po/posting/package.nix b/pkgs/by-name/po/posting/package.nix
index cf897cd5022a..9aa6faded42c 100644
--- a/pkgs/by-name/po/posting/package.nix
+++ b/pkgs/by-name/po/posting/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   python3Packages,
-  xorg,
+  xrdb,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "posting";
@@ -24,7 +24,7 @@ python3Packages.buildPythonApplication rec {
 
   # Required for x resources themes
   buildInputs = [
-    xorg.xrdb
+    xrdb
   ];
 
   dependencies =
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 93e7287a9c69..0955e0c34ad2 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xrdb,
   xrandr,
   xpr,
   xprop,
@@ -190,7 +191,7 @@ let
     xpr
     xprop
     xrandr
-    xorg.xrdb
+    xrdb
     xorg.xrefresh
     xorg.xset
     xorg.xsetroot
@@ -248,7 +249,7 @@ stdenv.mkDerivation {
     substituteInPlace $out/etc/X11/xinit/xinitrc \
       --replace ${xinit} $out \
       --replace xmodmap ${xmodmap}/bin/xmodmap \
-      --replace xrdb ${xorg.xrdb}/bin/xrdb
+      --replace xrdb ${xrdb}/bin/xrdb
 
     mkdir -p $out/etc/X11/xinit/xinitrc.d
 
diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index e8c9adb6b277..a3b48bb95acd 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -4,6 +4,7 @@
   replaceVars,
   fontconfig,
   xorg,
+  xrdb,
   xmessage,
   lsof,
   pkg-config,
@@ -28,7 +29,7 @@ mkKdeDerivation {
       lsof = lib.getExe lsof;
       qdbus = lib.getExe' qttools "qdbus";
       xmessage = lib.getExe xmessage;
-      xrdb = lib.getExe xorg.xrdb;
+      xrdb = lib.getExe xrdb;
       # @QtBinariesDir@ only appears in the *removed* lines of the diff
       QtBinariesDir = null;
     })
@@ -68,7 +69,7 @@ mkKdeDerivation {
   # Hardcoded as QStrings, which are UTF-16 so Nix can't pick these up automatically
   postFixup = ''
     mkdir -p $out/nix-support
-    echo "${lsof} ${xmessage} ${xorg.xrdb}" > $out/nix-support/depends
+    echo "${lsof} ${xmessage} ${xrdb}" > $out/nix-support/depends
   '';
 
   passthru.providedSessions = [
