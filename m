From: "Honnip" <me@honnip.page>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gnomeExtensions: include the extensions for GNOME 49, 50, 51
Date: Sun, 18 Oct 2026 10:00:58 +0000
Message-ID: <575552.patch.73930ebc8eb2@nixpkgs.nixlore.dev>
In-Reply-To: <575552@nixpkgs.nixlore.dev>
References: <575552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575552/commits/73930ebc8eb277bf10cbcdd0101eb0315e201fa8
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/collisions.json  | 12 +-----------
 pkgs/desktops/gnome/extensions/default.nix      |  2 +-
 .../gnome/extensions/extensionOverrides.nix     | 17 -----------------
 .../gnome/extensions/extensionRenames.nix       |  9 +--------
 .../gnome/extensions/update-extensions.py       |  2 +-
 5 files changed, 4 insertions(+), 38 deletions(-)

diff --git a/pkgs/desktops/gnome/extensions/collisions.json b/pkgs/desktops/gnome/extensions/collisions.json
index 0c5d09724e6d..13ef0b3dc1af 100644
--- a/pkgs/desktops/gnome/extensions/collisions.json
+++ b/pkgs/desktops/gnome/extensions/collisions.json
@@ -32,10 +32,6 @@
     "InternetSpeedMeter@alshakib.dev",
     "speed-meter@mojahid.lunecode.com"
   ],
-  "lock-keys": [
-    "lockkeys@febueldo.test",
-    "lockkeys@vaina.lt"
-  ],
   "memento-mori": [
     "memento-mori@paveloom",
     "memento-mori@vedeshpadal"
@@ -76,9 +72,7 @@
   "system-monitor": [
     "System_Monitor@bghome.gmail.com",
     "sysmonitor@talhasiddique7",
-    "system-monitor@axet.github.com",
-    "system-monitor@gnome-shell-extensions.gcampax.github.com",
-    "system-monitor@jtourteau"
+    "system-monitor@gnome-shell-extensions.gcampax.github.com"
   ],
   "system-monitor-panel": [
     "system-monitor-panel@gnome-shell-extensions",
@@ -88,10 +82,6 @@
     "system-rpg@conan513",
     "system-rpg@gnome-rpg.local"
   ],
-  "tailscale-qs": [
-    "tailscale-gnome-qs@tailscale-qs.github.io",
-    "tailscale@joaophi.github.com"
-  ],
   "text-extractor": [
     "text-extractor@aditya190803",
     "text-extractor@imshaaz21.github.com"
diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
index 248d5e847e2b..8505df09cd0b 100644
--- a/pkgs/desktops/gnome/extensions/default.nix
+++ b/pkgs/desktops/gnome/extensions/default.nix
@@ -72,7 +72,7 @@ rec {
   gnome51Extensions = mapUuidNames (produceExtensionsList "51");
 
   # Keep the last three versions in here
-  gnomeExtensions = lib.trivial.pipe (gnome48Extensions // gnome49Extensions // gnome50Extensions) [
+  gnomeExtensions = lib.trivial.pipe (gnome49Extensions // gnome50Extensions // gnome51Extensions) [
     # Apply some custom patches for automatically packaged extensions
     (callPackage ./extensionOverrides.nix { })
     # Add all manually packaged extensions
diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index bde965e22e2c..7f184d84c81a 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -24,7 +24,6 @@
   smartmontools,
   replaceVars,
   stdenvNoCC,
-  touchegg,
   util-linux,
   vte,
   wrapGAppsHook3,
@@ -255,22 +254,6 @@ lib.trivial.pipe super [
     ];
   }))
 
-  (patchExtension "x11gestures@joseexposito.github.io" (old: {
-    # Extension can't find Touchegg
-    # https://github.com/NixOS/nixpkgs/issues/137621
-    postPatch = ''
-      substituteInPlace "src/touchegg/ToucheggConfig.js" \
-        --replace "GLib.build_filenamev([GLib.DIR_SEPARATOR_S, 'usr', 'share', 'touchegg', 'touchegg.conf'])" "'${touchegg}/share/touchegg/touchegg.conf'"
-    '';
-  }))
-
-  (patchExtension "pwcalc@thilomaurer.de" {
-    postPatch = ''
-      # remove unused dangling symlink
-      rm settings-importexport.ui
-    '';
-  })
-
   (patchExtension "TeaTimer@zener.sbg.at" {
     postPatch = ''
       # remove unused dangling symlink
diff --git a/pkgs/desktops/gnome/extensions/extensionRenames.nix b/pkgs/desktops/gnome/extensions/extensionRenames.nix
index a24ac564ddf3..8d98c1597f2d 100644
--- a/pkgs/desktops/gnome/extensions/extensionRenames.nix
+++ b/pkgs/desktops/gnome/extensions/extensionRenames.nix
@@ -29,9 +29,6 @@
   "InternetSpeedMeter@alshakib.dev" = "internet-speed-meter";
   "speed-meter@mojahid.lunecode.com" = "internet-speed-meter-2";
 
-  "lockkeys@febueldo.test" = "lock-keys";
-  "lockkeys@vaina.lt" = "lock-keys-2";
-
   "memento-mori@paveloom" = "memento-mori";
   "memento-mori@vedeshpadal" = "memento-mori-2";
 
@@ -62,9 +59,7 @@
 
   "system-monitor@gnome-shell-extensions.gcampax.github.com" = "system-monitor";
   "System_Monitor@bghome.gmail.com" = "system-monitor-2";
-  "system-monitor@axet.github.com" = "system-monitor-3";
   "sysmonitor@talhasiddique7" = "system-monitor-4";
-  "system-monitor@jtourteau" = "system-monitor-5";
 
   "system-monitor-panel@naimur" = "system-monitor-panel";
   "system-monitor-panel@gnome-shell-extensions" = "system-monitor-panel-2";
@@ -72,9 +67,6 @@
   "system-rpg@conan513" = "systemquest";
   "system-rpg@gnome-rpg.local" = "systemquest-2";
 
-  "tailscale-gnome-qs@tailscale-qs.github.io" = "tailscale-qs";
-  "tailscale@joaophi.github.com" = "tailscale-qs-2";
-
   "text-extractor@aditya190803" = "text-extractor";
   "text-extractor@imshaaz21.github.com" = "ocr-text-extractor";
 
@@ -90,6 +82,7 @@
   "fullscreen-to-empty-workspace2@corgijan.dev" = "fullscreen-to-empty-workspace-2";
   "power-profile@fthx" = "power-profile-indicator-2";
   "mouse-follows-focus@crisidev.org" = "mouse-follows-focus-2";
+  "lockkeys@vaina.lt" = "lock-keys-2";
 
   # ############################################################################
   # Overrides for extensions that were manually packaged in the past but are gradually
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 49c3778a8087..1b9b680f2573 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -30,7 +30,7 @@ supported_versions = {
 }
 
 # shell versions that we want to put into the gnomeExtensions attr set
-versions_to_merge = ["48", "49", "50"]
+versions_to_merge = ["49", "50", "51"]
 
 # badly packaged extensions that are known to break `process_extension`
 ignored_extensions = [
