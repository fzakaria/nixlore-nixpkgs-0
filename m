From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.netbox-*: remove (moved to netboxPlugins package set)
Date: Fri, 12 Jun 2026 23:07:57 +0000
Message-ID: <531181.patch.8958184c2fde@nixpkgs.nixlore.dev>
In-Reply-To: <531181@nixpkgs.nixlore.dev>
References: <531181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531181/commits/8958184c2fdee1bc5aa1e1033a8ee9e076b5c08d
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  2 +
 .../plugins/netbox-config-backup/package.nix  |  6 ++-
 .../plugins/netbox-config-backup/package.nix  |  5 ++-
 pkgs/top-level/python-aliases.nix             | 14 ++++++
 pkgs/top-level/python-packages.nix            | 44 -------------------
 5 files changed, 24 insertions(+), 47 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index cadc135ca33b..d2b3e8a9c175 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -155,6 +155,8 @@
 
 - The deprecated `appimageTools.extractType1`, `appimageTools.extractType2`, and `appimageTools.wrapType1` aliases now emit warnings. Use `appimageTools.extract` and `appimageTools.wrapType2` instead.
 
+- netbox plugins have been moved from the python3Packages to the netboxPlugins package set.
+
 ## Other Notable Changes {#sec-nixpkgs-release-26.11-notable-changes}
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix
index 9cd6ad7e3542..deb9ab1cee60 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix
@@ -6,10 +6,12 @@
   netbox,
   pytestCheckHook,
   python,
-  netbox-napalm-plugin,
+  netboxPlugins,
   pydriller,
 }:
-
+let
+  inherit (netboxPlugins) netbox-napalm-plugin;
+in
 buildPythonPackage (finalAttrs: {
   pname = "netbox-config-backup";
   version = "2.2.2";
diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix
index 7ac13e79d45f..426769e39710 100644
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-config-backup/package.nix
@@ -5,9 +5,12 @@
   setuptools,
   netbox,
   python,
-  netbox-napalm-plugin,
+  netboxPlugins,
   pydriller,
 }:
+let
+  inherit (netboxPlugins) netbox-napalm-plugin;
+in
 buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5c0aebbe0614..6416b8a88939 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -428,6 +428,20 @@ mapAliases {
   myst-docutils = warnAlias "'myst-docutils' has been removed as it was identical to 'myst-parser'" myst-parser;
   napari-npe2 = warnAlias "napari-npe2 has been renamed to 'npe2'" npe2; # added 2026-07-28
   net2grid = throw "'net2grid' has been renamed to/replaced by 'gridnet'"; # Converted to throw 2025-10-29
+  netbox-attachments = throw "'netbox-attachments' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-bgp = throw "'netbox-bgp' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-contextmenus = throw "'netbox-contextmenus' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-contract = throw "'netbox-contract' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-dns = throw "'netbox-dns' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-documents = throw "'netbox-documents' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-floorplan-plugin = throw "'netbox-floorplan-plugin' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-interface-synchronization = throw "'netbox-interface-syncronization' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-napalm-plugin = throw "'netbox-napalm-plugin' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-plugin-prometheus-sd = throw "'netbox-plugin-prometheus-sd' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-qrcode = throw "'netbox-qrcode' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-reorder-rack = throw "'netbox-reorder-rack' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-routing = throw "'netbox-routing' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
+  netbox-topology-views = throw "'netbox-topology-views' has been moved to the 'netboxPlugins' package set"; # Added 2026-06-13
   ninja-python = throw "'ninja-python' has been renamed to/replaced by 'ninja'"; # Converted to throw 2025-10-29
   nitpick = throw "'nitpick' has been removed because it was unmaintained upstream since 2017 and using python2"; # added 2025-08-25
   nixpkgs = throw "nixpkgs has been removed as its dependency pythonix was removed"; # added 2025-07-24
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 65be08a898ce..60a5a8239396 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11900,50 +11900,6 @@ self: super: with self; {
 
   netapp-ontap = callPackage ../development/python-modules/netapp-ontap { };
 
-  netbox-attachments =
-    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
-      { };
-
-  netbox-bgp = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-bgp/package.nix { };
-
-  netbox-contextmenus =
-    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
-      { };
-
-  netbox-contract = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-contract/package.nix { };
-
-  netbox-dns = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-dns/package.nix { };
-
-  netbox-documents = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix { };
-
-  netbox-floorplan-plugin =
-    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
-      { };
-
-  netbox-interface-synchronization =
-    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
-      { };
-
-  netbox-napalm-plugin =
-    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
-      { };
-
-  netbox-plugin-prometheus-sd =
-    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
-      { };
-
-  netbox-qrcode = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix { };
-
-  netbox-reorder-rack =
-    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-reorder-rack/package.nix
-      { };
-
-  netbox-routing = callPackage ../by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix { };
-
-  netbox-topology-views =
-    callPackage ../by-name/ne/netbox_4_5/plugins/netbox-topology-views/package.nix
-      { };
-
   netcdf4 = callPackage ../development/python-modules/netcdf4 { };
 
   netdata = callPackage ../development/python-modules/netdata { };
