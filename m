From: "Raphael Borun Das Gupta" <jj@raphael.dasgupta.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmymoney: add gappsWrapperArgs to qtWrapperArgs
Date: Mon, 13 Apr 2026 20:38:43 +0000
Message-ID: <509718.patch.72abb2725c0b@nixpkgs.nixlore.dev>
In-Reply-To: <509718@nixpkgs.nixlore.dev>
References: <509718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509718/commits/72abb2725c0ba17e27b4b46069f49bee55071883
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so that attempting to export a report (as well as presumably any other
action requiring a file chooser dialog) will work again also on GNOME,
rather than crashing with
	(kmymoney:26393): GLib-GIO-ERROR **: 16:18:43.780: Settings schema ‘org.gtk.Settings.FileChooser’ is not installed

This change was authored following the example of
https://github.com/NixOS/nixpkgs/pull/507382
as of 1e50738ad31484af01cf19167ff713898477312d,
though with the addition of TODO comments to remind me to revert this
once the underlying problem has been solved globally in nixpkgs.
---
 pkgs/by-name/km/kmymoney/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/km/kmymoney/package.nix b/pkgs/by-name/km/kmymoney/package.nix
index a6b1451f87a6..91e213fc146a 100644
--- a/pkgs/by-name/km/kmymoney/package.nix
+++ b/pkgs/by-name/km/kmymoney/package.nix
@@ -15,6 +15,8 @@
   libical,
   libofx,
   sqlcipher,
+  # TODO: Remove wrapGAppsHook* once PR #507455 or an alternative lands.
+  wrapGAppsHook3,
 
   # Needed for running tests:
   xvfb-run,
@@ -41,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     graphviz
     pkg-config
     python3.pkgs.wrapPython
+    wrapGAppsHook3
   ]
   ++ (with kdePackages; [
     extra-cmake-modules
@@ -93,6 +96,12 @@ stdenv.mkDerivation (finalAttrs: {
       "kmymoney/plugins/woob/interface/kmymoneywoob.py"
   '';
 
+  dontWrapGApps = true; # TODO: Remove this when removing wrapGAppsHook*.
+
+  preFixup = ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   # libpython is required by the python interpreter embedded in kmymoney, so we
   # need to explicitly tell autoPatchelf about it.
   postFixup = ''
