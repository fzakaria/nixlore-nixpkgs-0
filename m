From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wpa_supplicant: migrate to by-name
Date: Mon, 20 Apr 2026 17:57:43 +0000
Message-ID: <511813.patch.71a6fd4712c7@nixpkgs.nixlore.dev>
In-Reply-To: <511813@nixpkgs.nixlore.dev>
References: <511813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511813/commits/71a6fd4712c7ba7784542042f1d48804503d105a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../wp/wpa_supplicant/multiple-configs.patch  | 163 ++++++++++++++++
 pkgs/by-name/wp/wpa_supplicant/package.nix    | 183 ++++++++++++++++++
 .../wpa_supplicant/unprivileged-daemon.patch  | 133 +++++++++++++
 .../unsurprising-ext-password.patch           |  66 +++++++
 .../linux/wpa_supplicant/default.nix          | 183 ------------------
 .../wpa_supplicant/multiple-configs.patch     | 163 ----------------
 .../wpa_supplicant/unprivileged-daemon.patch  | 133 -------------
 .../unsurprising-ext-password.patch           |  66 -------
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 545 insertions(+), 547 deletions(-)
 create mode 100644 pkgs/by-name/wp/wpa_supplicant/multiple-configs.patch
 create mode 100644 pkgs/by-name/wp/wpa_supplicant/package.nix
 create mode 100644 pkgs/by-name/wp/wpa_supplicant/unprivileged-daemon.patch
 create mode 100644 pkgs/by-name/wp/wpa_supplicant/unsurprising-ext-password.patch
 delete mode 100644 pkgs/os-specific/linux/wpa_supplicant/default.nix
 delete mode 100644 pkgs/os-specific/linux/wpa_supplicant/multiple-configs.patch
 delete mode 100644 pkgs/os-specific/linux/wpa_supplicant/unprivileged-daemon.patch
 delete mode 100644 pkgs/os-specific/linux/wpa_supplicant/unsurprising-ext-password.patch

diff --git a/pkgs/by-name/wp/wpa_supplicant/multiple-configs.patch b/pkgs/by-name/wp/wpa_supplicant/multiple-configs.patch
new file mode 100644
index 000000000000..f7d88c9cbe93
--- /dev/null
+++ b/pkgs/by-name/wp/wpa_supplicant/multiple-configs.patch
@@ -0,0 +1,163 @@
+commit ca4bcfbd9d2233c90080b9ad400bf576db221781
+Author: rnhmjoj <rnhmjoj@inventati.org>
+Date:   Sat Sep 13 13:54:00 2025 +0200
+
+    wpa_supplicant: allow multiple config files with -I
+    
+    This change allows to load multiple addition configuration files in
+    wpa_supplicant by repeating the -I option.
+    
+    Signed-off-by: Michele Guerini Rocco <rnhmjoj@inventati.org>
+
+diff --git a/wpa_supplicant/doc/docbook/wpa_supplicant.sgml b/wpa_supplicant/doc/docbook/wpa_supplicant.sgml
+index df538e332..71195d0d3 100644
+--- a/wpa_supplicant/doc/docbook/wpa_supplicant.sgml
++++ b/wpa_supplicant/doc/docbook/wpa_supplicant.sgml
+@@ -358,7 +358,8 @@
+       <varlistentry>
+ 	<term>-I filename</term>
+ 	<listitem>
+-          <para>Path to additional configuration file.</para>
++          <para>Path to additional configuration file
++          (can be repeat to add multiple files).</para>
+ 	</listitem>
+       </varlistentry>
+ 
+diff --git a/wpa_supplicant/main.c b/wpa_supplicant/main.c
+index 9229eb51f..ff877f3b9 100644
+--- a/wpa_supplicant/main.c
++++ b/wpa_supplicant/main.c
+@@ -76,7 +76,7 @@ static void usage(void)
+ 	       "  -G = global ctrl_interface group\n"
+ 	       "  -h = show this help text\n"
+ 	       "  -i = interface name\n"
+-	       "  -I = additional configuration file\n"
++	       "  -I = additional configuration file (can be repeated)\n"
+ 	       "  -K = include keys (passwords, etc.) in debug output\n"
+ 	       "  -L = show license (BSD)\n"
+ #ifdef CONFIG_P2P
+@@ -183,7 +183,8 @@ int main(int argc, char *argv[])
+ {
+ 	int c, i;
+ 	struct wpa_interface *ifaces, *iface;
+-	int iface_count, exitcode = -1;
++	int iface_count, conf_count = 0, exitcode = -1;
++	size_t path_size;
+ 	struct wpa_params params;
+ 	struct wpa_global *global;
+ 
+@@ -253,7 +254,15 @@ int main(int argc, char *argv[])
+ 			iface->ifname = optarg;
+ 			break;
+ 		case 'I':
+-			iface->confanother = optarg;
++			if (conf_count >= 15) {
++				wpa_printf(MSG_ERROR,
++				           "too many additional configuration files");
++				goto out;
++			}
++			path_size = 1 + os_strlen(optarg);
++			iface->confanother[conf_count] = os_malloc(path_size);
++			os_memcpy(iface->confanother[conf_count], optarg, path_size);
++			conf_count++;
+ 			break;
+ 		case 'K':
+ 			params.wpa_debug_show_keys++;
+diff --git a/wpa_supplicant/wpa_supplicant.c b/wpa_supplicant/wpa_supplicant.c
+index d45002fd9..af5836ef5 100644
+--- a/wpa_supplicant/wpa_supplicant.c
++++ b/wpa_supplicant/wpa_supplicant.c
+@@ -675,8 +675,10 @@ static void wpa_supplicant_cleanup(struct wpa_supplicant *wpa_s)
+ 	os_free(wpa_s->confname);
+ 	wpa_s->confname = NULL;
+ 
+-	os_free(wpa_s->confanother);
+-	wpa_s->confanother = NULL;
++	for (i = 0; wpa_s->confanother[i] != NULL; i++) {
++		os_free(wpa_s->confanother[i]);
++		wpa_s->confanother[i] = NULL;
++	}
+ 
+ 	os_free(wpa_s->last_con_fail_realm);
+ 	wpa_s->last_con_fail_realm = NULL;
+@@ -1404,6 +1406,7 @@ int wpa_supplicant_reload_configuration(struct wpa_supplicant *wpa_s)
+ 	struct wpa_config *conf;
+ 	int reconf_ctrl;
+ 	int old_ap_scan;
++	int i;
+ 
+ 	if (wpa_s->confname == NULL)
+ 		return -1;
+@@ -1413,12 +1416,14 @@ int wpa_supplicant_reload_configuration(struct wpa_supplicant *wpa_s)
+ 			"file '%s' - exiting", wpa_s->confname);
+ 		return -1;
+ 	}
+-	if (wpa_s->confanother &&
+-	    !wpa_config_read(wpa_s->confanother, conf, true)) {
+-		wpa_msg(wpa_s, MSG_ERROR,
+-			"Failed to parse the configuration file '%s' - exiting",
+-			wpa_s->confanother);
+-		return -1;
++
++	for (i = 0; wpa_s->confanother[i] != NULL; i++) {
++		if (!wpa_config_read(wpa_s->confanother[i], conf, true)) {
++			wpa_msg(wpa_s, MSG_ERROR,
++				"Failed to parse the configuration file '%s' - exiting",
++				wpa_s->confanother[i]);
++			return -1;
++		}
+ 	}
+ 
+ 	conf->changed_parameters = (unsigned int) -1;
+@@ -7658,13 +7663,16 @@ static int wpa_supplicant_init_iface(struct wpa_supplicant *wpa_s,
+ 				   "configuration '%s'.", wpa_s->confname);
+ 			return -1;
+ 		}
+-		wpa_s->confanother = os_rel2abs_path(iface->confanother);
+-		if (wpa_s->confanother &&
+-		    !wpa_config_read(wpa_s->confanother, wpa_s->conf, true)) {
+-			wpa_printf(MSG_ERROR,
+-				   "Failed to read or parse configuration '%s'.",
+-				   wpa_s->confanother);
+-			return -1;
++
++		for (int i = 0; iface->confanother[i] != NULL; i++) {
++			wpa_s->confanother[i] = os_rel2abs_path(iface->confanother[i]);
++			if (wpa_s->confanother[i] &&
++					!wpa_config_read(wpa_s->confanother[i], wpa_s->conf, true)) {
++				wpa_printf(MSG_ERROR,
++						 "Failed to read or parse configuration '%s'.",
++						 wpa_s->confanother[i]);
++				return -1;
++			}
+ 		}
+ 
+ 		/*
+diff --git a/wpa_supplicant/wpa_supplicant_i.h b/wpa_supplicant/wpa_supplicant_i.h
+index 2f77413d5..84c009e78 100644
+--- a/wpa_supplicant/wpa_supplicant_i.h
++++ b/wpa_supplicant/wpa_supplicant_i.h
+@@ -66,12 +66,12 @@ struct wpa_interface {
+ 	const char *confname;
+ 
+ 	/**
+-	 * confanother - Additional configuration name (file or profile) name
++	 * confanother - Additional configuration names (file or profile) name
+ 	 *
+ 	 * This can also be %NULL when the additional configuration file is not
+ 	 * used.
+ 	 */
+-	const char *confanother;
++	char *confanother[16];
+ 
+ 	/**
+ 	 * ctrl_interface - Control interface parameter
+@@ -713,7 +713,7 @@ struct wpa_supplicant {
+ 	char bridge_ifname[16];
+ 
+ 	char *confname;
+-	char *confanother;
++	char *confanother[16];
+ 
+ 	struct wpa_config *conf;
+ 	int countermeasures;
diff --git a/pkgs/by-name/wp/wpa_supplicant/package.nix b/pkgs/by-name/wp/wpa_supplicant/package.nix
new file mode 100644
index 000000000000..64c3e9c0bf75
--- /dev/null
+++ b/pkgs/by-name/wp/wpa_supplicant/package.nix
@@ -0,0 +1,183 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  openssl,
+  pkg-config,
+  libnl,
+  nixosTests,
+  wpa_supplicant_gui,
+  dbusSupport ? !stdenv.hostPlatform.isStatic,
+  dbus,
+  withReadline ? true,
+  readline,
+  withPcsclite ? !stdenv.hostPlatform.isStatic,
+  pcsclite,
+  unprivileged ? true,
+}:
+
+stdenv.mkDerivation rec {
+  version = "2.11";
+
+  pname = "wpa_supplicant";
+
+  src = fetchurl {
+    url = "https://w1.fi/releases/${pname}-${version}.tar.gz";
+    sha256 = "sha256-kS6gb3TjCo42+7aAZNbN/yGNjVkdsPxddd7myBrH/Ao=";
+  };
+
+  patches = [
+    (fetchpatch {
+      name = "revert-change-breaking-auth-broadcom.patch";
+      url = "https://w1.fi/cgit/hostap/patch/?id=41638606054a09867fe3f9a2b5523aa4678cbfa5";
+      hash = "sha256-X6mBbj7BkW66aYeSCiI3JKBJv10etLQxaTRfRgwsFmM=";
+      revert = true;
+    })
+    (fetchpatch {
+      name = "suppress-ctrl-event-signal-change.patch";
+      url = "https://w1.fi/cgit/hostap/patch/?id=c330b5820eefa8e703dbce7278c2a62d9c69166a";
+      hash = "sha256-5ti5OzgnZUFznjU8YH8Cfktrj4YBzsbbrEbNvec+ppQ=";
+    })
+    (fetchpatch {
+      name = "ensure-full-key-match";
+      url = "https://git.w1.fi/cgit/hostap/patch/?id=1ce37105da371c8b9cf3f349f78f5aac77d40836";
+      hash = "sha256-leCk0oexNBZyVK5Q5gR4ZcgWxa0/xt/aU+DssTa0UwE=";
+    })
+    ./unsurprising-ext-password.patch
+    ./multiple-configs.patch
+  ]
+  ++ lib.optional unprivileged ./unprivileged-daemon.patch;
+
+  # TODO: Patch epoll so that the dbus actually responds
+  # TODO: Figure out how to get privsep working, currently getting SIGBUS
+  extraConfig = ''
+    #CONFIG_ELOOP_EPOLL=y
+    #CONFIG_PRIVSEP=y
+    #CONFIG_TLSV12=y see #8332
+    CONFIG_AP=y
+    CONFIG_BGSCAN_LEARN=y
+    CONFIG_BGSCAN_SIMPLE=y
+    CONFIG_DEBUG_SYSLOG=y
+    CONFIG_EAP_EKE=y
+    CONFIG_EAP_FAST=y
+    CONFIG_EAP_GPSK=y
+    CONFIG_EAP_GPSK_SHA256=y
+    CONFIG_EAP_IKEV2=y
+    CONFIG_EAP_PAX=y
+    CONFIG_EAP_PWD=y
+    CONFIG_EAP_SAKE=y
+    CONFIG_ELOOP=eloop
+    CONFIG_EXT_PASSWORD_FILE=y
+    CONFIG_HS20=y
+    CONFIG_HT_OVERRIDES=y
+    CONFIG_IEEE80211AC=y
+    CONFIG_IEEE80211AX=y
+    CONFIG_IEEE80211BE=y
+    CONFIG_IEEE80211N=y
+    CONFIG_IEEE80211R=y
+    CONFIG_IEEE80211W=y
+    CONFIG_INTERNETWORKING=y
+    CONFIG_L2_PACKET=linux
+    CONFIG_LIBNL32=y
+    CONFIG_MESH=y
+    CONFIG_OWE=y
+    CONFIG_P2P=y
+    CONFIG_SAE_PK=y
+    CONFIG_TDLS=y
+    CONFIG_TLS=openssl
+    CONFIG_TLSV11=y
+    CONFIG_VHT_OVERRIDES=y
+    CONFIG_WNM=y
+    CONFIG_WPS=y
+    CONFIG_WPS_ER=y
+    CONFIG_WPS_NFS=y
+    CONFIG_SUITEB=y
+    CONFIG_SUITEB192=y
+  ''
+  + lib.optionalString withPcsclite ''
+    CONFIG_EAP_SIM=y
+    CONFIG_EAP_AKA=y
+    CONFIG_EAP_AKA_PRIME=y
+    CONFIG_PCSC=y
+  ''
+  + lib.optionalString dbusSupport ''
+    CONFIG_CTRL_IFACE_DBUS=y
+    CONFIG_CTRL_IFACE_DBUS_NEW=y
+    CONFIG_CTRL_IFACE_DBUS_INTRO=y
+  ''
+  # Upstream uses conditionals based on ifdef, so opposite of =y is
+  # not =n, as one may expect, but undefine.
+  #
+  # This config is sourced into makefile.
+  + lib.optionalString (!dbusSupport) ''
+    undefine CONFIG_CTRL_IFACE_DBUS
+    undefine CONFIG_CTRL_IFACE_DBUS_NEW
+    undefine CONFIG_CTRL_IFACE_DBUS_INTRO
+  ''
+  + (
+    if withReadline then
+      ''
+        CONFIG_READLINE=y
+      ''
+    else
+      ''
+        CONFIG_WPA_CLI_EDIT=y
+      ''
+  );
+
+  preBuild = ''
+    for manpage in wpa_supplicant/doc/docbook/wpa_supplicant.conf* ; do
+      substituteInPlace "$manpage" --replace /usr/share/doc $out/share/doc
+    done
+    cd wpa_supplicant
+    cp -v defconfig .config
+    echo "$extraConfig" >> .config
+    cat -n .config
+    substituteInPlace Makefile --replace /usr/local $out
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE \
+      -I$(echo "${lib.getDev libnl}"/include/libnl*/) \
+      ${lib.optionalString withPcsclite "-I${lib.getDev pcsclite}/include/PCSC/"}"
+  '';
+
+  buildInputs = [
+    openssl
+    libnl
+  ]
+  ++ lib.optional dbusSupport dbus
+  ++ lib.optional withReadline readline
+  ++ lib.optional withPcsclite pcsclite;
+
+  nativeBuildInputs = [ pkg-config ];
+
+  postInstall = ''
+    mkdir -p $out/share/man/man5 $out/share/man/man8
+    cp -v "doc/docbook/"*.5 $out/share/man/man5/
+    cp -v "doc/docbook/"*.8 $out/share/man/man8/
+  ''
+  + lib.optionalString dbusSupport ''
+    mkdir -p $out/share/dbus-1/system.d $out/share/dbus-1/system-services $out/etc/systemd/system
+    cp -v "dbus/"*service $out/share/dbus-1/system-services
+    cp -v dbus/dbus-wpa_supplicant.conf $out/share/dbus-1/system.d
+    cp -v "systemd/"*.service $out/etc/systemd/system
+  ''
+  + ''
+    rm $out/share/man/man8/wpa_priv.8
+    install -Dm444 wpa_supplicant.conf $out/share/doc/wpa_supplicant/wpa_supplicant.conf.example
+  '';
+
+  passthru.tests = {
+    inherit (nixosTests) wpa_supplicant;
+    inherit wpa_supplicant_gui; # inherits the src+version updates
+  };
+
+  meta = {
+    homepage = "https://w1.fi/wpa_supplicant/";
+    description = "Tool for connecting to WPA and WPA2-protected wireless networks";
+    license = lib.licenses.bsd3;
+    maintainers = [
+    ];
+    platforms = lib.platforms.linux;
+    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "w1.fi" version;
+  };
+}
diff --git a/pkgs/by-name/wp/wpa_supplicant/unprivileged-daemon.patch b/pkgs/by-name/wp/wpa_supplicant/unprivileged-daemon.patch
new file mode 100644
index 000000000000..8df587722b79
--- /dev/null
+++ b/pkgs/by-name/wp/wpa_supplicant/unprivileged-daemon.patch
@@ -0,0 +1,133 @@
+commit 47cc80d3056f8a783ce1caabeb0a8b5379cba3d1
+Author: rnhmjoj <rnhmjoj@inventati.org>
+Date:   Mon Feb 2 08:24:24 2026 +0100
+
+    Fixes for running wpa_supplicant unprivileged
+    
+    1. Ensure appropriate group ownership and permissions on the client sockets.
+       Motivation: clients communicate with the daemon by creating "client"
+       sockets; by default this is owned by the user running the client,
+       so it may be inaccessible by the daemon.
+    
+    2. Move the "control" sockets under a subdirectory of /run/wpa_supplicant.
+       Motivation: wpa_supplicant will try to adjust the ownership of the
+       sockets directory, even if they are fine, and fail.
+    
+    3. Move the "client" under a subdirectory of /run/wpa_supplicant instead
+       of tmp. Motivation: this allows to unshare /tmp.
+    
+    4. Extend the dbus policy to allow the wpa_supplicant user/group.
+
+diff --git a/src/common/wpa_ctrl.c b/src/common/wpa_ctrl.c
+index 7e197f094..6bfb09111 100644
+--- a/src/common/wpa_ctrl.c
++++ b/src/common/wpa_ctrl.c
+@@ -15,6 +15,8 @@
+ #include <fcntl.h>
+ #include <sys/un.h>
+ #include <unistd.h>
++#include <sys/types.h>
++#include <grp.h>
+ #include <fcntl.h>
+ #endif /* CONFIG_CTRL_IFACE_UNIX */
+ #ifdef CONFIG_CTRL_IFACE_UDP_REMOTE
+@@ -165,6 +167,14 @@ try_again:
+ 		return NULL;
+ 	}
+ 
++	/* Set the client socket owner group to "wpa_supplicant"
++	 * and ensure group and user permissions are the same */
++	struct group *grp = getgrnam("wpa_supplicant");
++	if (grp != NULL) {
++		lchown(ctrl->local.sun_path, -1, grp->gr_gid);
++		chmod(ctrl->local.sun_path, S_IRUSR | S_IWUSR | S_IRGRP | S_IWGRP);
++	}
++
+ #ifdef ANDROID
+ 	/* Set group even if we do not have privileges to change owner */
+ 	lchown(ctrl->local.sun_path, -1, AID_WIFI);
+diff --git a/wpa_supplicant/dbus/dbus-wpa_supplicant.conf b/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
+index e81b495f4..c371dd11f 100644
+--- a/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
++++ b/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
+@@ -4,7 +4,12 @@
+ <busconfig>
+         <policy user="root">
+                 <allow own="fi.w1.wpa_supplicant1"/>
+-
++                <allow send_destination="fi.w1.wpa_supplicant1"/>
++                <allow send_interface="fi.w1.wpa_supplicant1"/>
++                <allow receive_sender="fi.w1.wpa_supplicant1" receive_type="signal"/>
++        </policy>
++        <policy group="wpa_supplicant">
++                <allow own="fi.w1.wpa_supplicant1"/>
+                 <allow send_destination="fi.w1.wpa_supplicant1"/>
+                 <allow send_interface="fi.w1.wpa_supplicant1"/>
+                 <allow receive_sender="fi.w1.wpa_supplicant1" receive_type="signal"/>
+diff --git a/wpa_supplicant/wpa_cli.c b/wpa_supplicant/wpa_cli.c
+index 03180a316..f5e22dee1 100644
+--- a/wpa_supplicant/wpa_cli.c
++++ b/wpa_supplicant/wpa_cli.c
+@@ -44,10 +44,10 @@ static int wpa_cli_attached = 0;
+ static int wpa_cli_connected = -1;
+ static int wpa_cli_last_id = 0;
+ #ifndef CONFIG_CTRL_IFACE_DIR
+-#define CONFIG_CTRL_IFACE_DIR "/var/run/wpa_supplicant"
++#define CONFIG_CTRL_IFACE_DIR "/run/wpa_supplicant/control"
+ #endif /* CONFIG_CTRL_IFACE_DIR */
+ static const char *ctrl_iface_dir = CONFIG_CTRL_IFACE_DIR;
+-static const char *client_socket_dir = NULL;
++static const char *client_socket_dir = "/run/wpa_supplicant/client";
+ static char *ctrl_ifname = NULL;
+ static const char *global = NULL;
+ static const char *pid_file = NULL;
+diff --git a/wpa_supplicant/wpa_gui-qt4/wpagui.cpp b/wpa_supplicant/wpa_gui-qt4/wpagui.cpp
+index 0c125d90f..924b43313 100644
+--- a/wpa_supplicant/wpa_gui-qt4/wpagui.cpp
++++ b/wpa_supplicant/wpa_gui-qt4/wpagui.cpp
+@@ -137,7 +137,8 @@ WpaGui::WpaGui(QApplication *_app, QWidget *parent, const char *,
+ 	ctrl_conn = NULL;
+ 	monitor_conn = NULL;
+ 	msgNotifier = NULL;
+-	ctrl_iface_dir = strdup("/var/run/wpa_supplicant");
++	ctrl_iface_dir = strdup("/run/wpa_supplicant/control");
++  client_socket_dir = strdup("/run/wpa_supplicant/client");
+ 	signalMeterInterval = 0;
+ 
+ 	parse_argv();
+@@ -321,7 +322,7 @@ int WpaGui::openCtrlConnection(const char *ifname)
+ 		free(ctrl_iface);
+ 		ctrl_iface = NULL;
+ 
+-		ctrl = wpa_ctrl_open(NULL);
++		ctrl = wpa_ctrl_open2(NULL, client_socket_dir);
+ 		if (ctrl) {
+ 			len = sizeof(buf) - 1;
+ 			ret = wpa_ctrl_request(ctrl, "INTERFACES", 10, buf,
+@@ -385,12 +386,12 @@ int WpaGui::openCtrlConnection(const char *ifname)
+ 	}
+ 
+ 	debug("Trying to connect to '%s'", cfile);
+-	ctrl_conn = wpa_ctrl_open(cfile);
++	ctrl_conn = wpa_ctrl_open2(cfile, client_socket_dir);
+ 	if (ctrl_conn == NULL) {
+ 		free(cfile);
+ 		return -1;
+ 	}
+-	monitor_conn = wpa_ctrl_open(cfile);
++	monitor_conn = wpa_ctrl_open2(cfile, client_socket_dir);
+ 	free(cfile);
+ 	if (monitor_conn == NULL) {
+ 		wpa_ctrl_close(ctrl_conn);
+diff --git a/wpa_supplicant/wpa_gui-qt4/wpagui.h b/wpa_supplicant/wpa_gui-qt4/wpagui.h
+index 898722bd9..228a39cef 100644
+--- a/wpa_supplicant/wpa_gui-qt4/wpagui.h
++++ b/wpa_supplicant/wpa_gui-qt4/wpagui.h
+@@ -131,6 +131,7 @@ private:
+ 	int pingsToStatusUpdate;
+ 	WpaMsgList msgs;
+ 	char *ctrl_iface_dir;
++	char *client_socket_dir;
+ 	struct wpa_ctrl *monitor_conn;
+ 	UserDataRequest *udr;
+ 	QAction *disconnectAction;
diff --git a/pkgs/by-name/wp/wpa_supplicant/unsurprising-ext-password.patch b/pkgs/by-name/wp/wpa_supplicant/unsurprising-ext-password.patch
new file mode 100644
index 000000000000..d971acaeb7b9
--- /dev/null
+++ b/pkgs/by-name/wp/wpa_supplicant/unsurprising-ext-password.patch
@@ -0,0 +1,66 @@
+From e5ac0dd1af48e085bb824082ef3b64afba673ded Mon Sep 17 00:00:00 2001
+From: rnhmjoj <rnhmjoj@inventati.org>
+Date: Wed, 18 Sep 2024 13:43:44 +0200
+Subject: [PATCH] ext_password_file: do not use wpa_config_get_line
+To: hostap@lists.infradead.org
+
+The file-based backed of the ext_password framework uses
+`wpa_config_get_line` to read the passwords line-by-line from a file.
+This function is meant to parse a single line from the
+wpa_supplicant.conf file, so it handles whitespace, quotes and other
+characters specially.
+
+Its behavior, however, it's not compatible with the rest of the
+ext_password framework implementation. For example, if a passphrase
+contains a `#` character it must be quoted to prevent parsing the
+remaining characters as an inline comment, but the code handling the
+external password in `wpa_supplicant_get_psk` does not handle quotes.
+The result is that either it will hash the enclosing quotes, producing a
+wrong PSK, or if the passphrase is long enough, fail the length check.
+As a consequence, some passphrases are impossible to input correctly.
+
+To solve this and other issues, this patch changes the behaviour of the
+`ext_password_file_get` function (which was not documented in details,
+at least w.r.t. special characters) to simply treat all characters
+literally: including trailing whitespaces (except CR and LF), `#` for
+inline comments, etc. Empty lines and full-line comments are still
+supported.
+
+Signed-off-by: Michele Guerini Rocco <rnhmjoj@inventati.org>
+---
+ src/utils/ext_password_file.c | 12 ++++++++++--
+ 1 file changed, 10 insertions(+), 2 deletions(-)
+
+diff --git a/src/utils/ext_password_file.c b/src/utils/ext_password_file.c
+index 4bb0095f3..f631ff15c 100644
+--- a/src/utils/ext_password_file.c
++++ b/src/utils/ext_password_file.c
+@@ -9,7 +9,6 @@
+ #include "includes.h"
+ 
+ #include "utils/common.h"
+-#include "utils/config.h"
+ #include "ext_password_i.h"
+ 
+ 
+@@ -97,7 +96,16 @@ static struct wpabuf * ext_password_file_get(void *ctx, const char *name)
+ 
+ 	wpa_printf(MSG_DEBUG, "EXT PW FILE: get(%s)", name);
+ 
+-	while (wpa_config_get_line(buf, sizeof(buf), f, &line, &pos)) {
++	while ((pos = fgets(buf, sizeof(buf), f))) {
++		line++;
++
++		/* Strip newline characters */
++		pos[strcspn(pos, "\r\n")] = 0;
++
++		/* Skip comments and empty lines */
++		if (*pos == '#' || *pos == '\0')
++		  continue;
++
+ 		char *sep = os_strchr(pos, '=');
+ 
+ 		if (!sep) {
+-- 
+2.44.1
+
diff --git a/pkgs/os-specific/linux/wpa_supplicant/default.nix b/pkgs/os-specific/linux/wpa_supplicant/default.nix
deleted file mode 100644
index 64c3e9c0bf75..000000000000
--- a/pkgs/os-specific/linux/wpa_supplicant/default.nix
+++ /dev/null
@@ -1,183 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  openssl,
-  pkg-config,
-  libnl,
-  nixosTests,
-  wpa_supplicant_gui,
-  dbusSupport ? !stdenv.hostPlatform.isStatic,
-  dbus,
-  withReadline ? true,
-  readline,
-  withPcsclite ? !stdenv.hostPlatform.isStatic,
-  pcsclite,
-  unprivileged ? true,
-}:
-
-stdenv.mkDerivation rec {
-  version = "2.11";
-
-  pname = "wpa_supplicant";
-
-  src = fetchurl {
-    url = "https://w1.fi/releases/${pname}-${version}.tar.gz";
-    sha256 = "sha256-kS6gb3TjCo42+7aAZNbN/yGNjVkdsPxddd7myBrH/Ao=";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "revert-change-breaking-auth-broadcom.patch";
-      url = "https://w1.fi/cgit/hostap/patch/?id=41638606054a09867fe3f9a2b5523aa4678cbfa5";
-      hash = "sha256-X6mBbj7BkW66aYeSCiI3JKBJv10etLQxaTRfRgwsFmM=";
-      revert = true;
-    })
-    (fetchpatch {
-      name = "suppress-ctrl-event-signal-change.patch";
-      url = "https://w1.fi/cgit/hostap/patch/?id=c330b5820eefa8e703dbce7278c2a62d9c69166a";
-      hash = "sha256-5ti5OzgnZUFznjU8YH8Cfktrj4YBzsbbrEbNvec+ppQ=";
-    })
-    (fetchpatch {
-      name = "ensure-full-key-match";
-      url = "https://git.w1.fi/cgit/hostap/patch/?id=1ce37105da371c8b9cf3f349f78f5aac77d40836";
-      hash = "sha256-leCk0oexNBZyVK5Q5gR4ZcgWxa0/xt/aU+DssTa0UwE=";
-    })
-    ./unsurprising-ext-password.patch
-    ./multiple-configs.patch
-  ]
-  ++ lib.optional unprivileged ./unprivileged-daemon.patch;
-
-  # TODO: Patch epoll so that the dbus actually responds
-  # TODO: Figure out how to get privsep working, currently getting SIGBUS
-  extraConfig = ''
-    #CONFIG_ELOOP_EPOLL=y
-    #CONFIG_PRIVSEP=y
-    #CONFIG_TLSV12=y see #8332
-    CONFIG_AP=y
-    CONFIG_BGSCAN_LEARN=y
-    CONFIG_BGSCAN_SIMPLE=y
-    CONFIG_DEBUG_SYSLOG=y
-    CONFIG_EAP_EKE=y
-    CONFIG_EAP_FAST=y
-    CONFIG_EAP_GPSK=y
-    CONFIG_EAP_GPSK_SHA256=y
-    CONFIG_EAP_IKEV2=y
-    CONFIG_EAP_PAX=y
-    CONFIG_EAP_PWD=y
-    CONFIG_EAP_SAKE=y
-    CONFIG_ELOOP=eloop
-    CONFIG_EXT_PASSWORD_FILE=y
-    CONFIG_HS20=y
-    CONFIG_HT_OVERRIDES=y
-    CONFIG_IEEE80211AC=y
-    CONFIG_IEEE80211AX=y
-    CONFIG_IEEE80211BE=y
-    CONFIG_IEEE80211N=y
-    CONFIG_IEEE80211R=y
-    CONFIG_IEEE80211W=y
-    CONFIG_INTERNETWORKING=y
-    CONFIG_L2_PACKET=linux
-    CONFIG_LIBNL32=y
-    CONFIG_MESH=y
-    CONFIG_OWE=y
-    CONFIG_P2P=y
-    CONFIG_SAE_PK=y
-    CONFIG_TDLS=y
-    CONFIG_TLS=openssl
-    CONFIG_TLSV11=y
-    CONFIG_VHT_OVERRIDES=y
-    CONFIG_WNM=y
-    CONFIG_WPS=y
-    CONFIG_WPS_ER=y
-    CONFIG_WPS_NFS=y
-    CONFIG_SUITEB=y
-    CONFIG_SUITEB192=y
-  ''
-  + lib.optionalString withPcsclite ''
-    CONFIG_EAP_SIM=y
-    CONFIG_EAP_AKA=y
-    CONFIG_EAP_AKA_PRIME=y
-    CONFIG_PCSC=y
-  ''
-  + lib.optionalString dbusSupport ''
-    CONFIG_CTRL_IFACE_DBUS=y
-    CONFIG_CTRL_IFACE_DBUS_NEW=y
-    CONFIG_CTRL_IFACE_DBUS_INTRO=y
-  ''
-  # Upstream uses conditionals based on ifdef, so opposite of =y is
-  # not =n, as one may expect, but undefine.
-  #
-  # This config is sourced into makefile.
-  + lib.optionalString (!dbusSupport) ''
-    undefine CONFIG_CTRL_IFACE_DBUS
-    undefine CONFIG_CTRL_IFACE_DBUS_NEW
-    undefine CONFIG_CTRL_IFACE_DBUS_INTRO
-  ''
-  + (
-    if withReadline then
-      ''
-        CONFIG_READLINE=y
-      ''
-    else
-      ''
-        CONFIG_WPA_CLI_EDIT=y
-      ''
-  );
-
-  preBuild = ''
-    for manpage in wpa_supplicant/doc/docbook/wpa_supplicant.conf* ; do
-      substituteInPlace "$manpage" --replace /usr/share/doc $out/share/doc
-    done
-    cd wpa_supplicant
-    cp -v defconfig .config
-    echo "$extraConfig" >> .config
-    cat -n .config
-    substituteInPlace Makefile --replace /usr/local $out
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE \
-      -I$(echo "${lib.getDev libnl}"/include/libnl*/) \
-      ${lib.optionalString withPcsclite "-I${lib.getDev pcsclite}/include/PCSC/"}"
-  '';
-
-  buildInputs = [
-    openssl
-    libnl
-  ]
-  ++ lib.optional dbusSupport dbus
-  ++ lib.optional withReadline readline
-  ++ lib.optional withPcsclite pcsclite;
-
-  nativeBuildInputs = [ pkg-config ];
-
-  postInstall = ''
-    mkdir -p $out/share/man/man5 $out/share/man/man8
-    cp -v "doc/docbook/"*.5 $out/share/man/man5/
-    cp -v "doc/docbook/"*.8 $out/share/man/man8/
-  ''
-  + lib.optionalString dbusSupport ''
-    mkdir -p $out/share/dbus-1/system.d $out/share/dbus-1/system-services $out/etc/systemd/system
-    cp -v "dbus/"*service $out/share/dbus-1/system-services
-    cp -v dbus/dbus-wpa_supplicant.conf $out/share/dbus-1/system.d
-    cp -v "systemd/"*.service $out/etc/systemd/system
-  ''
-  + ''
-    rm $out/share/man/man8/wpa_priv.8
-    install -Dm444 wpa_supplicant.conf $out/share/doc/wpa_supplicant/wpa_supplicant.conf.example
-  '';
-
-  passthru.tests = {
-    inherit (nixosTests) wpa_supplicant;
-    inherit wpa_supplicant_gui; # inherits the src+version updates
-  };
-
-  meta = {
-    homepage = "https://w1.fi/wpa_supplicant/";
-    description = "Tool for connecting to WPA and WPA2-protected wireless networks";
-    license = lib.licenses.bsd3;
-    maintainers = [
-    ];
-    platforms = lib.platforms.linux;
-    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "w1.fi" version;
-  };
-}
diff --git a/pkgs/os-specific/linux/wpa_supplicant/multiple-configs.patch b/pkgs/os-specific/linux/wpa_supplicant/multiple-configs.patch
deleted file mode 100644
index f7d88c9cbe93..000000000000
--- a/pkgs/os-specific/linux/wpa_supplicant/multiple-configs.patch
+++ /dev/null
@@ -1,163 +0,0 @@
-commit ca4bcfbd9d2233c90080b9ad400bf576db221781
-Author: rnhmjoj <rnhmjoj@inventati.org>
-Date:   Sat Sep 13 13:54:00 2025 +0200
-
-    wpa_supplicant: allow multiple config files with -I
-    
-    This change allows to load multiple addition configuration files in
-    wpa_supplicant by repeating the -I option.
-    
-    Signed-off-by: Michele Guerini Rocco <rnhmjoj@inventati.org>
-
-diff --git a/wpa_supplicant/doc/docbook/wpa_supplicant.sgml b/wpa_supplicant/doc/docbook/wpa_supplicant.sgml
-index df538e332..71195d0d3 100644
---- a/wpa_supplicant/doc/docbook/wpa_supplicant.sgml
-+++ b/wpa_supplicant/doc/docbook/wpa_supplicant.sgml
-@@ -358,7 +358,8 @@
-       <varlistentry>
- 	<term>-I filename</term>
- 	<listitem>
--          <para>Path to additional configuration file.</para>
-+          <para>Path to additional configuration file
-+          (can be repeat to add multiple files).</para>
- 	</listitem>
-       </varlistentry>
- 
-diff --git a/wpa_supplicant/main.c b/wpa_supplicant/main.c
-index 9229eb51f..ff877f3b9 100644
---- a/wpa_supplicant/main.c
-+++ b/wpa_supplicant/main.c
-@@ -76,7 +76,7 @@ static void usage(void)
- 	       "  -G = global ctrl_interface group\n"
- 	       "  -h = show this help text\n"
- 	       "  -i = interface name\n"
--	       "  -I = additional configuration file\n"
-+	       "  -I = additional configuration file (can be repeated)\n"
- 	       "  -K = include keys (passwords, etc.) in debug output\n"
- 	       "  -L = show license (BSD)\n"
- #ifdef CONFIG_P2P
-@@ -183,7 +183,8 @@ int main(int argc, char *argv[])
- {
- 	int c, i;
- 	struct wpa_interface *ifaces, *iface;
--	int iface_count, exitcode = -1;
-+	int iface_count, conf_count = 0, exitcode = -1;
-+	size_t path_size;
- 	struct wpa_params params;
- 	struct wpa_global *global;
- 
-@@ -253,7 +254,15 @@ int main(int argc, char *argv[])
- 			iface->ifname = optarg;
- 			break;
- 		case 'I':
--			iface->confanother = optarg;
-+			if (conf_count >= 15) {
-+				wpa_printf(MSG_ERROR,
-+				           "too many additional configuration files");
-+				goto out;
-+			}
-+			path_size = 1 + os_strlen(optarg);
-+			iface->confanother[conf_count] = os_malloc(path_size);
-+			os_memcpy(iface->confanother[conf_count], optarg, path_size);
-+			conf_count++;
- 			break;
- 		case 'K':
- 			params.wpa_debug_show_keys++;
-diff --git a/wpa_supplicant/wpa_supplicant.c b/wpa_supplicant/wpa_supplicant.c
-index d45002fd9..af5836ef5 100644
---- a/wpa_supplicant/wpa_supplicant.c
-+++ b/wpa_supplicant/wpa_supplicant.c
-@@ -675,8 +675,10 @@ static void wpa_supplicant_cleanup(struct wpa_supplicant *wpa_s)
- 	os_free(wpa_s->confname);
- 	wpa_s->confname = NULL;
- 
--	os_free(wpa_s->confanother);
--	wpa_s->confanother = NULL;
-+	for (i = 0; wpa_s->confanother[i] != NULL; i++) {
-+		os_free(wpa_s->confanother[i]);
-+		wpa_s->confanother[i] = NULL;
-+	}
- 
- 	os_free(wpa_s->last_con_fail_realm);
- 	wpa_s->last_con_fail_realm = NULL;
-@@ -1404,6 +1406,7 @@ int wpa_supplicant_reload_configuration(struct wpa_supplicant *wpa_s)
- 	struct wpa_config *conf;
- 	int reconf_ctrl;
- 	int old_ap_scan;
-+	int i;
- 
- 	if (wpa_s->confname == NULL)
- 		return -1;
-@@ -1413,12 +1416,14 @@ int wpa_supplicant_reload_configuration(struct wpa_supplicant *wpa_s)
- 			"file '%s' - exiting", wpa_s->confname);
- 		return -1;
- 	}
--	if (wpa_s->confanother &&
--	    !wpa_config_read(wpa_s->confanother, conf, true)) {
--		wpa_msg(wpa_s, MSG_ERROR,
--			"Failed to parse the configuration file '%s' - exiting",
--			wpa_s->confanother);
--		return -1;
-+
-+	for (i = 0; wpa_s->confanother[i] != NULL; i++) {
-+		if (!wpa_config_read(wpa_s->confanother[i], conf, true)) {
-+			wpa_msg(wpa_s, MSG_ERROR,
-+				"Failed to parse the configuration file '%s' - exiting",
-+				wpa_s->confanother[i]);
-+			return -1;
-+		}
- 	}
- 
- 	conf->changed_parameters = (unsigned int) -1;
-@@ -7658,13 +7663,16 @@ static int wpa_supplicant_init_iface(struct wpa_supplicant *wpa_s,
- 				   "configuration '%s'.", wpa_s->confname);
- 			return -1;
- 		}
--		wpa_s->confanother = os_rel2abs_path(iface->confanother);
--		if (wpa_s->confanother &&
--		    !wpa_config_read(wpa_s->confanother, wpa_s->conf, true)) {
--			wpa_printf(MSG_ERROR,
--				   "Failed to read or parse configuration '%s'.",
--				   wpa_s->confanother);
--			return -1;
-+
-+		for (int i = 0; iface->confanother[i] != NULL; i++) {
-+			wpa_s->confanother[i] = os_rel2abs_path(iface->confanother[i]);
-+			if (wpa_s->confanother[i] &&
-+					!wpa_config_read(wpa_s->confanother[i], wpa_s->conf, true)) {
-+				wpa_printf(MSG_ERROR,
-+						 "Failed to read or parse configuration '%s'.",
-+						 wpa_s->confanother[i]);
-+				return -1;
-+			}
- 		}
- 
- 		/*
-diff --git a/wpa_supplicant/wpa_supplicant_i.h b/wpa_supplicant/wpa_supplicant_i.h
-index 2f77413d5..84c009e78 100644
---- a/wpa_supplicant/wpa_supplicant_i.h
-+++ b/wpa_supplicant/wpa_supplicant_i.h
-@@ -66,12 +66,12 @@ struct wpa_interface {
- 	const char *confname;
- 
- 	/**
--	 * confanother - Additional configuration name (file or profile) name
-+	 * confanother - Additional configuration names (file or profile) name
- 	 *
- 	 * This can also be %NULL when the additional configuration file is not
- 	 * used.
- 	 */
--	const char *confanother;
-+	char *confanother[16];
- 
- 	/**
- 	 * ctrl_interface - Control interface parameter
-@@ -713,7 +713,7 @@ struct wpa_supplicant {
- 	char bridge_ifname[16];
- 
- 	char *confname;
--	char *confanother;
-+	char *confanother[16];
- 
- 	struct wpa_config *conf;
- 	int countermeasures;
diff --git a/pkgs/os-specific/linux/wpa_supplicant/unprivileged-daemon.patch b/pkgs/os-specific/linux/wpa_supplicant/unprivileged-daemon.patch
deleted file mode 100644
index 8df587722b79..000000000000
--- a/pkgs/os-specific/linux/wpa_supplicant/unprivileged-daemon.patch
+++ /dev/null
@@ -1,133 +0,0 @@
-commit 47cc80d3056f8a783ce1caabeb0a8b5379cba3d1
-Author: rnhmjoj <rnhmjoj@inventati.org>
-Date:   Mon Feb 2 08:24:24 2026 +0100
-
-    Fixes for running wpa_supplicant unprivileged
-    
-    1. Ensure appropriate group ownership and permissions on the client sockets.
-       Motivation: clients communicate with the daemon by creating "client"
-       sockets; by default this is owned by the user running the client,
-       so it may be inaccessible by the daemon.
-    
-    2. Move the "control" sockets under a subdirectory of /run/wpa_supplicant.
-       Motivation: wpa_supplicant will try to adjust the ownership of the
-       sockets directory, even if they are fine, and fail.
-    
-    3. Move the "client" under a subdirectory of /run/wpa_supplicant instead
-       of tmp. Motivation: this allows to unshare /tmp.
-    
-    4. Extend the dbus policy to allow the wpa_supplicant user/group.
-
-diff --git a/src/common/wpa_ctrl.c b/src/common/wpa_ctrl.c
-index 7e197f094..6bfb09111 100644
---- a/src/common/wpa_ctrl.c
-+++ b/src/common/wpa_ctrl.c
-@@ -15,6 +15,8 @@
- #include <fcntl.h>
- #include <sys/un.h>
- #include <unistd.h>
-+#include <sys/types.h>
-+#include <grp.h>
- #include <fcntl.h>
- #endif /* CONFIG_CTRL_IFACE_UNIX */
- #ifdef CONFIG_CTRL_IFACE_UDP_REMOTE
-@@ -165,6 +167,14 @@ try_again:
- 		return NULL;
- 	}
- 
-+	/* Set the client socket owner group to "wpa_supplicant"
-+	 * and ensure group and user permissions are the same */
-+	struct group *grp = getgrnam("wpa_supplicant");
-+	if (grp != NULL) {
-+		lchown(ctrl->local.sun_path, -1, grp->gr_gid);
-+		chmod(ctrl->local.sun_path, S_IRUSR | S_IWUSR | S_IRGRP | S_IWGRP);
-+	}
-+
- #ifdef ANDROID
- 	/* Set group even if we do not have privileges to change owner */
- 	lchown(ctrl->local.sun_path, -1, AID_WIFI);
-diff --git a/wpa_supplicant/dbus/dbus-wpa_supplicant.conf b/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
-index e81b495f4..c371dd11f 100644
---- a/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
-+++ b/wpa_supplicant/dbus/dbus-wpa_supplicant.conf
-@@ -4,7 +4,12 @@
- <busconfig>
-         <policy user="root">
-                 <allow own="fi.w1.wpa_supplicant1"/>
--
-+                <allow send_destination="fi.w1.wpa_supplicant1"/>
-+                <allow send_interface="fi.w1.wpa_supplicant1"/>
-+                <allow receive_sender="fi.w1.wpa_supplicant1" receive_type="signal"/>
-+        </policy>
-+        <policy group="wpa_supplicant">
-+                <allow own="fi.w1.wpa_supplicant1"/>
-                 <allow send_destination="fi.w1.wpa_supplicant1"/>
-                 <allow send_interface="fi.w1.wpa_supplicant1"/>
-                 <allow receive_sender="fi.w1.wpa_supplicant1" receive_type="signal"/>
-diff --git a/wpa_supplicant/wpa_cli.c b/wpa_supplicant/wpa_cli.c
-index 03180a316..f5e22dee1 100644
---- a/wpa_supplicant/wpa_cli.c
-+++ b/wpa_supplicant/wpa_cli.c
-@@ -44,10 +44,10 @@ static int wpa_cli_attached = 0;
- static int wpa_cli_connected = -1;
- static int wpa_cli_last_id = 0;
- #ifndef CONFIG_CTRL_IFACE_DIR
--#define CONFIG_CTRL_IFACE_DIR "/var/run/wpa_supplicant"
-+#define CONFIG_CTRL_IFACE_DIR "/run/wpa_supplicant/control"
- #endif /* CONFIG_CTRL_IFACE_DIR */
- static const char *ctrl_iface_dir = CONFIG_CTRL_IFACE_DIR;
--static const char *client_socket_dir = NULL;
-+static const char *client_socket_dir = "/run/wpa_supplicant/client";
- static char *ctrl_ifname = NULL;
- static const char *global = NULL;
- static const char *pid_file = NULL;
-diff --git a/wpa_supplicant/wpa_gui-qt4/wpagui.cpp b/wpa_supplicant/wpa_gui-qt4/wpagui.cpp
-index 0c125d90f..924b43313 100644
---- a/wpa_supplicant/wpa_gui-qt4/wpagui.cpp
-+++ b/wpa_supplicant/wpa_gui-qt4/wpagui.cpp
-@@ -137,7 +137,8 @@ WpaGui::WpaGui(QApplication *_app, QWidget *parent, const char *,
- 	ctrl_conn = NULL;
- 	monitor_conn = NULL;
- 	msgNotifier = NULL;
--	ctrl_iface_dir = strdup("/var/run/wpa_supplicant");
-+	ctrl_iface_dir = strdup("/run/wpa_supplicant/control");
-+  client_socket_dir = strdup("/run/wpa_supplicant/client");
- 	signalMeterInterval = 0;
- 
- 	parse_argv();
-@@ -321,7 +322,7 @@ int WpaGui::openCtrlConnection(const char *ifname)
- 		free(ctrl_iface);
- 		ctrl_iface = NULL;
- 
--		ctrl = wpa_ctrl_open(NULL);
-+		ctrl = wpa_ctrl_open2(NULL, client_socket_dir);
- 		if (ctrl) {
- 			len = sizeof(buf) - 1;
- 			ret = wpa_ctrl_request(ctrl, "INTERFACES", 10, buf,
-@@ -385,12 +386,12 @@ int WpaGui::openCtrlConnection(const char *ifname)
- 	}
- 
- 	debug("Trying to connect to '%s'", cfile);
--	ctrl_conn = wpa_ctrl_open(cfile);
-+	ctrl_conn = wpa_ctrl_open2(cfile, client_socket_dir);
- 	if (ctrl_conn == NULL) {
- 		free(cfile);
- 		return -1;
- 	}
--	monitor_conn = wpa_ctrl_open(cfile);
-+	monitor_conn = wpa_ctrl_open2(cfile, client_socket_dir);
- 	free(cfile);
- 	if (monitor_conn == NULL) {
- 		wpa_ctrl_close(ctrl_conn);
-diff --git a/wpa_supplicant/wpa_gui-qt4/wpagui.h b/wpa_supplicant/wpa_gui-qt4/wpagui.h
-index 898722bd9..228a39cef 100644
---- a/wpa_supplicant/wpa_gui-qt4/wpagui.h
-+++ b/wpa_supplicant/wpa_gui-qt4/wpagui.h
-@@ -131,6 +131,7 @@ private:
- 	int pingsToStatusUpdate;
- 	WpaMsgList msgs;
- 	char *ctrl_iface_dir;
-+	char *client_socket_dir;
- 	struct wpa_ctrl *monitor_conn;
- 	UserDataRequest *udr;
- 	QAction *disconnectAction;
diff --git a/pkgs/os-specific/linux/wpa_supplicant/unsurprising-ext-password.patch b/pkgs/os-specific/linux/wpa_supplicant/unsurprising-ext-password.patch
deleted file mode 100644
index d971acaeb7b9..000000000000
--- a/pkgs/os-specific/linux/wpa_supplicant/unsurprising-ext-password.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-From e5ac0dd1af48e085bb824082ef3b64afba673ded Mon Sep 17 00:00:00 2001
-From: rnhmjoj <rnhmjoj@inventati.org>
-Date: Wed, 18 Sep 2024 13:43:44 +0200
-Subject: [PATCH] ext_password_file: do not use wpa_config_get_line
-To: hostap@lists.infradead.org
-
-The file-based backed of the ext_password framework uses
-`wpa_config_get_line` to read the passwords line-by-line from a file.
-This function is meant to parse a single line from the
-wpa_supplicant.conf file, so it handles whitespace, quotes and other
-characters specially.
-
-Its behavior, however, it's not compatible with the rest of the
-ext_password framework implementation. For example, if a passphrase
-contains a `#` character it must be quoted to prevent parsing the
-remaining characters as an inline comment, but the code handling the
-external password in `wpa_supplicant_get_psk` does not handle quotes.
-The result is that either it will hash the enclosing quotes, producing a
-wrong PSK, or if the passphrase is long enough, fail the length check.
-As a consequence, some passphrases are impossible to input correctly.
-
-To solve this and other issues, this patch changes the behaviour of the
-`ext_password_file_get` function (which was not documented in details,
-at least w.r.t. special characters) to simply treat all characters
-literally: including trailing whitespaces (except CR and LF), `#` for
-inline comments, etc. Empty lines and full-line comments are still
-supported.
-
-Signed-off-by: Michele Guerini Rocco <rnhmjoj@inventati.org>
----
- src/utils/ext_password_file.c | 12 ++++++++++--
- 1 file changed, 10 insertions(+), 2 deletions(-)
-
-diff --git a/src/utils/ext_password_file.c b/src/utils/ext_password_file.c
-index 4bb0095f3..f631ff15c 100644
---- a/src/utils/ext_password_file.c
-+++ b/src/utils/ext_password_file.c
-@@ -9,7 +9,6 @@
- #include "includes.h"
- 
- #include "utils/common.h"
--#include "utils/config.h"
- #include "ext_password_i.h"
- 
- 
-@@ -97,7 +96,16 @@ static struct wpabuf * ext_password_file_get(void *ctx, const char *name)
- 
- 	wpa_printf(MSG_DEBUG, "EXT PW FILE: get(%s)", name);
- 
--	while (wpa_config_get_line(buf, sizeof(buf), f, &line, &pos)) {
-+	while ((pos = fgets(buf, sizeof(buf), f))) {
-+		line++;
-+
-+		/* Strip newline characters */
-+		pos[strcspn(pos, "\r\n")] = 0;
-+
-+		/* Skip comments and empty lines */
-+		if (*pos == '#' || *pos == '\0')
-+		  continue;
-+
- 		char *sep = os_strchr(pos, '=');
- 
- 		if (!sep) {
--- 
-2.44.1
-
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e835f5cee1ed..e15e06a2aa16 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8659,8 +8659,6 @@ with pkgs;
 
   cygwin = recurseIntoAttrs (callPackages ../os-specific/cygwin { });
 
-  wpa_supplicant = callPackage ../os-specific/linux/wpa_supplicant { };
-
   inherit
     ({
       zfs_2_3 = callPackage ../os-specific/linux/zfs/2_3.nix {
