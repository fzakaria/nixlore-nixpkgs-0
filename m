From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for mail, directory and service daemons
Date: Sat, 03 Oct 2026 13:43:51 +0000
Message-ID: <569815.patch.f9c50c9e303c@nixpkgs.nixlore.dev>
In-Reply-To: <569815@nixpkgs.nixlore.dev>
References: <569815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569815/commits/f9c50c9e303c9ff37b7be31bb03dd91c2f470908
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_3/_389-ds-base/package.nix     | 6 +++---
 pkgs/by-name/bi/biboumi/package.nix          | 4 ++--
 pkgs/by-name/co/corosync-qdevice/package.nix | 4 ++--
 pkgs/by-name/co/corosync/package.nix         | 4 ++--
 pkgs/by-name/do/dovecot/generic.nix          | 4 ++--
 pkgs/by-name/fr/freeipa/package.nix          | 4 ++--
 pkgs/by-name/jo/journaldriver/package.nix    | 4 ++--
 pkgs/by-name/kn/knxd/package.nix             | 6 +++---
 pkgs/by-name/kt/ktls-utils/package.nix       | 4 ++--
 pkgs/by-name/mo/mosquitto/package.nix        | 6 +++---
 pkgs/by-name/mp/mpd-notification/package.nix | 4 ++--
 pkgs/by-name/mp/mpd/package.nix              | 4 ++--
 pkgs/by-name/mp/mpdscribble/package.nix      | 4 ++--
 pkgs/by-name/op/openscap/package.nix         | 4 ++--
 pkgs/by-name/re/reframe/package.nix          | 4 ++--
 pkgs/by-name/ss/sssd/package.nix             | 4 ++--
 pkgs/by-name/ta/tang/package.nix             | 4 ++--
 pkgs/by-name/tg/tgt/package.nix              | 4 ++--
 pkgs/by-name/un/unscd/package.nix            | 4 ++--
 pkgs/by-name/uw/uwsgi/package.nix            | 6 +++---
 20 files changed, 44 insertions(+), 44 deletions(-)

diff --git a/pkgs/by-name/_3/_389-ds-base/package.nix b/pkgs/by-name/_3/_389-ds-base/package.nix
index d88cca3418c8..e2330427cda8 100644
--- a/pkgs/by-name/_3/_389-ds-base/package.nix
+++ b/pkgs/by-name/_3/_389-ds-base/package.nix
@@ -30,8 +30,8 @@
   rustPlatform,
   rustc,
   openssl,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   zlib,
   rsync,
   withCockpit ? true,
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     zlib
   ]
-  ++ lib.optional withSystemd systemd
+  ++ lib.optional withSystemd systemdLibs
   ++ lib.optional withOpenldap openldap
   ++ lib.optional withBdb db
   ++ lib.optional withNetSnmp net-snmp;
diff --git a/pkgs/by-name/bi/biboumi/package.nix b/pkgs/by-name/bi/biboumi/package.nix
index 5f6794d43965..f58d29853033 100644
--- a/pkgs/by-name/bi/biboumi/package.nix
+++ b/pkgs/by-name/bi/biboumi/package.nix
@@ -7,7 +7,7 @@
   expat,
   libiconv,
   botan3,
-  systemd,
+  systemdLibs,
   pkg-config,
   python3Packages,
   withIDN ? true,
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     libuuid
     expat
     libiconv
-    systemd
+    systemdLibs
     botan3
   ]
   ++ lib.optional withIDN libidn
diff --git a/pkgs/by-name/co/corosync-qdevice/package.nix b/pkgs/by-name/co/corosync-qdevice/package.nix
index 9989c7693c39..f8a5c5da87b2 100644
--- a/pkgs/by-name/co/corosync-qdevice/package.nix
+++ b/pkgs/by-name/co/corosync-qdevice/package.nix
@@ -8,7 +8,7 @@
   libqb,
   nss,
   nspr,
-  systemd,
+  systemdLibs,
   versionCheckHook,
 }:
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libqb
     nss
     nspr
-    systemd
+    systemdLibs
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/co/corosync/package.nix b/pkgs/by-name/co/corosync/package.nix
index 97427d6769fe..a83bb61cd856 100644
--- a/pkgs/by-name/co/corosync/package.nix
+++ b/pkgs/by-name/co/corosync/package.nix
@@ -9,7 +9,7 @@
   nss,
   nspr,
   libqb,
-  systemd,
+  systemdLibs,
   dbus,
   rdma-core,
   libstatgrab,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     nss
     nspr
     libqb
-    systemd.dev
+    systemdLibs.dev
   ]
   ++ optional enableDbus dbus
   ++ optional enableInfiniBandRdma rdma-core
diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 54e5665a6b29..9beeb953ff2b 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -13,7 +13,7 @@
   bison,
   perl,
   pkg-config,
-  systemd,
+  systemdLibs,
   openssl,
   bzip2,
   lz4,
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     xapian
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux) [
-    systemd
+    systemdLibs
     pam
     libcap
     inotify-tools
diff --git a/pkgs/by-name/fr/freeipa/package.nix b/pkgs/by-name/fr/freeipa/package.nix
index 145942eec5c0..50a681ef8386 100644
--- a/pkgs/by-name/fr/freeipa/package.nix
+++ b/pkgs/by-name/fr/freeipa/package.nix
@@ -25,7 +25,7 @@
   libunistring,
   libverto,
   libpwquality,
-  systemd,
+  systemdLibs,
   python3Packages,
   bind,
   sssd,
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     samba
     libunistring
     libverto
-    systemd
+    systemdLibs
     bind
     libpwquality
     jansson
diff --git a/pkgs/by-name/jo/journaldriver/package.nix b/pkgs/by-name/jo/journaldriver/package.nix
index 1f6456840ced..c49f48ceeb4b 100644
--- a/pkgs/by-name/jo/journaldriver/package.nix
+++ b/pkgs/by-name/jo/journaldriver/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   pkg-config,
   openssl,
-  systemd,
+  systemdLibs,
 }:
 
 rustPlatform.buildRustPackage {
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage {
 
   buildInputs = [
     openssl
-    systemd
+    systemdLibs
   ];
   nativeBuildInputs = [ pkg-config ];
 
diff --git a/pkgs/by-name/kn/knxd/package.nix b/pkgs/by-name/kn/knxd/package.nix
index a1ea965e4622..0cf316ab686d 100644
--- a/pkgs/by-name/kn/knxd/package.nix
+++ b/pkgs/by-name/kn/knxd/package.nix
@@ -10,8 +10,8 @@
   argp-standalone,
   fmt,
   libev,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   withUsb ? stdenv.hostPlatform.isLinux,
   libusb1,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     fmt
     libev
   ]
-  ++ lib.optional withSystemd systemd
+  ++ lib.optional withSystemd systemdLibs
   ++ lib.optional withUsb libusb1
   ++ lib.optional stdenv.hostPlatform.isDarwin argp-standalone;
 
diff --git a/pkgs/by-name/kt/ktls-utils/package.nix b/pkgs/by-name/kt/ktls-utils/package.nix
index 5c8a02a09236..285b596d6245 100644
--- a/pkgs/by-name/kt/ktls-utils/package.nix
+++ b/pkgs/by-name/kt/ktls-utils/package.nix
@@ -8,8 +8,8 @@
   keyutils,
   glib,
   libnl,
-  systemd,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   nix-update-script,
   nixosTests,
 }:
diff --git a/pkgs/by-name/mo/mosquitto/package.nix b/pkgs/by-name/mo/mosquitto/package.nix
index 56621743f089..7a570c24fba0 100644
--- a/pkgs/by-name/mo/mosquitto/package.nix
+++ b/pkgs/by-name/mo/mosquitto/package.nix
@@ -12,9 +12,9 @@
   libuv,
   libwebsockets,
   openssl,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   sqlite,
-  systemd,
+  systemdLibs,
   uthash,
   nixosTests,
 }:
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     uthash
   ]
-  ++ lib.optional withSystemd systemd;
+  ++ lib.optional withSystemd systemdLibs;
 
   propagatedBuildInputs = [ cjson ];
 
diff --git a/pkgs/by-name/mp/mpd-notification/package.nix b/pkgs/by-name/mp/mpd-notification/package.nix
index 939d9bf99f21..8c7d75b14c08 100644
--- a/pkgs/by-name/mp/mpd-notification/package.nix
+++ b/pkgs/by-name/mp/mpd-notification/package.nix
@@ -9,7 +9,7 @@
   libnotify,
   libmpdclient,
   discount,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     libmpdclient
     discount
-    systemd
+    systemdLibs
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix
index c53585681d61..b9a22a51fe53 100644
--- a/pkgs/by-name/mp/mpd/package.nix
+++ b/pkgs/by-name/mp/mpd/package.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   glib,
-  systemd,
+  systemdLibs,
   fmt,
   buildPackages,
   # Inputs
@@ -140,7 +140,7 @@ let
     pcre = [ pcre2 ];
     sqlite = [ sqlite ];
     syslog = [ ];
-    systemd = [ systemd ];
+    systemd = [ systemdLibs ];
     zeroconf = [
       avahi
       dbus
diff --git a/pkgs/by-name/mp/mpdscribble/package.nix b/pkgs/by-name/mp/mpdscribble/package.nix
index 1ec0d24c72d7..8d021cc4fe6a 100644
--- a/pkgs/by-name/mp/mpdscribble/package.nix
+++ b/pkgs/by-name/mp/mpdscribble/package.nix
@@ -9,7 +9,7 @@
   curl,
   libgcrypt,
   libmpdclient,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     libgcrypt
   ]
-  ++ lib.optional stdenv.hostPlatform.isLinux systemd;
+  ++ lib.optional stdenv.hostPlatform.isLinux systemdLibs;
 
   meta = {
     description = "MPD client which submits info about tracks being played to a scrobbler";
diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
index ed93ff9fcb87..71ddd49870d0 100644
--- a/pkgs/by-name/op/openscap/package.nix
+++ b/pkgs/by-name/op/openscap/package.nix
@@ -31,7 +31,7 @@
   system-sendmail,
   curl,
   procps,
-  systemd,
+  systemdLibs,
   perl,
   doxygen,
   pkg-config,
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
       python3
       libgcrypt
       libxml2
-      systemd
+      systemdLibs
       haskellPackages.pthread
       graphviz
       system-sendmail
diff --git a/pkgs/by-name/re/reframe/package.nix b/pkgs/by-name/re/reframe/package.nix
index 7a540d83b56c..b5a5e2d8a1e6 100644
--- a/pkgs/by-name/re/reframe/package.nix
+++ b/pkgs/by-name/re/reframe/package.nix
@@ -6,7 +6,7 @@
   meson,
   ninja,
   cmake,
-  systemd,
+  systemdLibs,
   glib,
   gtk4,
   libdrm,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
     glib
     gtk4
     libdrm
diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 5ce5da5efd02..489f6eb38e45 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -40,7 +40,7 @@
   libxslt,
   libxml2,
   libuuid,
-  systemd,
+  systemdLibs,
   nspr,
   check,
   cmocka,
@@ -191,7 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxslt
     libxml2
     libuuid
-    systemd
+    systemdLibs
     nspr
     check
     cmocka
diff --git a/pkgs/by-name/ta/tang/package.nix b/pkgs/by-name/ta/tang/package.nix
index 97deec22126b..6b7980be892a 100644
--- a/pkgs/by-name/ta/tang/package.nix
+++ b/pkgs/by-name/ta/tang/package.nix
@@ -7,7 +7,7 @@
   jansson,
   jose,
   http-parser,
-  systemd,
+  systemdLibs,
   meson,
   ninja,
   makeWrapper,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     jansson
     jose
     http-parser
-    systemd
+    systemdLibs
   ];
 
   outputs = [
diff --git a/pkgs/by-name/tg/tgt/package.nix b/pkgs/by-name/tg/tgt/package.nix
index e78ffd04a1e6..4dda633a3e39 100644
--- a/pkgs/by-name/tg/tgt/package.nix
+++ b/pkgs/by-name/tg/tgt/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libxslt,
   libaio,
-  systemd,
+  systemdLibs,
   perl,
   docbook_xsl,
   coreutils,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
     libaio
   ];
 
diff --git a/pkgs/by-name/un/unscd/package.nix b/pkgs/by-name/un/unscd/package.nix
index d0dc26fe72dd..205f0c695bd4 100644
--- a/pkgs/by-name/un/unscd/package.nix
+++ b/pkgs/by-name/un/unscd/package.nix
@@ -2,7 +2,7 @@
   fetchurl,
   fetchpatch,
   stdenv,
-  systemd,
+  systemdLibs,
   lib,
 }:
 
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     ./0001-adjust-socket-paths-for-nixos.patch
   ];
 
-  buildInputs = [ systemd ];
+  buildInputs = [ systemdLibs ];
 
   buildPhase = ''
     runHook preBuild
diff --git a/pkgs/by-name/uw/uwsgi/package.nix b/pkgs/by-name/uw/uwsgi/package.nix
index 0da10531d2ff..874fb024edc2 100644
--- a/pkgs/by-name/uw/uwsgi/package.nix
+++ b/pkgs/by-name/uw/uwsgi/package.nix
@@ -13,8 +13,8 @@
   plugins ? [ ],
   pam,
   withPAM ? stdenv.hostPlatform.isLinux,
-  systemd,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   libcap,
   withCap ? stdenv.hostPlatform.isLinux,
   python3,
@@ -118,7 +118,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optional withPAM pam
-  ++ lib.optional withSystemd systemd
+  ++ lib.optional withSystemd systemdLibs
   ++ lib.optional withCap libcap
   ++ lib.concatMap (x: x.inputs) needed;
 
