From: "Scriptkiddi" <fritz@otlinghaus.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-fortisslvpn: add fix for pppd-2.5.2
Date: Wed, 17 Sep 2025 10:38:42 +0000
Message-ID: <443701.patch.a3b8c00f2b60@nixpkgs.nixlore.dev>
In-Reply-To: <443701@nixpkgs.nixlore.dev>
References: <443701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443701/commits/a3b8c00f2b60a6b6ec463c0c43a89de990940b1c
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/networkmanager-fortisslvpn/package.nix |  1 +
 .../pppd-accept-remote.patch                  | 32 +++++++++++++++++++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ne/networkmanager-fortisslvpn/pppd-accept-remote.patch

diff --git a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
index dbc2551ad2fe..c03e224044a2 100644
--- a/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
+++ b/pkgs/by-name/ne/networkmanager-fortisslvpn/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation rec {
       inherit openfortivpn;
     })
     ./support-ppp-2.5.0.patch
+    ./pppd-accept-remote.patch
   ];
 
   strictDeps = true;
diff --git a/pkgs/by-name/ne/networkmanager-fortisslvpn/pppd-accept-remote.patch b/pkgs/by-name/ne/networkmanager-fortisslvpn/pppd-accept-remote.patch
new file mode 100644
index 000000000000..29eb016e2930
--- /dev/null
+++ b/pkgs/by-name/ne/networkmanager-fortisslvpn/pppd-accept-remote.patch
@@ -0,0 +1,32 @@
+From cea75ece3eaecb17922feda81a4ee81718536d1a Mon Sep 17 00:00:00 2001
+From: Mikhail Novosyolov <m.novosyolov@rosalinux.ru>
+Date: Fri, 14 Mar 2025 07:14:43 +0300
+Subject: [PATCH] Fix routing with pppd 2.5
+
+Tested on ROSA 13 with pppd-2.5.2 and openfortivpn-1.23.1.
+Without this change, routes are not set up correctly and connection does not work properly.
+
+Solution is from https://aur.archlinux.org/packages/networkmanager-fortisslvpn (see PKGBLUILD and comments).
+---
+ src/nm-fortisslvpn-service.c | 4 ++++
+ 1 file changed, 4 insertions(+)
+
+diff --git a/src/nm-fortisslvpn-service.c b/src/nm-fortisslvpn-service.c
+index 8796ace..8f69333 100644
+--- a/src/nm-fortisslvpn-service.c
++++ b/src/nm-fortisslvpn-service.c
+@@ -225,7 +225,11 @@ run_openfortivpn (NMFortisslvpnPlugin *plugin, NMSettingVpn *s_vpn, GError **err
+ 	g_ptr_array_add (argv, (gpointer) g_strdup ("-c"));
+ 	g_ptr_array_add (argv, (gpointer) g_strdup (priv->config_file));
+ 
++#if WITH_PPP_VERSION >= PPP_VERSION(2,5,0)
++	g_ptr_array_add (argv, (gpointer) g_strdup ("--pppd-accept-remote"));
++#else
+ 	g_ptr_array_add (argv, (gpointer) g_strdup ("--no-routes"));
++#endif
+ 	g_ptr_array_add (argv, (gpointer) g_strdup ("--no-dns"));
+ 	ip4_config = nm_connection_get_setting_ip4_config (priv->connection);
+ 	if (!nm_setting_ip_config_get_ignore_auto_dns (ip4_config)) {
+-- 
+GitLab
+
