From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] networkmanager: 1.56.0 -> 1.58.0
Date: Sun, 02 Aug 2026 00:44:43 +0000
Message-ID: <548280.patch.33ece8ba82d5@nixpkgs.nixlore.dev>
In-Reply-To: <548280@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280/commits/33ece8ba82d5908b446d93063fa5649a6f29daf9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/raw/1.58.0/NEWS

Fixes: CVE-2026-10805
---
 .../by-name/ne/networkmanager/fix-paths.patch | 26 ++-----------------
 pkgs/by-name/ne/networkmanager/package.nix    | 19 +++++++++++---
 2 files changed, 17 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager/fix-paths.patch b/pkgs/by-name/ne/networkmanager/fix-paths.patch
index 3cacf8152c2f..959b9ed1fb46 100644
--- a/pkgs/by-name/ne/networkmanager/fix-paths.patch
+++ b/pkgs/by-name/ne/networkmanager/fix-paths.patch
@@ -10,29 +10,8 @@ index 148acade5c..6395fbfbe5 100644
 +PROGRAM="@runtimeShell@ -c '@ethtool@/bin/ethtool -i $$1 |@gnused@/bin/sed -n s/^driver:\ //p' -- $env{INTERFACE}", ENV{ID_NET_DRIVER}="%c"
  
  LABEL="nm_drivers_end"
-diff --git a/src/core/devices/nm-device.c b/src/core/devices/nm-device.c
-index e310a9c680..ed8d838e43 100644
---- a/src/core/devices/nm-device.c
-+++ b/src/core/devices/nm-device.c
-@@ -15239,14 +15239,14 @@ nm_device_start_ip_check(NMDevice *self)
-             gw = nm_l3_config_data_get_best_default_route(l3cd, AF_INET);
-             if (gw) {
-                 nm_inet4_ntop(NMP_OBJECT_CAST_IP4_ROUTE(gw)->gateway, buf);
--                ping_binary = nm_utils_find_helper("ping", "/usr/bin/ping", NULL);
-+                ping_binary = "@iputils@/bin/ping";
-                 log_domain  = LOGD_IP4;
-             }
-         } else if (priv->ip_data_6.state == NM_DEVICE_IP_STATE_READY) {
-             gw = nm_l3_config_data_get_best_default_route(l3cd, AF_INET6);
-             if (gw) {
-                 nm_inet6_ntop(&NMP_OBJECT_CAST_IP6_ROUTE(gw)->gateway, buf);
--                ping_binary = nm_utils_find_helper("ping6", "/usr/bin/ping6", NULL);
-+                ping_binary = "@iputils@/bin/ping";
-                 log_domain  = LOGD_IP6;
-             }
-         }
 diff --git a/src/libnmc-base/nm-vpn-helpers.c b/src/libnmc-base/nm-vpn-helpers.c
-index cbe76f5f1c..6ec684f9fe 100644
+index cbe76f5f1c..0fc28b83e7 100644
 --- a/src/libnmc-base/nm-vpn-helpers.c
 +++ b/src/libnmc-base/nm-vpn-helpers.c
 @@ -284,15 +284,6 @@ nm_vpn_openconnect_authenticate_helper(NMSettingVpn *s_vpn, GPtrArray *secrets,
@@ -51,7 +30,7 @@ index cbe76f5f1c..6ec684f9fe 100644
      const char *oc_argv[(12 + 2 * G_N_ELEMENTS(oc_property_args))];
      const char *gw;
      int         port;
-@@ -311,13 +302,8 @@ nm_vpn_openconnect_authenticate_helper(NMSettingVpn *s_vpn, GPtrArray *secrets,
+@@ -311,13 +302,7 @@ nm_vpn_openconnect_authenticate_helper(NMSettingVpn *s_vpn, GPtrArray *secrets,
  
      port = extract_url_port(gw);
  
@@ -63,7 +42,6 @@ index cbe76f5f1c..6ec684f9fe 100644
 -                                         NULL,
 -                                         error);
 +    path = g_find_program_in_path("openconnect");
-+
      if (!path)
          return FALSE;
  
diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index fa7bfdfec1d8..2260ab7d72ff 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -3,10 +3,14 @@
   stdenv,
   fetchurl,
   replaceVars,
+  bpftools,
   gettext,
   pkg-config,
+  clang,
   dbus,
   gitUpdater,
+  slang,
+  libbpf,
   libuuid,
   polkit,
   gnutls,
@@ -30,7 +34,6 @@
   newt,
   ethtool,
   gnused,
-  iputils,
   kmod,
   jansson,
   elfutils,
@@ -64,11 +67,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "networkmanager";
-  version = "1.56.0";
+  version = "1.58.0";
 
   src = fetchurl {
     url = "https://gitlab.freedesktop.org/NetworkManager/NetworkManager/-/releases/${finalAttrs.version}/downloads/NetworkManager-${finalAttrs.version}.tar.xz";
-    hash = "sha256-WaMtOFzB564m5DeYxvEtB/9hmKvQQewGILOgjPwCHMw=";
+    hash = "sha256-DG8nA6LJsBfNaPv+HS6KGl1/8FE3x1HsQhy6NulFRro=";
   };
 
   outputs = [
@@ -79,6 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
     "doc"
   ];
 
+  # TODO: only disable for clang used for bpf builds
+  # this breaks clang target bpf, which does not support -fzero-call-used-regs=used-gpr
+  hardeningDisable = [ "zerocallusedregs" ];
+
   # Right now we hardcode quite a few paths at build time. Probably we should
   # patch networkmanager to allow passing these path in config file. This will
   # remove unneeded build-time dependencies.
@@ -103,6 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Features
     # Allow using iwd when configured to do so
+    (lib.mesonBool "clat" (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) # fails to find UAPI headers
     "-Diwd=true"
     "-Dpppd=${ppp}/bin/pppd"
     "-Diptables=${iptables}/bin/iptables"
@@ -132,7 +140,6 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (replaceVars ./fix-paths.patch {
       inherit
-        iputils
         ethtool
         gnused
         ;
@@ -146,6 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     (if withSystemd then systemd else udev)
+    libbpf
     libselinux
     audit
     libpsl
@@ -162,6 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
     newt
     jansson
     dbus # used to get directory paths with pkg-config during configuration
+    slang
   ]
   ++ lib.optionals withNbft [
     libnvme
@@ -173,6 +182,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [
+    bpftools
+    clang
     meson
     ninja
     gettext
