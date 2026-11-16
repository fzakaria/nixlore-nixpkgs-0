From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] networkmanager-sstp: vendor CVE-2026-91838 patch
Date: Mon, 16 Nov 2026 22:44:06 +0000
Message-ID: <589214.patch.2a02639bda11@nixpkgs.nixlore.dev>
In-Reply-To: <589214@nixpkgs.nixlore.dev>
References: <589214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589214/commits/2a02639bda11c7259458e79091802889d7bedb51
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../fix-cve-2026-91838-quote-pty.patch        | 100 ++++++++++++++++++
 .../ne/networkmanager-sstp/package.nix        |   6 +-
 2 files changed, 101 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/ne/networkmanager-sstp/fix-cve-2026-91838-quote-pty.patch

diff --git a/pkgs/by-name/ne/networkmanager-sstp/fix-cve-2026-91838-quote-pty.patch b/pkgs/by-name/ne/networkmanager-sstp/fix-cve-2026-91838-quote-pty.patch
new file mode 100644
index 000000000000..2f3f467dc5b8
--- /dev/null
+++ b/pkgs/by-name/ne/networkmanager-sstp/fix-cve-2026-91838-quote-pty.patch
@@ -0,0 +1,100 @@
+From 4b61bab805b779b68918846fa7b76c6e68737f95 Mon Sep 17 00:00:00 2001
+From: Vitaly Lipatov <lav@etersoft.ru>
+Date: Tue, 20 Oct 2026 10:13:08 +0300
+Subject: [PATCH] service: shell-quote the values passed in the pppd pty option
+
+pppd runs the value of its pty option with "/bin/sh -c", and the plugin
+starts pppd as root. construct_pppd_args() put the CA certificate path,
+the proxy settings, the connection UUID and the gateway into that string
+unquoted, so shell syntax in a (user-owned) VPN profile, for example
+ca-cert set to "$(cmd)", was executed with root privileges.
+
+Quote each value coming from the connection with g_shell_quote(), so
+sstpc receives it as one literal argument.
+
+Verified by activating a profile with $(touch /tmp/marker) in ca-cert
+and in proxy-server: before the change the marker is created, after it
+the text is passed to sstpc verbatim and nothing is executed.
+
+Closes #67
+---
+ src/nm-sstp-service.c | 32 ++++++++++++++++++++++----------
+ 1 file changed, 22 insertions(+), 10 deletions(-)
+
+diff --git a/src/nm-sstp-service.c b/src/nm-sstp-service.c
+index 8b0beca..8cebd73 100644
+--- a/src/nm-sstp-service.c
++++ b/src/nm-sstp-service.c
+@@ -474,6 +474,7 @@ construct_pppd_args (NMSstpPlugin *plugin,
+     gs_free char *proxy = NULL;
+     gs_free char *uuid = NULL;
+     gs_free char *pty = NULL;
++    gs_free char *gw_quoted = NULL;
+     gboolean ign_cert = FALSE;
+     gboolean tls_ext = FALSE;
+     gboolean is_pkcs12 = FALSE;
+@@ -508,13 +509,17 @@ construct_pppd_args (NMSstpPlugin *plugin,
+     if (value && strlen (value)) {
+ 
+         ca_path = nm_utils_str_utf8safe_unescape_cp (value);
+-        ca_cert = g_strdup_printf ("--ca-cert %s", ca_path);
++        gs_free char *quoted = g_shell_quote (ca_path);
++
++        ca_cert = g_strdup_printf ("--ca-cert %s", quoted);
+     }
+ 
+     /*  Set the UUID of the connection */
+     value = nm_setting_vpn_get_data_item (s_vpn, NM_SSTP_KEY_UUID);
+     if (value && strlen(value)) {
+-        uuid = g_strdup_printf ("--uuid %s", value);
++        gs_free char *quoted = g_shell_quote (value);
++
++        uuid = g_strdup_printf ("--uuid %s", quoted);
+     }
+ 
+     /* Ignore any certificate warnings */
+@@ -534,6 +539,8 @@ construct_pppd_args (NMSstpPlugin *plugin,
+     proxy_port = nm_setting_vpn_get_data_item (s_vpn, NM_SSTP_KEY_PROXY_PORT);
+     if (proxy_server && proxy_port && strlen(proxy_server) && strlen(proxy_port)) {
+         const char *proxy_user, *proxy_password;
++        gs_free char *proxy_url = NULL;
++        gs_free char *quoted = NULL;
+         long int tmp_int;
+ 
+         if (!str_to_int (proxy_port, &tmp_int)) {
+@@ -543,19 +550,24 @@ construct_pppd_args (NMSstpPlugin *plugin,
+         proxy_user = nm_setting_vpn_get_data_item (s_vpn, NM_SSTP_KEY_PROXY_USER);
+         proxy_password = nm_setting_vpn_get_secret (s_vpn, NM_SSTP_KEY_PROXY_PASSWORD);
+ 
+-        proxy = g_strdup_printf("--proxy http://%s%s%s%s%s:%ld",
+-                                proxy_user     ?     : "",
+-                                proxy_password ? ":" : "",
+-                                proxy_password ?     : "",
+-                                proxy_user     ? "@" : "",
+-                                proxy_server,
+-                                tmp_int);
++        proxy_url = g_strdup_printf("http://%s%s%s%s%s:%ld",
++                                    proxy_user     ?     : "",
++                                    proxy_password ? ":" : "",
++                                    proxy_password ?     : "",
++                                    proxy_user     ? "@" : "",
++                                    proxy_server,
++                                    tmp_int);
++        quoted = g_shell_quote (proxy_url);
++        proxy = g_strdup_printf("--proxy %s", quoted);
+     }
+ 
+     /* Add the PTY option */
+     ipparam = g_strdup_printf ("nm-pptp-service-%d", getpid ());    /* Using "pptp" to avoid having /etc/ppp/ip-up.d/0000usepeerdns replace /etc/resolv.conf */
++    /* The pty option is executed by pppd with "/bin/sh -c", so every value
++     * that comes from the connection profile must be quoted. */
++    gw_quoted = g_shell_quote (gwaddr);
+     pty = g_strdup_printf ("%s %s %s %s --nolaunchpppd %s %s --ipparam %s %s %s",
+-                           sstp_binary, gwaddr,
++                           sstp_binary, gw_quoted,
+                            ign_cert == TRUE ? "--cert-warn" : "",
+                            tls_ext == TRUE ? "--tls-ext" : "",
+                            gl.debug ? "--log-level 5" : "",
+-- 
+GitLab
+
diff --git a/pkgs/by-name/ne/networkmanager-sstp/package.nix b/pkgs/by-name/ne/networkmanager-sstp/package.nix
index 9e73522e7b94..c94d18fa3f38 100644
--- a/pkgs/by-name/ne/networkmanager-sstp/package.nix
+++ b/pkgs/by-name/ne/networkmanager-sstp/package.nix
@@ -3,7 +3,6 @@
   lib,
   autoreconfHook,
   fetchurl,
-  fetchpatch,
   file,
   glib,
   gnome,
@@ -33,10 +32,7 @@ stdenv.mkDerivation rec {
   patches = [
     # CVE-2026-91838: quote the profile values that reach the pppd `pty` shell command
     # https://gitlab.gnome.org/GNOME/network-manager-sstp/-/merge_requests/60
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/GNOME/network-manager-sstp/-/commit/4b61bab805b779b68918846fa7b76c6e68737f95.patch";
-      hash = "sha256-CvSAbRXQ8EGf8BTFg2CfJvnYgUoyCFkqYiteG9o7z10=";
-    })
+    ./fix-cve-2026-91838-quote-pty.patch
   ];
 
   nativeBuildInputs = [
