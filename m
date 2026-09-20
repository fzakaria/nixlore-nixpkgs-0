From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] networkmanager-vpnc: Drop
Date: Sun, 20 Sep 2026 22:48:21 +0000
Message-ID: <565363.patch.837b83ba8be3@nixpkgs.nixlore.dev>
In-Reply-To: <565363@nixpkgs.nixlore.dev>
References: <565363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565363/commits/837b83ba8be3e1de4d898a9e8ba3114115b05e2d
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It contains a serious privilege escalation issue and has been archived upstream:
https://blogs.gnome.org/mcatanzaro/2026/09/15/privilege-escalation-vulnerabilities-in-networkmanager-plugins/

networkmanager-libreswan can be used instead, though, as per
https://networkmanager.dev/docs/vpn
the connection profiles will have to be recreated and per-option parity has not been checked.
---
 .../export_nm_vpn_editor_factory_vpnc.patch   | 46 ----------
 .../ne/networkmanager-vpnc/fix-paths.patch    | 31 -------
 .../ne/networkmanager-vpnc/package.nix        | 83 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 4 files changed, 1 insertion(+), 160 deletions(-)
 delete mode 100644 pkgs/by-name/ne/networkmanager-vpnc/export_nm_vpn_editor_factory_vpnc.patch
 delete mode 100644 pkgs/by-name/ne/networkmanager-vpnc/fix-paths.patch
 delete mode 100644 pkgs/by-name/ne/networkmanager-vpnc/package.nix

diff --git a/pkgs/by-name/ne/networkmanager-vpnc/export_nm_vpn_editor_factory_vpnc.patch b/pkgs/by-name/ne/networkmanager-vpnc/export_nm_vpn_editor_factory_vpnc.patch
deleted file mode 100644
index f7567942d6a8..000000000000
--- a/pkgs/by-name/ne/networkmanager-vpnc/export_nm_vpn_editor_factory_vpnc.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-commit 4c9e26cdc9f58f0e35aa345ae3bb643bea139608
-Author: Christian Krause <chkr@plauener.de>
-Date:   Tue May 6 00:33:39 2025 +0200
-
-    Export nm_vpn_editor_factory_vpnc properly
-    
-    - commit e2fc231149165cb37a25362b85cbcd58b15a2a11 removed
-      libnm-glib version
-    - after that commit, nm_vpn_editor_factory_vpnc was not correctly
-      exported anymore which caused the settings editor be missing
-      when adding or editing a vnpc connection in gnome-control-center
-    - this commit re-adds the removed G_MODULE_EXPORT declaration
-
-diff --git a/properties/nm-vpnc-editor.c b/properties/nm-vpnc-editor.c
-index a06807d..0c8081d 100644
---- a/properties/nm-vpnc-editor.c
-+++ b/properties/nm-vpnc-editor.c
-@@ -27,7 +27,6 @@
- #include "nm-default.h"
- 
- #include "nm-vpnc-editor.h"
--#include "nm-vpnc-editor-plugin.h"
- 
- #include <nma-cert-chooser.h>
- #include <netinet/in.h>
-@@ -1130,3 +1129,20 @@ vpnc_editor_interface_init (NMVpnEditorInterface *iface)
- 	iface->get_widget = get_widget;
- 	iface->update_connection = update_connection;
- }
-+
-+/*****************************************************************************/
-+
-+#ifndef NM_VPN_OLD
-+
-+#include "nm-vpnc-editor-plugin.h"
-+
-+G_MODULE_EXPORT NMVpnEditor *
-+nm_vpn_editor_factory_vpnc (NMVpnEditorPlugin *editor_plugin,
-+                            NMConnection *connection,
-+                            GError **error)
-+{
-+       g_return_val_if_fail (!error || !*error, NULL);
-+
-+       return nm_vpnc_editor_new (connection, error);
-+}
-+#endif
diff --git a/pkgs/by-name/ne/networkmanager-vpnc/fix-paths.patch b/pkgs/by-name/ne/networkmanager-vpnc/fix-paths.patch
deleted file mode 100644
index 98238ac01f76..000000000000
--- a/pkgs/by-name/ne/networkmanager-vpnc/fix-paths.patch
+++ /dev/null
@@ -1,31 +0,0 @@
---- a/properties/nm-vpnc-editor-plugin.c
-+++ b/properties/nm-vpnc-editor-plugin.c
-@@ -161,7 +161,7 @@
- 	GError *error = NULL;
- 
- 	const char *decrypt_possible_paths[] = {
--		"/usr/lib/vpnc/cisco-decrypt",
-+		"@vpnc@/bin/cisco-decrypt",
- 		"/usr/bin/cisco-decrypt",
- 		NULL
- 	};
---- a/src/nm-vpnc-service.c
-+++ b/src/nm-vpnc-service.c
-@@ -610,7 +610,7 @@
- find_vpnc (void)
- {
- 	static const char *vpnc_paths[] = {
--		"/usr/sbin/vpnc",
-+		"@vpnc@/bin/vpnc",
- 		"/sbin/vpnc",
- 		"/usr/local/sbin/vpnc",
- 		NULL
-@@ -1308,7 +1308,7 @@
- 	_LOGD ("   vpnc interactive mode is %s", interactive_available ? "enabled" : "disabled");
- 	_LOGD ("   uses%s --bus-name \"%s\"", bus_name_free ? "" : " default", bus_name);
- 
--	if (system ("/sbin/modprobe tun") == -1)
-+	if (system ("@kmod@/bin/modprobe tun") == -1)
- 		exit (EXIT_FAILURE);
- 
- 	plugin = nm_vpnc_plugin_new (bus_name);
diff --git a/pkgs/by-name/ne/networkmanager-vpnc/package.nix b/pkgs/by-name/ne/networkmanager-vpnc/package.nix
deleted file mode 100644
index 0af7848b3b1d..000000000000
--- a/pkgs/by-name/ne/networkmanager-vpnc/package.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchpatch,
-  fetchurl,
-  replaceVars,
-  vpnc,
-  pkg-config,
-  networkmanager,
-  libsecret,
-  gtk3,
-  gtk4,
-  withGnome ? true,
-  gnome,
-  glib,
-  kmod,
-  file,
-  libnma,
-  libnma-gtk4,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "NetworkManager-vpnc";
-  version = "1.4.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/NetworkManager-vpnc/${lib.versions.majorMinor version}/NetworkManager-vpnc-${version}.tar.xz";
-    sha256 = "47KpiIAnWht1FUvDF6eGQ8/fnqfnDfTu2WSPKeolNzA=";
-  };
-
-  patches = [
-    (replaceVars ./fix-paths.patch {
-      inherit vpnc kmod;
-    })
-    # https://gitlab.gnome.org/GNOME/NetworkManager-vpnc/-/merge_requests/19
-    ./export_nm_vpn_editor_factory_vpnc.patch
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    file
-    glib
-  ];
-
-  buildInputs = [
-    vpnc
-    networkmanager
-  ]
-  ++ lib.optionals withGnome [
-    gtk3
-    gtk4
-    libsecret
-    libnma
-    libnma-gtk4
-  ];
-
-  configureFlags = [
-    "--with-gnome=${lib.boolToYesNo withGnome}"
-    "--with-gtk4=${lib.boolToYesNo withGnome}"
-    "--enable-absolute-paths"
-  ];
-
-  strictDeps = true;
-
-  passthru = {
-    updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "networkmanager-vpnc";
-      versionPolicy = "odd-unstable";
-    };
-    networkManagerPlugin = "VPN/nm-vpnc-service.name";
-  };
-
-  meta = {
-    description = "NetworkManager's VPNC plugin";
-    knownVulnerabilities = [
-      "CVE-2026-91840"
-      "CVE-2026-91841"
-    ];
-    inherit (networkmanager.meta) maintainers teams platforms;
-    license = lib.licenses.gpl2Plus;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index bed0e256eb63..77a7829e3f16 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1811,6 +1811,7 @@ mapAliases {
   netsurf.libwapcaplet = throw "'netsurf.libwapcaplet' has been renamed to/replaced by 'libwapcaplet'"; # Converted to throw 2025-10-27
   netsurf.nsgenbind = throw "'netsurf.nsgenbind' has been renamed to/replaced by 'nsgenbind'"; # Converted to throw 2025-10-27
   nettools = net-tools; # Added 2025-06-11
+  networkmanager-vpnc = throw "'networkmanager-vpnc' has been removed as insecure and archived upstream. Migrate to 'networkmanager-libreswan'"; # Added 2026-09-20
   networkmanager_strongswan = networkmanager-strongswan; # Added 2025-06-29
   newlib-nanoCross = throw "'newlib-nanoCross' has been renamed to/replaced by 'newlib-nano'"; # Converted to throw 2025-10-27
   newlibCross = throw "'newlibCross' has been renamed to/replaced by 'newlib'"; # Converted to throw 2025-10-27
