From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] networkmanager: modernize, sort, clean
Date: Sun, 02 Aug 2026 00:44:44 +0000
Message-ID: <548280.patch.cfd18c9b6187@nixpkgs.nixlore.dev>
In-Reply-To: <548280@nixpkgs.nixlore.dev>
References: <548280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548280/commits/cfd18c9b6187152ffd7d4a54f86745696270d3e2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/networkmanager/package.nix | 226 +++++++++++----------
 1 file changed, 122 insertions(+), 104 deletions(-)

diff --git a/pkgs/by-name/ne/networkmanager/package.nix b/pkgs/by-name/ne/networkmanager/package.nix
index 2260ab7d72ff..0ed904f95df5 100644
--- a/pkgs/by-name/ne/networkmanager/package.nix
+++ b/pkgs/by-name/ne/networkmanager/package.nix
@@ -1,68 +1,84 @@
 {
-  lib,
-  stdenv,
   fetchurl,
+  gitUpdater,
+  lib,
+  nixosTests,
   replaceVars,
+  stdenv,
+
+  # build
   bpftools,
+  clang,
+  elfutils,
   gettext,
+  gnused,
+  meson,
+  mesonEmulatorHook,
+  ninja,
+  perl,
   pkg-config,
-  clang,
+  vala,
+  runtimeShell,
+  buildPackages,
+
+  # libs
+  audit,
+  curl,
   dbus,
-  gitUpdater,
-  slang,
+  gnutls,
+  gobject-introspection,
+  jansson,
   libbpf,
+  libnvme,
+  libpsl,
+  libselinux,
   libuuid,
   polkit,
-  gnutls,
-  ppp,
+  readline,
+  slang,
+  systemd,
+  udev,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+
+  # external deps
+  bluez5,
   dhcpcd,
+  dnsmasq,
+  ethtool,
   iptables,
-  nftables,
-  python3,
-  vala,
+  kmod,
   libgcrypt,
-  dnsmasq,
-  bluez5,
-  readline,
-  libselinux,
-  audit,
-  gobject-introspection,
-  perl,
-  modemmanager,
-  openresolv,
   libndp,
+  modemmanager,
+  mobile-broadband-provider-info,
   newt,
-  ethtool,
-  gnused,
-  kmod,
-  jansson,
-  elfutils,
-  gtk-doc,
-  libxslt,
-  docbook_xsl,
+  nftables,
+  openresolv,
+  ppp,
+
+  # docs
   docbook_xml_dtd_412,
   docbook_xml_dtd_42,
   docbook_xml_dtd_43,
-  curl,
-  meson,
-  mesonEmulatorHook,
-  ninja,
-  libnvme,
-  libpsl,
-  mobile-broadband-provider-info,
-  runtimeShell,
-  buildPackages,
-  nixosTests,
-  systemd,
-  udev,
+  docbook_xsl,
+  gtk-doc,
+  libxslt,
+  python3,
+
+  # install tests
   udevCheckHook,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+
   # NBFT (NVMe Boot Firmware Table) support, opt-in due to closure size
   # https://github.com/NixOS/nixpkgs/pull/446121#discussion_r2380598419
   withNbft ? false,
 }:
 
 let
+  inherit (lib)
+    mesonBool
+    mesonOption
+    ;
+
   pythonForDocs = python3.pythonOnBuildForHost.withPackages (pkgs: with pkgs; [ pygobject3 ]);
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -93,48 +109,47 @@ stdenv.mkDerivation (finalAttrs: {
     # System paths
     "--sysconfdir=/etc"
     "--localstatedir=/var"
-    (lib.mesonOption "systemdsystemunitdir" (
+    (mesonOption "systemdsystemunitdir" (
       if withSystemd then "${placeholder "out"}/etc/systemd/system" else "no"
     ))
     # to enable link-local connections
-    "-Dudev_dir=${placeholder "out"}/lib/udev"
-    "-Ddbus_conf_dir=${placeholder "out"}/share/dbus-1/system.d"
-    "-Dkernel_firmware_dir=/run/current-system/firmware"
+    (mesonOption "udev_dir" "${placeholder "out"}/lib/udev")
+    (mesonOption "dbus_conf_dir" "${placeholder "out"}/share/dbus-1/system.d")
+    (mesonOption "kernel_firmware_dir" "/run/current-system/firmware")
 
     # Platform
-    "-Dmodprobe=${kmod}/bin/modprobe"
-    (lib.mesonOption "session_tracking" (if withSystemd then "systemd" else "no"))
-    (lib.mesonBool "systemd_journal" withSystemd)
-    "-Dlibaudit=yes-disabled-by-default"
-    "-Dpolkit_agent_helper_1=/run/wrappers/bin/polkit-agent-helper-1"
+    (mesonOption "modprobe" (lib.getExe' kmod "modprobe"))
+    (mesonOption "session_tracking" (if withSystemd then "systemd" else "no"))
+    (mesonBool "systemd_journal" withSystemd)
+    (mesonOption "libaudit" "yes-disabled-by-default")
+    (mesonOption "polkit_agent_helper_1" "/run/wrappers/bin/polkit-agent-helper-1")
 
     # Features
-    # Allow using iwd when configured to do so
-    (lib.mesonBool "clat" (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) # fails to find UAPI headers
-    "-Diwd=true"
-    "-Dpppd=${ppp}/bin/pppd"
-    "-Diptables=${iptables}/bin/iptables"
-    "-Dnft=${nftables}/bin/nft"
-    "-Dmodem_manager=true"
-    "-Dnmtui=true"
-    "-Ddnsmasq=${dnsmasq}/bin/dnsmasq"
-    "-Dqt=false"
-    (lib.mesonBool "nbft" withNbft)
+    (mesonBool "clat" (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform)) # fails to find UAPI headers
+    (mesonBool "iwd" true)
+    (mesonOption "pppd" (lib.getExe' ppp "pppd"))
+    (mesonOption "iptables" (lib.getExe iptables))
+    (mesonOption "nft" (lib.getExe nftables))
+    (mesonBool "modem_manager" true)
+    (mesonBool "nmtui" true)
+    (mesonOption "dnsmasq" (lib.getExe dnsmasq))
+    (mesonBool "qt" false)
+    (mesonBool "nbft" withNbft)
 
     # Handlers
-    "-Dresolvconf=${openresolv}/bin/resolvconf"
+    (mesonOption "resolvconf" (lib.getExe openresolv))
 
     # DHCP clients
-    "-Ddhcpcd=${dhcpcd}/bin/dhcpcd"
+    (mesonOption "dhcpcd" (lib.getExe dhcpcd))
 
     # Miscellaneous
     # almost cross-compiles, however fails with
     # ** (process:9234): WARNING **: Failed to load shared library '/nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0' referenced by the typelib: /nix/store/...-networkmanager-aarch64-unknown-linux-gnu-1.38.2/lib/libnm.so.0: cannot open shared object file: No such file or directory
-    "-Ddocs=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
-    "-Dman=${lib.boolToString (stdenv.buildPlatform == stdenv.hostPlatform)}"
-    "-Dtests=no"
-    "-Dcrypto=gnutls"
-    "-Dmobile_broadband_provider_info_database=${mobile-broadband-provider-info}/share/mobile-broadband-provider-info/serviceproviders.xml"
+    (mesonBool "docs" (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform))
+    (mesonBool "man" (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform))
+    (mesonOption "tests" "no")
+    (mesonOption "crypto" "gnutls")
+    (mesonOption "mobile_broadband_provider_info_database" "${mobile-broadband-provider-info}/share/mobile-broadband-provider-info/serviceproviders.xml")
   ];
 
   patches = [
@@ -151,47 +166,19 @@ stdenv.mkDerivation (finalAttrs: {
     ./fix-install-paths.patch
   ];
 
-  buildInputs = [
-    (if withSystemd then systemd else udev)
-    libbpf
-    libselinux
-    audit
-    libpsl
-    libuuid
-    polkit
-    ppp
-    libndp
-    curl
-    mobile-broadband-provider-info
-    bluez5
-    dnsmasq
-    modemmanager
-    readline
-    newt
-    jansson
-    dbus # used to get directory paths with pkg-config during configuration
-    slang
-  ]
-  ++ lib.optionals withNbft [
-    libnvme
-  ];
-
-  propagatedBuildInputs = [
-    gnutls
-    libgcrypt
-  ];
-
   nativeBuildInputs = [
     bpftools
     clang
+    elfutils # used to find jansson soname
+    gettext
+    gobject-introspection
     meson
     ninja
-    gettext
+    perl
     pkg-config
     vala
-    gobject-introspection
-    perl
-    elfutils # used to find jansson soname
+    udevCheckHook
+
     # Docs
     gtk-doc
     libxslt
@@ -200,12 +187,43 @@ stdenv.mkDerivation (finalAttrs: {
     docbook_xml_dtd_42
     docbook_xml_dtd_43
     pythonForDocs
-    udevCheckHook
   ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
   ];
 
+  buildInputs = [
+    audit
+    bluez5
+    curl
+    dbus # used to get directory paths with pkg-config during configuration
+    dnsmasq
+    jansson
+    libbpf
+    libndp
+    libpsl
+    libselinux
+    libuuid
+    mobile-broadband-provider-info
+    modemmanager
+    newt
+    polkit
+    ppp
+    readline
+    slang
+    (if withSystemd then systemd else udev)
+  ]
+  ++ lib.optionals withNbft [
+    libnvme
+  ];
+
+  propagatedBuildInputs = [
+    gnutls
+    libgcrypt
+  ];
+
+  nativeInstallCheckInputs = [ udevCheckHook ];
+
   doCheck = false; # requires /sys, the net
 
   postPatch = ''
@@ -218,7 +236,7 @@ stdenv.mkDerivation (finalAttrs: {
   ''
   + lib.optionalString withSystemd ''
     substituteInPlace data/NetworkManager.service.in \
-      --replace-fail /usr/bin/busctl ${systemd}/bin/busctl
+      --replace-fail /usr/bin/busctl ${lib.getExe' systemd "busctl"}
   '';
 
   preBuild = ''
@@ -230,7 +248,7 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $PWD/src/libnm-client-impl/libnm.so.0 ${placeholder "out"}/lib/libnm.so.0
   '';
 
-  postFixup = lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
+  postFixup = lib.optionalString (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
     cp -r ${buildPackages.networkmanager.devdoc} $devdoc
     cp -r ${buildPackages.networkmanager.man} $man
   '';
