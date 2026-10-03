From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: use systemdLibs for DNS, VPN and network servers
Date: Sat, 03 Oct 2026 13:43:33 +0000
Message-ID: <569812.patch.da4a9e29b151@nixpkgs.nixlore.dev>
In-Reply-To: <569812@nixpkgs.nixlore.dev>
References: <569812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569812/commits/da4a9e29b151d8f37b3bb74b59e2af2221e57b76
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apt-cacher-ng/package.nix  | 4 ++--
 pkgs/by-name/kn/knot-dns/package.nix       | 4 ++--
 pkgs/by-name/li/libreswan/package.nix      | 4 ++--
 pkgs/by-name/lo/lokinet/package.nix        | 4 ++--
 pkgs/by-name/mp/mptcpd/package.nix         | 4 ++--
 pkgs/by-name/nf/nfd/package.nix            | 6 +++---
 pkgs/by-name/op/openfortivpn/package.nix   | 6 +++---
 pkgs/by-name/op/openvpn3/package.nix       | 4 ++--
 pkgs/by-name/rp/rpcbind/package.nix        | 4 ++--
 pkgs/by-name/sq/squid/package.nix          | 4 ++--
 pkgs/by-name/st/strongswan/package.nix     | 4 ++--
 pkgs/by-name/st/stubby/package.nix         | 4 ++--
 pkgs/by-name/to/tor/package.nix            | 4 ++--
 pkgs/by-name/to/toxvpn/package.nix         | 4 ++--
 pkgs/by-name/tq/tqftpserv/package.nix      | 4 ++--
 pkgs/by-name/tr/transmission_4/package.nix | 8 ++++----
 pkgs/by-name/uh/uhub/package.nix           | 4 ++--
 pkgs/by-name/un/unbound/package.nix        | 4 ++--
 pkgs/tools/networking/openvpn/default.nix  | 6 +++---
 19 files changed, 43 insertions(+), 43 deletions(-)

diff --git a/pkgs/by-name/ap/apt-cacher-ng/package.nix b/pkgs/by-name/ap/apt-cacher-ng/package.nix
index 02b66e0e81ce..95a1bdf69359 100644
--- a/pkgs/by-name/ap/apt-cacher-ng/package.nix
+++ b/pkgs/by-name/ap/apt-cacher-ng/package.nix
@@ -10,7 +10,7 @@
   xz,
   openssl,
   pkg-config,
-  systemd,
+  systemdLibs,
   tcp_wrappers,
   zlib,
   c-ares,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libevent
     xz
     openssl
-    systemd
+    systemdLibs
     tcp_wrappers
     zlib
     c-ares
diff --git a/pkgs/by-name/kn/knot-dns/package.nix b/pkgs/by-name/kn/knot-dns/package.nix
index 9fcbc6c4f504..584c882d3d78 100644
--- a/pkgs/by-name/kn/knot-dns/package.nix
+++ b/pkgs/by-name/kn/knot-dns/package.nix
@@ -9,7 +9,7 @@
   libcap_ng,
   libidn2,
   libunistring,
-  systemd,
+  systemdLibs,
   nettle,
   libedit,
   zlib,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libcap_ng
-    systemd
+    systemdLibs
     xdp-tools
     libbpf
     libmnl # XDP support (it's Linux kernel API)
diff --git a/pkgs/by-name/li/libreswan/package.nix b/pkgs/by-name/li/libreswan/package.nix
index ba6f8033a687..483ab592eaf7 100644
--- a/pkgs/by-name/li/libreswan/package.nix
+++ b/pkgs/by-name/li/libreswan/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   nixosTests,
   pkg-config,
-  systemd,
+  systemdLibs,
   gmp,
   unbound,
   bison,
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
     coreutils
     gnused
     gawk
diff --git a/pkgs/by-name/lo/lokinet/package.nix b/pkgs/by-name/lo/lokinet/package.nix
index 84b2008f4eef..cf8ad1af15b1 100644
--- a/pkgs/by-name/lo/lokinet/package.nix
+++ b/pkgs/by-name/lo/lokinet/package.nix
@@ -11,7 +11,7 @@
   pkg-config,
   spdlog,
   sqlite,
-  systemd,
+  systemdLibs,
   unbound,
   zeromq,
 }:
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     nlohmann_json
     spdlog
     sqlite
-    systemd
+    systemdLibs
     unbound
     zeromq
   ];
diff --git a/pkgs/by-name/mp/mptcpd/package.nix b/pkgs/by-name/mp/mptcpd/package.nix
index 518f375c185c..6802868eb077 100644
--- a/pkgs/by-name/mp/mptcpd/package.nix
+++ b/pkgs/by-name/mp/mptcpd/package.nix
@@ -11,7 +11,7 @@
   perl,
   pkg-config,
   stdenv,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     ell
-    systemd
+    systemdLibs
   ];
 
   # fix: 'Fontconfig error: No writable cache directories'
diff --git a/pkgs/by-name/nf/nfd/package.nix b/pkgs/by-name/nf/nfd/package.nix
index 3cff12caab7d..6892feff3d30 100644
--- a/pkgs/by-name/nf/nfd/package.nix
+++ b/pkgs/by-name/nf/nfd/package.nix
@@ -8,10 +8,10 @@
   openssl,
   pkg-config,
   sphinx,
-  systemd,
+  systemdLibs,
   wafHook,
   websocketpp,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   withWebSocket ? true,
 }:
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ]
   ++ lib.optional withWebSocket websocketpp
-  ++ lib.optional withSystemd systemd;
+  ++ lib.optional withSystemd systemdLibs;
   wafConfigureFlags = [
     "--boost-includes=${boost186.dev}/include"
     "--boost-libs=${boost186.out}/lib"
diff --git a/pkgs/by-name/op/openfortivpn/package.nix b/pkgs/by-name/op/openfortivpn/package.nix
index cdf297b3db40..89317cd67520 100644
--- a/pkgs/by-name/op/openfortivpn/package.nix
+++ b/pkgs/by-name/op/openfortivpn/package.nix
@@ -6,8 +6,8 @@
   pkg-config,
   openssl,
   ppp,
-  systemd,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemdLibs,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   withPpp ? stdenv.hostPlatform.isLinux,
   versionCheckHook,
   nix-update-script,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     openssl
   ]
-  ++ lib.optional withSystemd systemd
+  ++ lib.optional withSystemd systemdLibs
   ++ lib.optional withPpp ppp;
 
   configureFlags = [
diff --git a/pkgs/by-name/op/openvpn3/package.nix b/pkgs/by-name/op/openvpn3/package.nix
index e7be7c41893e..0673aa532f06 100644
--- a/pkgs/by-name/op/openvpn3/package.nix
+++ b/pkgs/by-name/op/openvpn3/package.nix
@@ -15,7 +15,7 @@
   pkg-config,
   protobuf,
   python3,
-  systemd,
+  systemdLibs,
   tinyxml-2,
   wrapGAppsHook3,
   gobject-introspection,
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     tinyxml-2
     gdbuspp
   ]
-  ++ lib.optionals enableSystemdResolved [ systemd.dev ];
+  ++ lib.optionals enableSystemdResolved [ systemdLibs.dev ];
 
   mesonFlags = [
     (lib.mesonOption "selinux" "disabled")
diff --git a/pkgs/by-name/rp/rpcbind/package.nix b/pkgs/by-name/rp/rpcbind/package.nix
index db72b541f1dc..e9faa1536330 100644
--- a/pkgs/by-name/rp/rpcbind/package.nix
+++ b/pkgs/by-name/rp/rpcbind/package.nix
@@ -7,7 +7,7 @@
   libtirpc,
   autoreconfHook,
   useSystemd ? true,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnsl
     libtirpc
   ]
-  ++ lib.optional useSystemd systemd;
+  ++ lib.optional useSystemd systemdLibs;
 
   configureFlags = [
     "--with-systemdsystemunitdir=${
diff --git a/pkgs/by-name/sq/squid/package.nix b/pkgs/by-name/sq/squid/package.nix
index f46b3efb88c9..12965e40a940 100644
--- a/pkgs/by-name/sq/squid/package.nix
+++ b/pkgs/by-name/sq/squid/package.nix
@@ -12,7 +12,7 @@
   libxml2,
   openssl,
   pkg-config,
-  systemd,
+  systemdLibs,
   cppunit,
   ipv6 ? true,
   nixosTests,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libcap
     pam
-    systemd
+    systemdLibs
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/st/strongswan/package.nix b/pkgs/by-name/st/strongswan/package.nix
index 721d482f1904..203280e304ff 100644
--- a/pkgs/by-name/st/strongswan/package.nix
+++ b/pkgs/by-name/st/strongswan/package.nix
@@ -14,7 +14,7 @@
   networkmanager,
   openresolv,
   glib,
-  systemd,
+  systemdLibs,
   tpm2-tss,
   libxml2,
   pam,
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional (features.eap-sim-pcsc or false) pcsclite
     ++ lib.optional (features.openssl or false) openssl
     ++ lib.optional (features.curl or false) curl
-    ++ lib.optional (features.systemd or false) systemd
+    ++ lib.optional (features.systemd or false) systemdLibs
     ++ lib.optional (features.tnc-ifmap or false) libxml2
     ++ lib.optional (features.xauth-pam or false) pam
     ++ lib.optional (features.forecast or false || features.connmark or false) iptables
diff --git a/pkgs/by-name/st/stubby/package.nix b/pkgs/by-name/st/stubby/package.nix
index 31da0c65b96f..6553ff988b34 100644
--- a/pkgs/by-name/st/stubby/package.nix
+++ b/pkgs/by-name/st/stubby/package.nix
@@ -8,7 +8,7 @@
   getdns,
   libyaml,
   openssl,
-  systemd,
+  systemdLibs,
   yq,
   stubby,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libyaml
     openssl
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
 
   postInstall = ''
     rm -r $out/share/doc
diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 3576369e75af..51cedffca3ec 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -11,7 +11,7 @@
   zlib,
   torsocks,
   libseccomp,
-  systemd,
+  systemdLibs,
   libcap,
   xz,
   zstd,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libseccomp
-    systemd
+    systemdLibs
     libcap
   ];
 
diff --git a/pkgs/by-name/to/toxvpn/package.nix b/pkgs/by-name/to/toxvpn/package.nix
index 922f55df6d12..59cfb2db0d71 100644
--- a/pkgs/by-name/to/toxvpn/package.nix
+++ b/pkgs/by-name/to/toxvpn/package.nix
@@ -8,7 +8,7 @@
   libsodium,
   libcap,
   zeromq,
-  systemd,
+  systemdLibs,
 }:
 
 stdenv.mkDerivation {
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libcap
-    systemd
+    systemdLibs
   ];
 
   nativeBuildInputs = [ cmake ];
diff --git a/pkgs/by-name/tq/tqftpserv/package.nix b/pkgs/by-name/tq/tqftpserv/package.nix
index 7f737644e687..6cf87b50201b 100644
--- a/pkgs/by-name/tq/tqftpserv/package.nix
+++ b/pkgs/by-name/tq/tqftpserv/package.nix
@@ -6,7 +6,7 @@
   meson,
   zstd,
   pkg-config,
-  systemd,
+  systemdLibs,
   ninja,
 }:
 
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     qrtr
     zstd
-    systemd
+    systemdLibs
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/tr/transmission_4/package.nix b/pkgs/by-name/tr/transmission_4/package.nix
index 691404b21ad7..a187b2a16d1a 100644
--- a/pkgs/by-name/tr/transmission_4/package.nix
+++ b/pkgs/by-name/tr/transmission_4/package.nix
@@ -9,7 +9,7 @@
   curl,
   libevent,
   inotify-tools,
-  systemd,
+  systemdLibs,
   zlib,
   rapidjson,
   small,
@@ -33,7 +33,7 @@
   enableMac ? false,
   qt6Packages,
   nixosTests,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
   enableDaemon ? true,
   enableCli ? true,
   installLib ? false,
@@ -58,7 +58,7 @@ let
       openssl
       zlib
     ]
-    ++ optionals enableSystemd [ systemd ]
+    ++ optionals enableSystemd [ systemdLibs ]
     ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ]
   );
 
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpthread-stubs
     libayatana-appindicator
   ]
-  ++ optionals enableSystemd [ systemd ]
+  ++ optionals enableSystemd [ systemdLibs ]
   ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ];
 
   postInstall =
diff --git a/pkgs/by-name/uh/uhub/package.nix b/pkgs/by-name/uh/uhub/package.nix
index 35669fcfc11d..553b0744b006 100644
--- a/pkgs/by-name/uh/uhub/package.nix
+++ b/pkgs/by-name/uh/uhub/package.nix
@@ -6,7 +6,7 @@
   openssl,
   sqlite,
   pkg-config,
-  systemd,
+  systemdLibs,
   tlsSupport ? false,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     sqlite
-    systemd
+    systemdLibs
   ]
   ++ lib.optional tlsSupport openssl;
 
diff --git a/pkgs/by-name/un/unbound/package.nix b/pkgs/by-name/un/unbound/package.nix
index dcc65cfcfdc6..f2e40a0efb70 100644
--- a/pkgs/by-name/un/unbound/package.nix
+++ b/pkgs/by-name/un/unbound/package.nix
@@ -29,7 +29,7 @@
   # For the daemon use-case, that needs to notify systemd, use `unbound-with-systemd`.
   #
   withSystemd ? false,
-  systemd ? null,
+  systemdLibs ? null,
   # optionally support DNS-over-HTTPS as a server
   withDoH ? false,
   # optionally support DNS-over-QUIC as a server
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     libevent
     bashNonInteractive
   ]
-  ++ lib.optionals withSystemd [ systemd ]
+  ++ lib.optionals withSystemd [ systemdLibs ]
   ++ lib.optionals withDNSTAP [ protobufc ]
   ++ lib.optionals withDoH [ libnghttp2 ]
   ++ lib.optionals withDoQ [ ngtcp2 ]
diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
index 3aca471c2a70..1af1e105e2cd 100644
--- a/pkgs/tools/networking/openvpn/default.nix
+++ b/pkgs/tools/networking/openvpn/default.nix
@@ -9,8 +9,8 @@
   lzo,
   openssl,
   pam,
-  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdLibs,
   update-systemd-resolved,
   pkcs11Support ? false,
   pkcs11helper,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnl
     pam
   ]
-  ++ optional useSystemd systemd
+  ++ optional useSystemd systemdLibs
   ++ optional pkcs11Support pkcs11helper;
 
   configureFlags =
