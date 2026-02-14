From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] WIP: treewide: remove systemd{Libs,Minimal} deps
Date: Sat, 14 Feb 2026 14:51:48 +0000
Message-ID: <490412.patch.7461dd3f9064@nixpkgs.nixlore.dev>
In-Reply-To: <490412@nixpkgs.nixlore.dev>
References: <490412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490412/commits/7461dd3f9064e74c62eef48f774c494783ce1802
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-disk-image.nix                 |  2 +-
 .../applications/editors/emacs/make-emacs.nix |  6 +++---
 pkgs/applications/editors/vscode/generic.nix  |  6 +++---
 .../graphics/sane/backends/default.nix        |  6 +++---
 .../networking/browsers/chromium/common.nix   |  8 ++++----
 .../networking/cluster/k3s/builder.nix        |  4 ++--
 .../instant-messengers/discord/linux.nix      |  4 ++--
 .../networking/irc/weechat/default.nix        |  4 ++--
 .../remote/citrix-workspace/generic.nix       |  2 +-
 pkgs/by-name/at/at-spi2-core/package.nix      |  6 +++---
 pkgs/by-name/ba/badgemagic-rs/package.nix     |  4 ++--
 pkgs/by-name/bl/bluez-alsa/package.nix        |  4 ++--
 pkgs/by-name/bl/bluez/package.nix             |  3 ++-
 pkgs/by-name/br/brltty/package.nix            |  8 ++++----
 pkgs/by-name/ce/cef-binary/package.nix        |  4 ++--
 pkgs/by-name/co/conmon/package.nix            |  4 ++--
 pkgs/by-name/co/conntrack-tools/package.nix   |  4 ++--
 pkgs/by-name/co/coroot-node-agent/package.nix |  6 +++---
 pkgs/by-name/co/coturn/package.nix            |  6 +++---
 pkgs/by-name/cr/crun/package.nix              |  4 ++--
 pkgs/by-name/cu/cups/package.nix              |  6 +++---
 pkgs/by-name/db/dbus/package.nix              | 20 ++++++++++---------
 pkgs/by-name/de/deezer-enhanced/package.nix   |  6 +++---
 pkgs/by-name/de/detect-it-easy/package.nix    |  4 ++--
 pkgs/by-name/eo/eos-installer/package.nix     |  4 ++--
 pkgs/by-name/gi/github-desktop/package.nix    |  4 ++--
 pkgs/by-name/gr/grafana-alloy/package.nix     |  4 +---
 pkgs/by-name/ht/htop/package.nix              |  8 ++++----
 pkgs/by-name/hw/hwinfo/package.nix            | 10 +++++-----
 pkgs/by-name/hy/hypridle/package.nix          |  4 ++--
 pkgs/by-name/hy/hyprlock/package.nix          |  4 ++--
 pkgs/by-name/ir/irods/package.nix             |  4 ++--
 pkgs/by-name/ir/irqbalance/package.nix        | 10 +++++-----
 pkgs/by-name/is/isolate/package.nix           |  4 ++--
 pkgs/by-name/km/kmscon/package.nix            |  4 ++--
 pkgs/by-name/kn/knot-resolver_5/package.nix   |  4 ++--
 pkgs/by-name/kn/knot-resolver_6/package.nix   |  4 ++--
 pkgs/by-name/la/lact/package.nix              |  4 ++--
 pkgs/by-name/le/lemurs/package.nix            |  4 ++--
 pkgs/by-name/li/libcanberra/package.nix       |  5 ++---
 pkgs/by-name/li/libcgroup/package.nix         |  6 +++---
 pkgs/by-name/li/libguestfs/package.nix        |  4 ++--
 pkgs/by-name/li/libusbsio/package.nix         |  4 ++--
 pkgs/by-name/li/linux-pam/package.nix         |  6 +++---
 pkgs/by-name/li/linyaps/package.nix           |  4 ++--
 pkgs/by-name/ma/mako/package.nix              |  6 +++---
 pkgs/by-name/mi/miraclecast/package.nix       |  6 ++----
 pkgs/by-name/mi/mission-center/package.nix    |  4 ++--
 pkgs/by-name/mu/musikcube/package.nix         |  6 +++---
 pkgs/by-name/ne/nemu/package.nix              |  4 ++--
 pkgs/by-name/ni/nixos-facter/package.nix      |  4 ++--
 pkgs/by-name/oo/oo7-portal/package.nix        |  4 ++--
 pkgs/by-name/oo/oo7-server/package.nix        |  4 ++--
 pkgs/by-name/op/openldap/package.nix          |  6 +++---
 pkgs/by-name/pc/pcsclite/package.nix          |  6 +++---
 pkgs/by-name/po/polkit/package.nix            |  6 +++---
 pkgs/by-name/pp/ppp/package.nix               |  6 +++---
 pkgs/by-name/ra/rauc/package.nix              |  4 ++--
 pkgs/by-name/re/realmd/package.nix            |  4 ++--
 pkgs/by-name/sd/sdl3/package.nix              |  4 ++--
 pkgs/by-name/se/sedutil/package.nix           |  4 ++--
 pkgs/by-name/sf/sftool-gui/package.nix        |  4 ++--
 pkgs/by-name/sf/sftool/package.nix            |  4 ++--
 .../by-name/si/signal-desktop-bin/generic.nix |  6 +++---
 pkgs/by-name/si/sitespeed-io/package.nix      |  4 ++--
 pkgs/by-name/sm/smartmontools/package.nix     |  4 ++--
 pkgs/by-name/sp/speechd/package.nix           |  4 ++--
 pkgs/by-name/sv/svp/package.nix               |  4 ++--
 pkgs/by-name/sw/swayidle/package.nix          |  6 +++---
 pkgs/by-name/sy/systemd-netlogd/package.nix   |  3 +--
 pkgs/by-name/tm/tmux/package.nix              |  6 +++---
 pkgs/by-name/ud/udev-block-notify/package.nix |  4 ++--
 pkgs/by-name/um/umockdev/package.nix          |  6 +++---
 pkgs/by-name/us/ustreamer/package.nix         |  4 ++--
 pkgs/by-name/ut/util-linux/package.nix        |  6 +++---
 pkgs/by-name/uu/uutils-procps/package.nix     |  4 ++--
 pkgs/by-name/vi/viber/package.nix             |  4 ++--
 pkgs/by-name/vl/vlc/package.nix               |  4 ++--
 pkgs/by-name/wa/waybar/package.nix            |  7 +++----
 pkgs/by-name/yp/ypbind-mt/package.nix         |  4 ++--
 pkgs/by-name/zi/zigbee2mqtt/package.nix       |  6 +++---
 pkgs/development/interpreters/php/generic.nix |  6 +++---
 .../libraries/sdbus-cpp/default.nix           |  4 ++--
 .../libraries/webkitgtk/default.nix           |  6 +++---
 .../libraries/xdg-desktop-portal/default.nix  |  4 ++--
 .../ocaml-modules/systemd/default.nix         |  4 ++--
 pkgs/development/web/playwright/webkit.nix    |  4 ++--
 pkgs/kde/gear/kpmcore/default.nix             |  4 ++--
 pkgs/misc/logging/beats/7.x.nix               |  2 +-
 pkgs/os-specific/linux/procps-ng/default.nix  |  6 +++---
 pkgs/servers/dns/nsd/default.nix              |  6 +++---
 .../prometheus/postfix-exporter.nix           |  6 +++---
 pkgs/servers/sql/postgresql/generic.nix       |  6 +++---
 .../networking/dd-agent/datadog-agent.nix     |  2 +-
 pkgs/top-level/all-packages.nix               |  7 ++++++-
 95 files changed, 238 insertions(+), 237 deletions(-)

diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
index f9785333a7a8..bfee8a4bfb0c 100644
--- a/nixos/lib/make-disk-image.nix
+++ b/nixos/lib/make-disk-image.nix
@@ -400,7 +400,7 @@ let
       config.system.build.nixos-install
       nixos-enter
       nix
-      systemdMinimal
+      systemd
     ]
     ++ lib.optional deterministic gptfdisk
     ++ stdenv.initialPath
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 431a30956430..90373c5dacdc 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -56,7 +56,7 @@
   sigtool,
   sqlite,
   replaceVars,
-  systemdLibs,
+  systemd,
   tree-sitter,
   texinfo,
   webkitgtk_4_1,
@@ -88,7 +88,7 @@
   withPgtk ? false,
   withSelinux ? stdenv.hostPlatform.isLinux,
   withSQLite3 ? true,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   withToolkitScrollBars ? true,
   withTreeSitter ? true,
   withWebP ? true,
@@ -324,7 +324,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
   ]
   ++ lib.optionals withSystemd [
-    systemdLibs
+    systemd
   ]
   ++ lib.optionals withTreeSitter [
     tree-sitter
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 5b318c759ea6..a7fda06e4e7e 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -23,7 +23,7 @@
   libx11,
   libxkbfile,
   libxcb,
-  systemdLibs,
+  systemd,
   fontconfig,
   imagemagick,
   libdbusmenu,
@@ -248,13 +248,13 @@ stdenv.mkDerivation (
       libgbm
       nss
       nspr
-      systemdLibs
+      systemd
       webkitgtk_4_1
       libxkbfile
     ];
 
     runtimeDependencies = lib.optionals stdenv.hostPlatform.isLinux [
-      systemdLibs
+      (lib.getLib systemd)
       fontconfig.lib
       libdbusmenu
       wayland
diff --git a/pkgs/applications/graphics/sane/backends/default.nix b/pkgs/applications/graphics/sane/backends/default.nix
index 02dd36e23d7e..b64d4497ed97 100644
--- a/pkgs/applications/graphics/sane/backends/default.nix
+++ b/pkgs/applications/graphics/sane/backends/default.nix
@@ -17,8 +17,8 @@
   libv4l,
   net-snmp,
   curl,
-  systemdLibs,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemd,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   libxml2,
   poppler,
   gawk,
@@ -125,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     net-snmp
   ]
   ++ lib.optionals withSystemd [
-    systemdLibs
+    systemd
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 79e4a1fe3253..4b811cd01e6a 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -96,8 +96,8 @@
   ungoogled-chromium,
   # Optional dependencies:
   libgcrypt ? null, # cupsSupport
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
 }:
 
 buildFun:
@@ -387,7 +387,7 @@ let
       libffi
       libevdev
     ]
-    ++ lib.optional systemdSupport systemdLibs
+    ++ lib.optional systemdSupport systemd
     ++ lib.optionals cupsSupport [
       libgcrypt
       cups
@@ -448,7 +448,7 @@ let
       libffi
       libevdev
     ]
-    ++ lib.optional systemdSupport systemdLibs
+    ++ lib.optional systemdSupport systemd
     ++ lib.optionals cupsSupport [
       libgcrypt
       cups
diff --git a/pkgs/applications/networking/cluster/k3s/builder.nix b/pkgs/applications/networking/cluster/k3s/builder.nix
index c6c5f758dfc8..032ccbdf27d5 100644
--- a/pkgs/applications/networking/cluster/k3s/builder.nix
+++ b/pkgs/applications/networking/cluster/k3s/builder.nix
@@ -81,7 +81,7 @@ lib:
   sqlite,
   stdenv,
   shadow,
-  systemdMinimal,
+  systemd,
   util-linuxMinimal,
   yq-go,
   zstd,
@@ -429,7 +429,7 @@ buildGoModule (finalAttrs: {
 
   k3sKillallDeps = [
     bash
-    systemdMinimal
+    systemd
     procps
     coreutils
     gnugrep
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index c867158d90e1..4c024b0fef3e 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -49,7 +49,7 @@
   nspr,
   nss,
   pango,
-  systemdLibs,
+  systemd,
   libappindicator-gtk3,
   libdbusmenu,
   writeScript,
@@ -133,7 +133,7 @@ stdenv.mkDerivation (finalAttrs: {
   libPath = lib.makeLibraryPath (
     [
       libcxx
-      systemdLibs
+      systemd
       libpulseaudio
       libdrm
       libgbm
diff --git a/pkgs/applications/networking/irc/weechat/default.nix b/pkgs/applications/networking/irc/weechat/default.nix
index 06ecaa84591e..d752dc3a5745 100644
--- a/pkgs/applications/networking/irc/weechat/default.nix
+++ b/pkgs/applications/networking/irc/weechat/default.nix
@@ -32,7 +32,7 @@
   tcl,
   phpSupport ? !stdenv.hostPlatform.isDarwin,
   php,
-  systemdLibs,
+  systemd,
   libxml2,
   pcre2,
   libargon2,
@@ -94,7 +94,7 @@ let
         pcre2
         libargon2
       ]
-      ++ lib.optionals stdenv.hostPlatform.isLinux [ systemdLibs ];
+      ++ lib.optionals stdenv.hostPlatform.isLinux [ systemd ];
     }
   ];
   enabledPlugins = builtins.filter (p: p.enabled) plugins;
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 8740190ada02..5cb8aa022b6f 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -208,7 +208,7 @@ stdenv.mkDerivation rec {
     sane-backends
     speex
     stdenv.cc.cc
-    (lib.getLib systemd)
+    systemd
     woff2
     libxscrnsaver
     libxaw
diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 9d352c0b3fe9..cc3f873ba66b 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -23,8 +23,8 @@
   libxi,
   libxext,
   gnome,
-  systemdLibs,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals systemdSupport [
     # libsystemd is a needed for dbus-broker support
-    systemdLibs
+    systemd
   ];
 
   # In atspi-2.pc dbus-1 glib-2.0
diff --git a/pkgs/by-name/ba/badgemagic-rs/package.nix b/pkgs/by-name/ba/badgemagic-rs/package.nix
index 40b18e765ed5..28e1fd0df0d2 100644
--- a/pkgs/by-name/ba/badgemagic-rs/package.nix
+++ b/pkgs/by-name/ba/badgemagic-rs/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   dbus,
-  systemdLibs,
+  systemd,
 }:
 
 rustPlatform.buildRustPackage {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage {
 
   buildInputs = [
     dbus
-    systemdLibs
+    systemd
   ];
 
   meta = {
diff --git a/pkgs/by-name/bl/bluez-alsa/package.nix b/pkgs/by-name/bl/bluez-alsa/package.nix
index 3bdce7e545e1..f48cde4bfa78 100644
--- a/pkgs/by-name/bl/bluez-alsa/package.nix
+++ b/pkgs/by-name/bl/bluez-alsa/package.nix
@@ -17,7 +17,7 @@
   sbc,
   python3,
   systemdSupport ? true,
-  systemdLibs,
+  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3
   ]
-  ++ lib.optional systemdSupport systemdLibs;
+  ++ lib.optional systemdSupport systemd;
 
   buildInputs = [
     alsa-lib
diff --git a/pkgs/by-name/bl/bluez/package.nix b/pkgs/by-name/bl/bluez/package.nix
index 931888bae65d..7f2007cfc772 100644
--- a/pkgs/by-name/bl/bluez/package.nix
+++ b/pkgs/by-name/bl/bluez/package.nix
@@ -15,6 +15,7 @@
   pkg-config,
   python3Packages,
   readline,
+  systemd,
   udev,
   # Test gobject-introspection instead of pygobject because the latter
   # causes an infinite recursion.
@@ -68,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     substituteInPlace tools/hid2hci.rules \
-      --replace-fail /sbin/udevadm ${udev}/bin/udevadm \
+      --replace-fail /sbin/udevadm ${systemd}/bin/udevadm \
       --replace-fail "hid2hci " "$out/lib/udev/hid2hci "
   ''
   +
diff --git a/pkgs/by-name/br/brltty/package.nix b/pkgs/by-name/br/brltty/package.nix
index ca83614c6eac..ae80cf9d15c0 100644
--- a/pkgs/by-name/br/brltty/package.nix
+++ b/pkgs/by-name/br/brltty/package.nix
@@ -13,8 +13,8 @@
   util-linux,
   alsaSupport ? stdenv.hostPlatform.isLinux,
   alsa-lib,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  systemdMinimal,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
   ncurses,
   udevCheckHook,
   buildPackages,
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     tcl # For TCL bindings
   ]
   ++ lib.optional alsaSupport alsa-lib
-  ++ lib.optional systemdSupport systemdMinimal;
+  ++ lib.optional systemdSupport systemd;
 
   doInstallCheck = true;
 
@@ -139,6 +139,6 @@ stdenv.mkDerivation (finalAttrs: {
      )
      substituteInPlace $out/libexec/brltty/systemd-wrapper \
        --replace 'logger' "${util-linux}/bin/logger" \
-       --replace 'udevadm' "${systemdMinimal}/bin/udevadm"
+       --replace 'udevadm' "${systemd}/bin/udevadm"
   '';
 })
diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 4a0872d16a22..e045a96db5e6 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -20,7 +20,7 @@
   cups,
   libGL,
   udev,
-  systemdLibs,
+  systemd,
   libxrandr,
   libxfixes,
   libxext,
@@ -61,7 +61,7 @@ let
     cups
     libGL
     udev
-    systemdLibs
+    systemd
     libxcb
     libx11
     libxcomposite
diff --git a/pkgs/by-name/co/conmon/package.nix b/pkgs/by-name/co/conmon/package.nix
index 0e4ec33d029a..80c5f410a8a8 100644
--- a/pkgs/by-name/co/conmon/package.nix
+++ b/pkgs/by-name/co/conmon/package.nix
@@ -6,7 +6,7 @@
   glib,
   glibc,
   libseccomp,
-  systemdMinimal,
+  systemd,
   nixosTests,
   versionCheckHook,
 }:
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     glib
     libseccomp
-    systemdMinimal
+    systemd
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isMusl) [
     glibc
diff --git a/pkgs/by-name/co/conntrack-tools/package.nix b/pkgs/by-name/co/conntrack-tools/package.nix
index 31d5b7074e20..7d07f1ed41fb 100644
--- a/pkgs/by-name/co/conntrack-tools/package.nix
+++ b/pkgs/by-name/co/conntrack-tools/package.nix
@@ -13,7 +13,7 @@
   libnetfilter_cthelper,
   libtirpc,
   systemdSupport ? true,
-  systemdLibs,
+  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtirpc
   ]
   ++ lib.optionals systemdSupport [
-    systemdLibs
+    systemd
   ];
   nativeBuildInputs = [
     flex
diff --git a/pkgs/by-name/co/coroot-node-agent/package.nix b/pkgs/by-name/co/coroot-node-agent/package.nix
index 9308baacf939..e1c3cbd83378 100644
--- a/pkgs/by-name/co/coroot-node-agent/package.nix
+++ b/pkgs/by-name/co/coroot-node-agent/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
-  systemdLibs,
+  systemd,
 }:
 
 buildGoModule (finalAttrs: {
@@ -18,9 +18,9 @@ buildGoModule (finalAttrs: {
 
   vendorHash = "sha256-sjdUjnBMzEfGCVOwuL9Zw/5Lup3yUf5LoBajLOCNteA=";
 
-  buildInputs = [ systemdLibs ];
+  buildInputs = [ systemd ];
 
-  CGO_CFLAGS = "-I ${systemdLibs}/include";
+  CGO_CFLAGS = "-I ${lib.getDev systemd}/include";
 
   ldflags = [
     "-extldflags='-Wl,-z,lazy'"
diff --git a/pkgs/by-name/co/coturn/package.nix b/pkgs/by-name/co/coturn/package.nix
index dd9b4bed60b4..9472c390e489 100644
--- a/pkgs/by-name/co/coturn/package.nix
+++ b/pkgs/by-name/co/coturn/package.nix
@@ -9,7 +9,7 @@
   libmicrohttpd,
   sqlite,
   nixosTests,
-  systemdMinimal,
+  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -34,8 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     libmicrohttpd
     sqlite.dev
   ]
-  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdMinimal) [
-    systemdMinimal
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemd) [
+    systemd
   ];
 
   patches = [
diff --git a/pkgs/by-name/cr/crun/package.nix b/pkgs/by-name/cr/crun/package.nix
index 65e73259621c..158697ef31fe 100644
--- a/pkgs/by-name/cr/crun/package.nix
+++ b/pkgs/by-name/cr/crun/package.nix
@@ -8,7 +8,7 @@
   libcap,
   libseccomp,
   python3,
-  systemdMinimal,
+  systemd,
   yajl,
   nixosTests,
   criu,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     criu
     libcap
     libseccomp
-    systemdMinimal
+    systemd
     yajl
   ];
 
diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 665ef7fab10f..a6d1566aa5e3 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -10,8 +10,8 @@
   libtiff,
   pam,
   dbus,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  systemdLibs,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
   acl,
   gmp,
   darwin,
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     dbus
     acl
   ]
-  ++ lib.optional enableSystemd systemdLibs;
+  ++ lib.optional enableSystemd systemd;
 
   propagatedBuildInputs = [ gmp ];
 
diff --git a/pkgs/by-name/db/dbus/package.nix b/pkgs/by-name/db/dbus/package.nix
index 8c0d846bc2b7..c30e23cbfb59 100644
--- a/pkgs/by-name/db/dbus/package.nix
+++ b/pkgs/by-name/db/dbus/package.nix
@@ -4,8 +4,9 @@
   fetchurl,
   pkg-config,
   expat,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  systemdMinimal,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
+  systemdMinimal, # used at build time; don't add to buildInputs!
   audit,
   libcap_ng,
   libapparmor,
@@ -78,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
   ]
-  ++ lib.optional enableSystemd systemdMinimal
+  ++ lib.optional enableSystemd systemd
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     audit
     libapparmor
@@ -123,12 +124,6 @@ stdenv.mkDerivation (finalAttrs: {
       [binaries]
       launchctl = 'true'
     ''}"
-  ]
-  ++ lib.optionals enableSystemd [
-    "--cross-file=${writeText "crossfile.ini" ''
-      [binaries]
-      systemctl = '${systemdMinimal}/bin/systemctl'
-    ''}"
   ];
 
   doCheck = true;
@@ -143,6 +138,13 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'DBUS_BINDIR "/dbus-launch"' "\"$lib/bin/dbus-launch\""
     substituteInPlace ./tools/dbus-launch.c \
       --replace-fail 'DBUS_DAEMONDIR"/dbus-daemon"' '"/run/current-system/sw/bin/dbus-daemon"'
+  ''
+  # The reference to systemctl is only used in the ExecStartPost of a socket
+  # file, so it's fine to leave it as just an executable name; systemd will
+  # resolve the binary.
+  + lib.optionalString enableSystemd ''
+    substituteInPlace meson.build \
+      --replace-fail "systemctl = '/usr/bin/systemctl'" "systemctl = 'systemctl'"
   '';
 
   postFixup = ''
diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
index 5f850f2cdd27..b663934c8e81 100644
--- a/pkgs/by-name/de/deezer-enhanced/package.nix
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -26,7 +26,7 @@
   pango,
   cairo,
   expat,
-  systemdLibs,
+  systemd,
   alsa-lib,
   nwjs,
   libGL,
@@ -62,7 +62,7 @@ stdenvNoCC.mkDerivation rec {
     libxcb
 
     ### Systemd libs
-    systemdLibs
+    systemd
     dbus
 
     ### Other libs
@@ -105,7 +105,7 @@ stdenvNoCC.mkDerivation rec {
           libxcb
 
           ### Systemd libs
-          systemdLibs
+          systemd
           dbus
 
           ### Other libs
diff --git a/pkgs/by-name/de/detect-it-easy/package.nix b/pkgs/by-name/de/detect-it-easy/package.nix
index 000e587214f6..3ec665986a9c 100644
--- a/pkgs/by-name/de/detect-it-easy/package.nix
+++ b/pkgs/by-name/de/detect-it-easy/package.nix
@@ -7,7 +7,7 @@
   graphite2,
   icu,
   krb5,
-  systemdLibs,
+  systemd,
   imagemagick,
 }:
 
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     icu
     krb5
-    systemdLibs
+    systemd
   ];
   nativeBuildInputs = [
     libsForQt5.wrapQtAppsHook
diff --git a/pkgs/by-name/eo/eos-installer/package.nix b/pkgs/by-name/eo/eos-installer/package.nix
index 7b3fa20efef0..4195346c1c75 100644
--- a/pkgs/by-name/eo/eos-installer/package.nix
+++ b/pkgs/by-name/eo/eos-installer/package.nix
@@ -12,7 +12,7 @@
   gnome-desktop,
   gnupg,
   gtk3,
-  systemdMinimal,
+  systemd,
   udisks,
   xz,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     gnome-desktop
     gtk3
-    systemdMinimal
+    systemd
     udisks
     xz
   ];
diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
index 3ac3f6182756..0e96a7550cd5 100644
--- a/pkgs/by-name/gi/github-desktop/package.nix
+++ b/pkgs/by-name/gi/github-desktop/package.nix
@@ -16,7 +16,7 @@
   alsa-lib,
   cups,
   libgbm,
-  systemdLibs,
+  systemd,
   openssl,
   libglvnd,
 }:
@@ -93,7 +93,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   runtimeDependencies = [
-    systemdLibs
+    (lib.getLib systemd)
   ];
 
   meta = {
diff --git a/pkgs/by-name/gr/grafana-alloy/package.nix b/pkgs/by-name/gr/grafana-alloy/package.nix
index d380045183f0..f96d2af27065 100644
--- a/pkgs/by-name/gr/grafana-alloy/package.nix
+++ b/pkgs/by-name/gr/grafana-alloy/package.nix
@@ -107,9 +107,7 @@ buildGoModule (finalAttrs: rec {
   # Add to RUNPATH so it can be found.
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
     patchelf \
-      --set-rpath "${
-        lib.makeLibraryPath [ (lib.getLib systemd) ]
-      }:$(patchelf --print-rpath $out/bin/alloy)" \
+      --set-rpath "${lib.makeLibraryPath [ systemd ]}:$(patchelf --print-rpath $out/bin/alloy)" \
       $out/bin/alloy
   '';
 
diff --git a/pkgs/by-name/ht/htop/package.nix b/pkgs/by-name/ht/htop/package.nix
index 55a8c08f49be..dcdd184d90b6 100644
--- a/pkgs/by-name/ht/htop/package.nix
+++ b/pkgs/by-name/ht/htop/package.nix
@@ -10,8 +10,8 @@
   libnl,
   sensorsSupport ? stdenv.hostPlatform.isLinux,
   lm_sensors,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
   withVimKeys ? false,
 }:
 
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libnl
   ]
   ++ lib.optional sensorsSupport lm_sensors
-  ++ lib.optional systemdSupport systemdLibs;
+  ++ lib.optional systemdSupport systemd;
 
   configureFlags = [
     "--enable-unicode"
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     in
     lib.optionalString (!stdenv.hostPlatform.isStatic) ''
       ${optionalPatch sensorsSupport "${lib.getLib lm_sensors}/lib/libsensors.so"}
-      ${optionalPatch systemdSupport "${systemdLibs}/lib/libsystemd.so"}
+      ${optionalPatch systemdSupport "${lib.getLib systemd}/lib/libsystemd.so"}
     '';
 
   meta = {
diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index 9267934aabd4..a4e284e84a75 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -7,7 +7,7 @@
   libx86emu,
   perl,
   kmod,
-  systemdMinimal,
+  systemd,
   testers,
   binutils,
   writeText,
@@ -61,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace src/hd/hd_int.h \
       --replace-fail "/sbin/modprobe" "${kmod}/bin/modprobe" \
       --replace-fail "/sbin/rmmod" "${kmod}/bin/rmmod" \
-      --replace-fail "/usr/bin/udevinfo" "${systemdMinimal}/bin/udevinfo" \
-      --replace-fail "/usr/bin/udevadm" "${systemdMinimal}/bin/udevadm"
+      --replace-fail "/usr/bin/udevinfo" "${systemd}/bin/udevinfo" \
+      --replace-fail "/usr/bin/udevadm" "${systemd}/bin/udevadm"
 
     # Replace /usr/bin/perl
     patchShebangs src/ids/convert_hd
@@ -80,8 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
     # since we don't have .git, we cannot run this.
     rm git2log
     pushd src/ids
-    cp ${systemdMinimal.src}/hwdb.d/pci.ids src/pci
-    cp ${systemdMinimal.src}/hwdb.d/usb.ids src/usb
+    cp ${systemd.src}/hwdb.d/pci.ids src/pci
+    cp ${systemd.src}/hwdb.d/usb.ids src/usb
     # taken from https://github.com/openSUSE/hwinfo/blob/c87f449f1d4882c71b0a1e6dc80638224a5baeed/src/ids/update_pci_usb
     perl -pi -e 'undef $_ if /^C\s/..1' src/usb
     perl ./convert_hd src/pci
diff --git a/pkgs/by-name/hy/hypridle/package.nix b/pkgs/by-name/hy/hypridle/package.nix
index 0791f1389ba7..d0c5d33808fc 100644
--- a/pkgs/by-name/hy/hypridle/package.nix
+++ b/pkgs/by-name/hy/hypridle/package.nix
@@ -12,7 +12,7 @@
   hyprland-protocols,
   hyprwayland-scanner,
   sdbus-cpp_2,
-  systemdLibs,
+  systemd,
   nix-update-script,
 }:
 
@@ -40,7 +40,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     hyprlang
     hyprutils
     sdbus-cpp_2
-    systemdLibs
+    systemd
     wayland
     wayland-protocols
   ];
diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
index f7657d82c3dd..db002878f6b2 100644
--- a/pkgs/by-name/hy/hyprlock/package.nix
+++ b/pkgs/by-name/hy/hyprlock/package.nix
@@ -12,7 +12,7 @@
   hyprwayland-scanner,
   pam,
   sdbus-cpp_2,
-  systemdLibs,
+  systemd,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -59,7 +59,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     pam
     pango
     sdbus-cpp_2
-    systemdLibs
+    systemd
     wayland
     wayland-protocols
   ];
diff --git a/pkgs/by-name/ir/irods/package.nix b/pkgs/by-name/ir/irods/package.nix
index 8c2055ec406e..1ec8ef577f25 100644
--- a/pkgs/by-name/ir/irods/package.nix
+++ b/pkgs/by-name/ir/irods/package.nix
@@ -11,7 +11,7 @@
   unixODBC,
   jsoncons,
   curl,
-  systemdLibs,
+  systemd,
   openssl,
   boost183,
   nlohmann_json,
@@ -44,7 +44,7 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
     unixODBC
     jsoncons
     curl
-    systemdLibs
+    systemd
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/by-name/ir/irqbalance/package.nix b/pkgs/by-name/ir/irqbalance/package.nix
index acea2ce20da7..b3107d173fba 100644
--- a/pkgs/by-name/ir/irqbalance/package.nix
+++ b/pkgs/by-name/ir/irqbalance/package.nix
@@ -7,8 +7,8 @@
   glib,
   ncurses,
   libcap_ng,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  systemdMinimal,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
   nixosTests,
 }:
 
@@ -32,9 +32,9 @@ stdenv.mkDerivation rec {
     ncurses
     libcap_ng
   ]
-  ++ (lib.optionals enableSystemd [
-    systemdMinimal
-  ]);
+  ++ lib.optionals enableSystemd [
+    systemd
+  ];
 
   configureFlags = lib.optionals enableSystemd [
     "--with-systemd"
diff --git a/pkgs/by-name/is/isolate/package.nix b/pkgs/by-name/is/isolate/package.nix
index 86e7f5a6ebfd..fd458ac26d0e 100644
--- a/pkgs/by-name/is/isolate/package.nix
+++ b/pkgs/by-name/is/isolate/package.nix
@@ -5,7 +5,7 @@
   asciidoc,
   libcap,
   pkg-config,
-  systemdLibs,
+  systemd,
   installShellFiles,
   nixosTests,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libcap.dev
-    systemdLibs.dev
+    systemd.dev
   ];
 
   patches = [
diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index 5723f7bc1568..33a977c2bc09 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   meson,
   libtsm,
-  systemdLibs,
+  systemd,
   libxkbcommon,
   libdrm,
   libGLU,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtsm
     libxkbcommon
     pango
-    systemdLibs
+    systemd
     libgbm
     check
     # Needed for autoPatchShebangs when strictDeps = true
diff --git a/pkgs/by-name/kn/knot-resolver_5/package.nix b/pkgs/by-name/kn/knot-resolver_5/package.nix
index 1bc541bb9498..f8c23cc976e7 100644
--- a/pkgs/by-name/kn/knot-resolver_5/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_5/package.nix
@@ -16,7 +16,7 @@
   gnutls,
   lmdb,
   jemalloc,
-  systemdMinimal,
+  systemd,
   libcap_ng,
   dns-root-data,
   nghttp2, # optionals, in principle
@@ -106,7 +106,7 @@ let
     ## the rest are optional dependencies
     ++ optionals stdenv.hostPlatform.isLinux [
       # lib
-      systemdMinimal
+      systemd
       libcap_ng
     ]
     ++ [
diff --git a/pkgs/by-name/kn/knot-resolver_6/package.nix b/pkgs/by-name/kn/knot-resolver_6/package.nix
index 7d1edf5d7451..7a12e61dcf70 100644
--- a/pkgs/by-name/kn/knot-resolver_6/package.nix
+++ b/pkgs/by-name/kn/knot-resolver_6/package.nix
@@ -17,7 +17,7 @@
   lmdb,
   # optionals, in principle
   jemalloc,
-  systemdMinimal,
+  systemd,
   libcap_ng,
   dns-root-data,
   nghttp2,
@@ -88,7 +88,7 @@ let
     ## the rest are optional dependencies
     ++ optionals stdenv.hostPlatform.isLinux [
       # lib
-      systemdMinimal
+      systemd
       libcap_ng
     ]
     ++ [
diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 1e4ab43fac33..c4a4f5cf4b3e 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -14,7 +14,7 @@
   vulkan-loader,
   vulkan-tools,
   coreutils,
-  systemdMinimal,
+  systemd,
   nix-update-script,
   nixosTests,
   hwdata,
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postPatch = ''
     substituteInPlace lact-daemon/src/server/handler.rs \
-      --replace-fail 'run_command("journalctl",'  'run_command("${systemdMinimal}/bin/journalctl",'
+      --replace-fail 'run_command("journalctl",'  'run_command("${systemd}/bin/journalctl",'
 
     substituteInPlace lact-daemon/src/server/handler.rs \
       --replace-fail 'Command::new("sh")' 'Command::new("${bashNonInteractive}/bin/bash")'
diff --git a/pkgs/by-name/le/lemurs/package.nix b/pkgs/by-name/le/lemurs/package.nix
index c0bdeb48b0e1..4d674723e516 100644
--- a/pkgs/by-name/le/lemurs/package.nix
+++ b/pkgs/by-name/le/lemurs/package.nix
@@ -4,7 +4,7 @@
   bash,
   linux-pam,
   rustPlatform,
-  systemdMinimal,
+  systemd,
   versionCheckHook,
   nixosTests,
 }:
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     bash
     linux-pam
-    systemdMinimal
+    systemd
   ];
 
   doInstallCheck = true;
diff --git a/pkgs/by-name/li/libcanberra/package.nix b/pkgs/by-name/li/libcanberra/package.nix
index a50d86da82fb..56253a93e7ec 100644
--- a/pkgs/by-name/li/libcanberra/package.nix
+++ b/pkgs/by-name/li/libcanberra/package.nix
@@ -12,8 +12,7 @@
   gst_all_1,
   libvorbis,
   libcap,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
-  systemd,
+  udev,
   withAlsa ? stdenv.hostPlatform.isLinux,
   alsa-lib,
 }:
@@ -38,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libvorbis
     libtool # in buildInputs rather than nativeBuildInputs since libltdl is used (not libtool itself)
+    udev
   ]
   ++ (with gst_all_1; [
     gstreamer
@@ -46,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional (gtkSupport == "gtk2") gtk2-x11
   ++ lib.optional (gtkSupport == "gtk3") gtk3-x11
   ++ lib.optional stdenv.hostPlatform.isLinux libcap
-  ++ lib.optional withSystemd systemd
   ++ lib.optional withAlsa alsa-lib;
 
   configureFlags = [
diff --git a/pkgs/by-name/li/libcgroup/package.nix b/pkgs/by-name/li/libcgroup/package.nix
index 4cc230a21176..74e79aa42be6 100644
--- a/pkgs/by-name/li/libcgroup/package.nix
+++ b/pkgs/by-name/li/libcgroup/package.nix
@@ -5,8 +5,8 @@
   pam,
   bison,
   flex,
-  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  systemdLibs,
+  enableSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
   musl-fts,
   autoreconfHook,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     pam
   ]
-  ++ lib.optional enableSystemd systemdLibs
+  ++ lib.optional enableSystemd systemd
   ++ lib.optional stdenv.hostPlatform.isMusl musl-fts;
 
   postPatch = ''
diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
index de1c64979b86..81969a0385e9 100644
--- a/pkgs/by-name/li/libguestfs/package.nix
+++ b/pkgs/by-name/li/libguestfs/package.nix
@@ -19,7 +19,7 @@
   libcap,
   libcap_ng,
   libconfig,
-  systemdLibs,
+  systemd,
   fuse,
   yajl,
   libvirt,
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcap
     libcap_ng
     libconfig
-    systemdLibs
+    systemd
     fuse
     yajl
     libvirt
diff --git a/pkgs/by-name/li/libusbsio/package.nix b/pkgs/by-name/li/libusbsio/package.nix
index 14fa09de3a44..e71ffc72e12e 100644
--- a/pkgs/by-name/li/libusbsio/package.nix
+++ b/pkgs/by-name/li/libusbsio/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   fixDarwinDylibNames,
   libusb1,
-  systemdMinimal,
+  udev,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
 
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    systemdMinimal # libudev
+    udev
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
index 5e1fdfd4a7ce..327bebef5cc3 100644
--- a/pkgs/by-name/li/linux-pam/package.nix
+++ b/pkgs/by-name/li/linux-pam/package.nix
@@ -15,7 +15,7 @@
   nixosTests,
   meson,
   pkg-config,
-  systemdLibs,
+  systemd,
   docbook5,
   libxslt,
   libxml2,
@@ -23,7 +23,7 @@
   findXMLCatalogs,
   docbook_xsl_ns,
   nix-update-script,
-  withLogind ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  withLogind ? lib.meta.availableOn stdenv.hostPlatform systemd,
   withAudit ?
     lib.meta.availableOn stdenv.hostPlatform audit
     # cross-compilation only works from platforms with linux headers
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     audit
   ]
   ++ lib.optionals withLogind [
-    systemdLibs
+    systemd
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/li/linyaps/package.nix b/pkgs/by-name/li/linyaps/package.nix
index 2ef353ecb731..5db035a5a161 100644
--- a/pkgs/by-name/li/linyaps/package.nix
+++ b/pkgs/by-name/li/linyaps/package.nix
@@ -19,7 +19,7 @@
   nlohmann_json,
   openssl,
   ostree,
-  systemdLibs,
+  systemd,
   tl-expected,
   uncrustify,
   xz,
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     ostree
     qt6Packages.qtbase
-    systemdLibs
+    systemd
     tl-expected
     uncrustify
     xz
diff --git a/pkgs/by-name/ma/mako/package.nix b/pkgs/by-name/ma/mako/package.nix
index bdc8c3f4e988..56bac47b9e13 100644
--- a/pkgs/by-name/ma/mako/package.nix
+++ b/pkgs/by-name/ma/mako/package.nix
@@ -6,7 +6,7 @@
   ninja,
   pkg-config,
   scdoc,
-  systemdMinimal,
+  systemd,
   pango,
   cairo,
   gdk-pixbuf,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland-scanner
   ];
   buildInputs = [
-    systemdMinimal
+    systemd
     pango
     cairo
     gdk-pixbuf
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     gappsWrapperArgs+=(
       --prefix PATH : "${
         lib.makeBinPath [
-          systemdMinimal # for busctl
+          systemd # for busctl
           jq
           bash
         ]
diff --git a/pkgs/by-name/mi/miraclecast/package.nix b/pkgs/by-name/mi/miraclecast/package.nix
index a64a7a85fe59..39a3425ccf70 100644
--- a/pkgs/by-name/mi/miraclecast/package.nix
+++ b/pkgs/by-name/mi/miraclecast/package.nix
@@ -12,9 +12,8 @@
   pkg-config,
   readline,
   stdenv,
-  systemdLibs,
+  systemd,
   testers,
-  udev,
   wpa_supplicant,
   relyUdev ? true,
 }:
@@ -52,8 +51,7 @@ stdenv.mkDerivation {
     iproute2
     libtool
     readline
-    systemdLibs
-    udev
+    systemd
     wpa_supplicant
   ];
 
diff --git a/pkgs/by-name/mi/mission-center/package.nix b/pkgs/by-name/mi/mission-center/package.nix
index 73927cfde807..6679a880f792 100644
--- a/pkgs/by-name/mi/mission-center/package.nix
+++ b/pkgs/by-name/mi/mission-center/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchFromGitLab,
   rustPlatform,
-  systemdMinimal,
+  systemd,
   symlinkJoin,
 
   # nativeBuildInputs
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Inject the absolute path to the udevadm binary in magpie's source code
     + ''
       substituteInPlace subprojects/magpie/platform-linux/src/memory.rs \
-        --replace-fail "udevadm" "${lib.getExe' systemdMinimal "udevadm"}"
+        --replace-fail "udevadm" "${lib.getExe' systemd "udevadm"}"
     '';
 
   cargoDeps = symlinkJoin {
diff --git a/pkgs/by-name/mu/musikcube/package.nix b/pkgs/by-name/mu/musikcube/package.nix
index 1b5b833052c3..33677e4139d4 100644
--- a/pkgs/by-name/mu/musikcube/package.nix
+++ b/pkgs/by-name/mu/musikcube/package.nix
@@ -24,8 +24,8 @@
   pulseaudio,
   sndioSupport ? true,
   sndio,
-  systemdLibs,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemd,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
 let
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     portaudio
     taglib
   ]
-  ++ lib.optionals systemdSupport [ systemdLibs ]
+  ++ lib.optionals systemdSupport [ systemd ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     pulseaudio
diff --git a/pkgs/by-name/ne/nemu/package.nix b/pkgs/by-name/ne/nemu/package.nix
index 329754fe2c1b..63004587e871 100644
--- a/pkgs/by-name/ne/nemu/package.nix
+++ b/pkgs/by-name/ne/nemu/package.nix
@@ -21,8 +21,8 @@
   socat,
   sqlite,
   stdenv,
-  systemd,
   tigervnc,
+  udev,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -65,8 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     qemu
     socat
     sqlite
-    systemd # for libudev
     tigervnc
+    udev
   ];
 
   runtimeDependencies = [
diff --git a/pkgs/by-name/ni/nixos-facter/package.nix b/pkgs/by-name/ni/nixos-facter/package.nix
index 9a0379f2fa2a..64109fbbb067 100644
--- a/pkgs/by-name/ni/nixos-facter/package.nix
+++ b/pkgs/by-name/ni/nixos-facter/package.nix
@@ -10,7 +10,7 @@
   makeWrapper,
   nixosTests,
   stdenv,
-  systemdMinimal,
+  systemd,
 }:
 let
   # We are waiting on some changes to be merged upstream: https://github.com/openSUSE/hwinfo/pulls
@@ -52,7 +52,7 @@ buildGoModule (finalAttrs: {
   # nixos-facter calls systemd-detect-virt
   postInstall = ''
     wrapProgram "$out/bin/nixos-facter" \
-        --prefix PATH : "${lib.makeBinPath [ systemdMinimal ]}"
+        --prefix PATH : "${lib.makeBinPath [ systemd ]}"
   '';
 
   ldflags = [
diff --git a/pkgs/by-name/oo/oo7-portal/package.nix b/pkgs/by-name/oo/oo7-portal/package.nix
index 2622e3f9f382..6e5338ae9803 100644
--- a/pkgs/by-name/oo/oo7-portal/package.nix
+++ b/pkgs/by-name/oo/oo7-portal/package.nix
@@ -7,7 +7,7 @@
   rustPlatform,
   rustc,
   stdenv,
-  systemdLibs,
+  systemd,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "oo7-portal";
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    systemdLibs
+    systemd
   ];
 
   meta = {
diff --git a/pkgs/by-name/oo/oo7-server/package.nix b/pkgs/by-name/oo/oo7-server/package.nix
index 4c5cae927acd..da913b918fb8 100644
--- a/pkgs/by-name/oo/oo7-server/package.nix
+++ b/pkgs/by-name/oo/oo7-server/package.nix
@@ -7,7 +7,7 @@
   rustPlatform,
   rustc,
   stdenv,
-  systemdLibs,
+  systemd,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "oo7-server";
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    systemdLibs
+    systemd
   ];
 
   meta = {
diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index c50d7b3bda3c..9dfd4a8962e7 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -9,12 +9,12 @@
   libsodium,
   libtool,
   openssl,
-  systemdMinimal,
+  systemd,
   libxcrypt,
 
   # options
   withModules ? !stdenv.hostPlatform.isStatic,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 
   # passthru
   nixosTests,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsodium
   ]
   ++ lib.optionals withSystemd [
-    systemdMinimal
+    systemd
   ];
 
   preConfigure = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11") ''
diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
index c4d14fe7a137..fabf086d51da 100644
--- a/pkgs/by-name/pc/pcsclite/package.nix
+++ b/pkgs/by-name/pc/pcsclite/package.nix
@@ -10,10 +10,10 @@
   python3,
   dbus,
   polkit,
-  systemdLibs,
+  systemd,
   udev,
   dbusSupport ? stdenv.hostPlatform.isLinux,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   udevSupport ? dbusSupport,
   libusb1,
   testers,
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     python3
   ]
-  ++ lib.optionals systemdSupport [ systemdLibs ]
+  ++ lib.optionals systemdSupport [ systemd ]
   ++ lib.optionals (!systemdSupport && udevSupport) [ udev ]
   ++ lib.optionals dbusSupport [ dbus ]
   ++ lib.optionals polkitSupport [ polkit ]
diff --git a/pkgs/by-name/po/polkit/package.nix b/pkgs/by-name/po/polkit/package.nix
index 31231f32d736..8a1d13812f3d 100644
--- a/pkgs/by-name/po/polkit/package.nix
+++ b/pkgs/by-name/po/polkit/package.nix
@@ -22,8 +22,8 @@
   docbook_xml_dtd_412,
   gtk-doc,
   coreutils,
-  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  systemdMinimal,
+  useSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
   elogind,
   buildPackages,
   withIntrospection ?
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     # On Linux, fall back to elogind when systemd support is off.
-    (if useSystemd then systemdMinimal else elogind)
+    (if useSystemd then systemd else elogind)
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/by-name/pp/ppp/package.nix b/pkgs/by-name/pp/ppp/package.nix
index 547c7ee8f7dd..3108e4870dd9 100644
--- a/pkgs/by-name/pp/ppp/package.nix
+++ b/pkgs/by-name/pp/ppp/package.nix
@@ -11,8 +11,8 @@
   openssl,
   pkg-config,
   stdenv,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
-  systemdMinimal,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
   ]
   ++ lib.optionals withSystemd [
-    systemdMinimal
+    systemd
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/ra/rauc/package.nix b/pkgs/by-name/ra/rauc/package.nix
index ac51d39444d5..b669aa758106 100644
--- a/pkgs/by-name/ra/rauc/package.nix
+++ b/pkgs/by-name/ra/rauc/package.nix
@@ -14,7 +14,7 @@
   ninja,
   util-linux,
   libnl,
-  systemdLibs,
+  systemd,
   nixosTests,
 }:
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     openssl
     util-linux
     libnl
-    systemdLibs
+    systemd
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/re/realmd/package.nix b/pkgs/by-name/re/realmd/package.nix
index 9d49b0197ce8..4b71e8d57a15 100644
--- a/pkgs/by-name/re/realmd/package.nix
+++ b/pkgs/by-name/re/realmd/package.nix
@@ -10,7 +10,7 @@
   polkit,
   samba,
   stdenv,
-  systemdLibs,
+  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     openldap
     polkit
     samba
-    systemdLibs
+    systemd
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index b61ee3d47ba2..e9c64729a110 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -31,7 +31,7 @@
   nixosTests,
   pipewire,
   sndio,
-  systemdLibs,
+  systemd,
   testers,
   validatePkgConfig,
   vulkan-headers,
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optional jackSupport libjack2
     ++ lib.optional libdecorSupport libdecor
-    ++ lib.optional libudevSupport systemdLibs
+    ++ lib.optional libudevSupport systemd
     ++ lib.optional openglSupport libGL
     ++ lib.optional pipewireSupport pipewire
     ++ lib.optional pulseaudioSupport libpulseaudio
diff --git a/pkgs/by-name/se/sedutil/package.nix b/pkgs/by-name/se/sedutil/package.nix
index c348c7dad06a..dc7aba2bd7b0 100644
--- a/pkgs/by-name/se/sedutil/package.nix
+++ b/pkgs/by-name/se/sedutil/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  systemdLibs,
+  systemd,
   libnvme,
 }:
 
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ autoreconfHook ];
 
   buildInputs = [
-    systemdLibs
+    systemd
     libnvme
   ];
 
diff --git a/pkgs/by-name/sf/sftool-gui/package.nix b/pkgs/by-name/sf/sftool-gui/package.nix
index 9ffcca6a8fed..e680c41d9dc2 100644
--- a/pkgs/by-name/sf/sftool-gui/package.nix
+++ b/pkgs/by-name/sf/sftool-gui/package.nix
@@ -6,7 +6,7 @@
   glib-networking,
   nodejs,
   libgudev,
-  systemdLibs,
+  systemd,
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpm,
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     glib-networking # Most Tauri apps need networking
     webkitgtk_4_1
     libgudev
-    systemdLibs
+    systemd
   ];
 
   # Set our Tauri source directory
diff --git a/pkgs/by-name/sf/sftool/package.nix b/pkgs/by-name/sf/sftool/package.nix
index 8433b7aa3010..85dd77be587d 100644
--- a/pkgs/by-name/sf/sftool/package.nix
+++ b/pkgs/by-name/sf/sftool/package.nix
@@ -3,7 +3,7 @@
   pkg-config,
   rustPlatform,
   stdenv,
-  systemdLibs,
+  udev,
   fetchFromGitHub,
   nix-update-script,
 }:
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    systemdLibs # libudev-sys
+    udev
   ];
 
   passthru.updateScript = nix-update-script { };
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index d020f58a6e34..ab2672d5c998 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -46,7 +46,7 @@
   libgbm,
   libwebp,
   # Runtime dependencies:
-  systemdLibs,
+  systemd,
   libnotify,
   libdbusmenu,
   libpulseaudio,
@@ -187,13 +187,13 @@ stdenv.mkDerivation (finalAttrs: {
     nspr
     nss
     pango
-    systemdLibs
+    systemd
     libxcb
     libxshmfence
   ];
 
   runtimeDependencies = [
-    systemdLibs
+    (lib.getLib systemd)
     libappindicator-gtk3
     libnotify
     libdbusmenu
diff --git a/pkgs/by-name/si/sitespeed-io/package.nix b/pkgs/by-name/si/sitespeed-io/package.nix
index 0173b666fdc6..186aa5a2c7c8 100644
--- a/pkgs/by-name/si/sitespeed-io/package.nix
+++ b/pkgs/by-name/si/sitespeed-io/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   buildNpmPackage,
-  systemdLibs,
+  systemd,
   coreutils,
   ffmpeg-headless,
   imagemagick_light,
@@ -44,7 +44,7 @@ buildNpmPackage (finalAttrs: {
   };
 
   buildInputs = [
-    systemdLibs
+    systemd
   ];
 
   dontNpmBuild = true;
diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index c20309345a91..c775e7ac46e5 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -7,7 +7,7 @@
   gnused,
   hostname,
   mailutils,
-  systemdLibs,
+  systemd,
   writeShellScript,
   nix-update,
 }:
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemdLibs) [ systemdLibs ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform systemd) [ systemd ];
   enableParallelBuilding = true;
 
   drivedb = fetchFromGitHub {
diff --git a/pkgs/by-name/sp/speechd/package.nix b/pkgs/by-name/sp/speechd/package.nix
index cb10fc36fa1f..f4eb3ae6a007 100644
--- a/pkgs/by-name/sp/speechd/package.nix
+++ b/pkgs/by-name/sp/speechd/package.nix
@@ -10,7 +10,7 @@
   itstool,
   libtool,
   texinfo,
-  systemdMinimal,
+  systemd,
   util-linux,
   autoreconfHook,
   glib,
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     python
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    systemdMinimal # libsystemd
+    systemd # libsystemd
   ]
   ++ lib.optionals withAlsa [
     alsa-lib
diff --git a/pkgs/by-name/sv/svp/package.nix b/pkgs/by-name/sv/svp/package.nix
index 02ffe3e53ee1..90db5ac1cfe1 100644
--- a/pkgs/by-name/sv/svp/package.nix
+++ b/pkgs/by-name/sv/svp/package.nix
@@ -15,7 +15,7 @@
   libusb1,
   vapoursynth,
   libx11,
-  systemdLibs,
+  systemd,
   openssl,
   p7zip,
 }:
@@ -54,7 +54,7 @@ let
     libusb1
     vapoursynth
     libx11
-    systemdLibs
+    (lib.getLib systemd)
     openssl
   ];
 
diff --git a/pkgs/by-name/sw/swayidle/package.nix b/pkgs/by-name/sw/swayidle/package.nix
index aed9c9432a0a..c37fe96ad7d6 100644
--- a/pkgs/by-name/sw/swayidle/package.nix
+++ b/pkgs/by-name/sw/swayidle/package.nix
@@ -10,8 +10,8 @@
   wayland,
   wayland-protocols,
   runtimeShell,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-protocols
   ]
-  ++ lib.optionals systemdSupport [ systemdLibs ];
+  ++ lib.optionals systemdSupport [ systemd ];
 
   mesonFlags = [
     "-Dman-pages=enabled"
diff --git a/pkgs/by-name/sy/systemd-netlogd/package.nix b/pkgs/by-name/sy/systemd-netlogd/package.nix
index 4f54345f0d52..7d861a885dfc 100644
--- a/pkgs/by-name/sy/systemd-netlogd/package.nix
+++ b/pkgs/by-name/sy/systemd-netlogd/package.nix
@@ -12,7 +12,6 @@
   pkgsCross,
   sphinx,
   systemd,
-  systemdLibs,
   testers,
   opensslSupport ? true,
 }:
@@ -58,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libcap
-    systemdLibs
+    systemd
   ]
   ++ lib.optional opensslSupport openssl;
 
diff --git a/pkgs/by-name/tm/tmux/package.nix b/pkgs/by-name/tm/tmux/package.nix
index 35a49b04d009..3db8367cf2e7 100644
--- a/pkgs/by-name/tm/tmux/package.nix
+++ b/pkgs/by-name/tm/tmux/package.nix
@@ -8,8 +8,8 @@
   ncurses,
   pkg-config,
   runCommand,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  systemdLibs,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
   # broken on i686-linux https://github.com/tmux/tmux/issues/4597
   withUtf8proc ? !(stdenv.hostPlatform.is32bit),
   utf8proc, # gets Unicode updates faster than glibc
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     ncurses
     libevent
   ]
-  ++ lib.optionals withSystemd [ systemdLibs ]
+  ++ lib.optionals withSystemd [ systemd ]
   ++ lib.optionals withUtf8proc [ utf8proc ]
   ++ lib.optionals withUtempter [ libutempter ];
 
diff --git a/pkgs/by-name/ud/udev-block-notify/package.nix b/pkgs/by-name/ud/udev-block-notify/package.nix
index 9578fa83402d..475b6de3ef06 100644
--- a/pkgs/by-name/ud/udev-block-notify/package.nix
+++ b/pkgs/by-name/ud/udev-block-notify/package.nix
@@ -4,7 +4,7 @@
   multimarkdown,
   libnotify,
   udev,
-  systemdLibs,
+  systemd,
   glib,
   pkg-config,
   lib,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libnotify
     udev
-    systemdLibs
+    systemd
     glib
   ];
 
diff --git a/pkgs/by-name/um/umockdev/package.nix b/pkgs/by-name/um/umockdev/package.nix
index 96484e269461..bba1c06f03e6 100644
--- a/pkgs/by-name/um/umockdev/package.nix
+++ b/pkgs/by-name/um/umockdev/package.nix
@@ -14,7 +14,7 @@
   pkg-config,
   python3,
   replaceVars,
-  systemdMinimal,
+  systemd,
   usbutils,
   vala,
   which,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     # umockdev will just work without having to provide it in their test environment
     # $PATH.
     (replaceVars ./substitute-udevadm.patch {
-      udevadm = "${systemdMinimal}/bin/udevadm";
+      udevadm = "${systemd}/bin/udevadm";
     })
   ];
 
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     glib
-    systemdMinimal
+    systemd
     libpcap
   ];
 
diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
index cad1b45a1505..42e77363d1e4 100644
--- a/pkgs/by-name/us/ustreamer/package.nix
+++ b/pkgs/by-name/us/ustreamer/package.nix
@@ -14,7 +14,7 @@
   jansson,
   libopus,
   nixosTests,
-  systemdLibs,
+  systemd,
   which,
   python3Packages,
   withSystemd ? true,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   )
   ++ lib.optionals withSystemd [
-    systemdLibs
+    systemd
   ]
   ++ lib.optionals withJanus [
     janus-gateway
diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
index 0cb22af94bd6..22a604047bd3 100644
--- a/pkgs/by-name/ut/util-linux/package.nix
+++ b/pkgs/by-name/ut/util-linux/package.nix
@@ -19,8 +19,8 @@
   ncurses,
   pamSupport ? lib.meta.availableOn stdenv.hostPlatform pam,
   pam,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  systemdLibs,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
   sqlite,
   nlsSupport ? true,
   translateManpages ? true,
@@ -170,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals pamSupport [ pam ]
   ++ lib.optionals capabilitiesSupport [ libcap_ng ]
   ++ lib.optionals ncursesSupport [ ncurses ]
-  ++ lib.optionals systemdSupport [ systemdLibs ];
+  ++ lib.optionals systemdSupport [ systemd ];
 
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/uu/uutils-procps/package.nix b/pkgs/by-name/uu/uutils-procps/package.nix
index d5291f563ff4..080101c593fd 100644
--- a/pkgs/by-name/uu/uutils-procps/package.nix
+++ b/pkgs/by-name/uu/uutils-procps/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   writableTmpDirAsHomeHook,
-  systemdLibs,
+  systemd,
   nix-update-script,
 }:
 
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  buildInputs = [ systemdLibs ];
+  buildInputs = [ systemd ];
 
   checkFlags = [
     # can't run on sandbox
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index a54b302a4d62..25f39e5c3332 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -50,7 +50,7 @@
   openssl,
   snappy,
   speex,
-  systemdLibs,
+  systemd,
   tslib,
   twolame,
   wavpack,
@@ -146,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     snappy
     speex
     stdenv.cc.cc
-    systemdLibs
+    systemd
     tslib
     twolame
     wavpack
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 595062e3cb95..72077bdfd2a9 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -75,7 +75,7 @@
   speex,
   srt,
   stdenv,
-  systemdLibs,
+  systemd,
   taglib_1,
   unzip,
   wayland,
@@ -191,7 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
     schroedinger
     speex
     srt
-    systemdLibs
+    systemd
     taglib_1
     libxcb-keysyms
     zlib
diff --git a/pkgs/by-name/wa/waybar/package.nix b/pkgs/by-name/wa/waybar/package.nix
index 26088e2653c8..d53ccc07b88b 100644
--- a/pkgs/by-name/wa/waybar/package.nix
+++ b/pkgs/by-name/wa/waybar/package.nix
@@ -35,7 +35,7 @@
   scdoc,
   sndio,
   spdlog,
-  systemdMinimal,
+  systemd,
   udev,
   upower,
   versionCheckHook,
@@ -60,7 +60,7 @@
   rfkillSupport ? true,
   runTests ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
   sndioSupport ? true,
-  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
   traySupport ? true,
   udevSupport ? true,
   upowerSupport ? true,
@@ -145,9 +145,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional nlSupport libnl
   ++ lib.optional pulseSupport libpulseaudio
   ++ lib.optional sndioSupport sndio
-  ++ lib.optional systemdSupport systemdMinimal
   ++ lib.optional traySupport libdbusmenu-gtk3
-  ++ lib.optional udevSupport udev
+  ++ lib.optional (systemdSupport || udevSupport) udev
   ++ lib.optional upowerSupport upower
   ++ lib.optional wireplumberSupport wireplumber
   ++ lib.optional (cavaSupport || pipewireSupport) pipewire
diff --git a/pkgs/by-name/yp/ypbind-mt/package.nix b/pkgs/by-name/yp/ypbind-mt/package.nix
index c52bca61a30f..1e25e28ab301 100644
--- a/pkgs/by-name/yp/ypbind-mt/package.nix
+++ b/pkgs/by-name/yp/ypbind-mt/package.nix
@@ -8,7 +8,7 @@
   libxcrypt,
   pkg-config,
   rpcbind,
-  systemdLibs,
+  systemd,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     libtirpc
     libxcrypt
     rpcbind
-    systemdLibs
+    systemd
   ];
 
   meta = {
diff --git a/pkgs/by-name/zi/zigbee2mqtt/package.nix b/pkgs/by-name/zi/zigbee2mqtt/package.nix
index fbe8c8d97871..dd9d5951bab9 100644
--- a/pkgs/by-name/zi/zigbee2mqtt/package.nix
+++ b/pkgs/by-name/zi/zigbee2mqtt/package.nix
@@ -7,10 +7,10 @@
   pnpm_9,
   fetchPnpmDeps,
   pnpmConfigHook,
-  systemdMinimal,
+  systemd,
   nixosTests,
   nix-update-script,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "zigbee2mqtt";
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = lib.optionals withSystemd [
-    systemdMinimal
+    systemd
   ];
 
   buildPhase = ''
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index d1891d56fabf..1feae73ad6a1 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -25,7 +25,7 @@ let
       libargon2,
       libxml2,
       pcre2,
-      systemdLibs,
+      systemd,
       system-sendmail,
       valgrind,
       xcbuild,
@@ -61,7 +61,7 @@ let
       ipv6Support ? true,
       zendSignalsSupport ? true,
       zendMaxExecutionTimersSupport ? false,
-      systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
+      systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
       valgrindSupport ?
         !stdenv.hostPlatform.isDarwin && lib.meta.availableOn stdenv.hostPlatform valgrind,
       ztsSupport ? apxs2Support,
@@ -254,7 +254,7 @@ let
             # Misc deps
             ++ lib.optional apxs2Support apacheHttpd
             ++ lib.optional argon2Support libargon2
-            ++ lib.optional systemdSupport systemdLibs
+            ++ lib.optional systemdSupport systemd
             ++ lib.optional valgrindSupport valgrind;
 
           CXXFLAGS = lib.optionalString stdenv.cc.isClang "-std=c++11";
diff --git a/pkgs/development/libraries/sdbus-cpp/default.nix b/pkgs/development/libraries/sdbus-cpp/default.nix
index 5c1bb3a1e9eb..b7fb087be66e 100644
--- a/pkgs/development/libraries/sdbus-cpp/default.nix
+++ b/pkgs/development/libraries/sdbus-cpp/default.nix
@@ -5,7 +5,7 @@
   cmake,
   expat,
   pkg-config,
-  systemdLibs,
+  systemd,
 }:
 let
   generic =
@@ -31,7 +31,7 @@ let
 
       buildInputs = [
         expat
-        systemdLibs
+        systemd
       ];
 
       cmakeFlags = [
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index 3b56d3c9bc39..47a3ccf5378f 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -63,7 +63,7 @@
   bubblewrap,
   libseccomp,
   libbacktrace,
-  systemdLibs,
+  systemd,
   xdg-dbus-proxy,
   replaceVars,
   glib,
@@ -72,7 +72,7 @@
   enableGeoLocation ? true,
   enableExperimental ? false,
   withLibsecret ? true,
-  systemdSupport ? lib.meta.availableOn clangStdenv.hostPlatform systemdLibs,
+  systemdSupport ? lib.meta.availableOn clangStdenv.hostPlatform systemd,
   testers,
   fetchpatch,
 }:
@@ -189,7 +189,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libx11
   ]
   ++ lib.optionals systemdSupport [
-    systemdLibs
+    systemd
   ]
   ++ lib.optionals enableGeoLocation [
     geoclue2
diff --git a/pkgs/development/libraries/xdg-desktop-portal/default.nix b/pkgs/development/libraries/xdg-desktop-portal/default.nix
index 915ad886485c..73eb854ec89a 100644
--- a/pkgs/development/libraries/xdg-desktop-portal/default.nix
+++ b/pkgs/development/libraries/xdg-desktop-portal/default.nix
@@ -5,7 +5,7 @@
   fuse3,
   bubblewrap,
   docutils,
-  systemdMinimal,
+  systemd,
   geoclue2,
   glib,
   gsettings-desktop-schemas,
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     geoclue2
   ]
   ++ lib.optionals enableSystemd [
-    systemdMinimal # libsystemd
+    systemd
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/ocaml-modules/systemd/default.nix b/pkgs/development/ocaml-modules/systemd/default.nix
index ce6410a282bd..04bff06923fc 100644
--- a/pkgs/development/ocaml-modules/systemd/default.nix
+++ b/pkgs/development/ocaml-modules/systemd/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildDunePackage,
   fetchFromGitHub,
-  systemdLibs,
+  pkgs,
 }:
 buildDunePackage {
   pname = "systemd";
@@ -14,7 +14,7 @@ buildDunePackage {
     hash = "sha256-/FV+mFhuB3mEZv34XZrA4gO6+QIYssXqurnvkNBTJ2o=";
   };
   minimalOCamlVersion = "4.06";
-  propagatedBuildInputs = [ systemdLibs ];
+  propagatedBuildInputs = [ pkgs.systemd ];
   meta = {
     platforms = lib.platforms.linux;
     description = "OCaml module for native access to the systemd facilities";
diff --git a/pkgs/development/web/playwright/webkit.nix b/pkgs/development/web/playwright/webkit.nix
index f818618295d4..63d2e5b4c4c9 100644
--- a/pkgs/development/web/playwright/webkit.nix
+++ b/pkgs/development/web/playwright/webkit.nix
@@ -42,7 +42,7 @@
   libxslt,
   libgbm,
   sqlite,
-  systemdLibs,
+  systemd,
   wayland-scanner,
   woff2,
   zlib,
@@ -184,7 +184,7 @@ let
       libxslt
       libgbm
       sqlite
-      systemdLibs
+      systemd
       wayland-scanner
       woff2.lib
       libxkbcommon
diff --git a/pkgs/kde/gear/kpmcore/default.nix b/pkgs/kde/gear/kpmcore/default.nix
index 2cbb77920608..1bdad270355a 100644
--- a/pkgs/kde/gear/kpmcore/default.nix
+++ b/pkgs/kde/gear/kpmcore/default.nix
@@ -7,7 +7,7 @@
   lvm2,
   mdadm,
   smartmontools,
-  systemdMinimal,
+  systemd,
   util-linux,
   bcachefs-tools,
   btrfs-progs,
@@ -30,7 +30,7 @@ let
     lvm2
     mdadm
     smartmontools
-    systemdMinimal
+    systemd
     util-linux
 
     bcachefs-tools
diff --git a/pkgs/misc/logging/beats/7.x.nix b/pkgs/misc/logging/beats/7.x.nix
index dc214f05e617..de9f6cda0515 100644
--- a/pkgs/misc/logging/beats/7.x.nix
+++ b/pkgs/misc/logging/beats/7.x.nix
@@ -51,7 +51,7 @@ rec {
     buildInputs = [ systemd ];
     tags = [ "withjournald" ];
     postFixup = ''
-      patchelf --set-rpath ${lib.makeLibraryPath [ (lib.getLib systemd) ]} "$out/bin/filebeat"
+      patchelf --set-rpath ${lib.makeLibraryPath [ systemd ]} "$out/bin/filebeat"
     '';
   };
   heartbeat7 = beat "heartbeat" {
diff --git a/pkgs/os-specific/linux/procps-ng/default.nix b/pkgs/os-specific/linux/procps-ng/default.nix
index 921107506fb9..885e73ef9612 100644
--- a/pkgs/os-specific/linux/procps-ng/default.nix
+++ b/pkgs/os-specific/linux/procps-ng/default.nix
@@ -9,8 +9,8 @@
 
   # `ps` with systemd support is able to properly report different
   # attributes like unit name, so we want to have it on linux.
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-  systemdLibs,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+  systemd,
 
   # procps is mostly Linux-only. Most commands require a running Linux
   # system (or very similar like that found in Cygwin). The one
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-Z76m+8OkKlNaAjDJ6JHl3ftNnTlCLUZWWimQ0azhUhY=";
   };
 
-  buildInputs = [ ncurses ] ++ lib.optionals withSystemd [ systemdLibs ];
+  buildInputs = [ ncurses ] ++ lib.optionals withSystemd [ systemd ];
   nativeBuildInputs = [
     pkg-config
     autoreconfHook
diff --git a/pkgs/servers/dns/nsd/default.nix b/pkgs/servers/dns/nsd/default.nix
index e0cbb46ff7e4..89ffe90a191f 100644
--- a/pkgs/servers/dns/nsd/default.nix
+++ b/pkgs/servers/dns/nsd/default.nix
@@ -5,7 +5,7 @@
   libevent,
   openssl,
   pkg-config,
-  systemdMinimal,
+  systemd,
   nixosTests,
   bind8Stats ? false,
   checking ? false,
@@ -18,7 +18,7 @@
   rootServer ? false,
   rrtypes ? false,
   zoneStats ? false,
-  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemdMinimal,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
   configFile ? "/etc/nsd/nsd.conf",
 }:
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     openssl
   ]
   ++ lib.optionals withSystemd [
-    systemdMinimal
+    systemd
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/servers/monitoring/prometheus/postfix-exporter.nix b/pkgs/servers/monitoring/prometheus/postfix-exporter.nix
index 1ed957e1bd3f..40eecf4df65b 100644
--- a/pkgs/servers/monitoring/prometheus/postfix-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/postfix-exporter.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   makeWrapper,
   nixosTests,
-  systemdLibs,
+  systemd,
   withSystemdSupport ? true,
 }:
 
@@ -27,12 +27,12 @@ buildGoModule rec {
   ];
 
   nativeBuildInputs = lib.optionals withSystemdSupport [ makeWrapper ];
-  buildInputs = lib.optionals withSystemdSupport [ systemdLibs ];
+  buildInputs = lib.optionals withSystemdSupport [ systemd ];
   tags = lib.optionals (!withSystemdSupport) "nosystemd";
 
   postInstall = lib.optionals withSystemdSupport ''
     wrapProgram $out/bin/postfix_exporter \
-      --prefix LD_LIBRARY_PATH : "${lib.getLib systemdLibs}/lib"
+      --prefix LD_LIBRARY_PATH : "${lib.getLib systemd}/lib"
   '';
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) postfix; };
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 870b7b26b08e..f0cbfee02531 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -148,8 +148,8 @@ let
       libselinux,
 
       # Systemd
-      systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemdLibs,
-      systemdLibs,
+      systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
+      systemd,
 
       # Uring
       uringSupport ? lib.versionAtLeast version "18" && lib.meta.availableOn stdenv.hostPlatform liburing,
@@ -286,7 +286,7 @@ let
       ++ lib.optionals jitSupport [ llvmPackages.llvm ]
       ++ lib.optionals lz4Enabled [ lz4 ]
       ++ lib.optionals zstdEnabled [ zstd ]
-      ++ lib.optionals systemdSupport [ systemdLibs ]
+      ++ lib.optionals systemdSupport [ systemd ]
       ++ lib.optionals uringSupport [ liburing ]
       ++ lib.optionals curlSupport [ curl ]
       ++ lib.optionals numaSupport [ numactl ]
diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
index 4819d8953ad9..9f2b1a3dcc76 100644
--- a/pkgs/tools/networking/dd-agent/datadog-agent.nix
+++ b/pkgs/tools/networking/dd-agent/datadog-agent.nix
@@ -114,7 +114,7 @@ buildGoModule rec {
       --set PYTHONPATH "$out/${python.sitePackages}"''
   + lib.optionalString withSystemd " --prefix LD_LIBRARY_PATH : ${
      lib.makeLibraryPath [
-       (lib.getLib systemd)
+       systemd
        rtloader
      ]
    }";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b49177670c02..acdb8ac7b817 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9185,6 +9185,11 @@ with pkgs;
 
   libsysprof-capture = callPackage ../development/tools/profiling/sysprof/capture.nix { };
 
+  # Which Systemd Package Should I Take as a Dependency?
+  #
+  # * If you are a dependency of systemd, and you need to use systemd binaries: systemdMinimal
+  # * If all you need is libudev, and you want to use it on not-Linux: udev
+  # * Otherwise: systemd
   systemd = callPackage ../os-specific/linux/systemd {
     # break some cyclic dependencies
     util-linux = util-linuxMinimal;
@@ -9253,7 +9258,7 @@ with pkgs;
     withUkify = true;
   };
 
-  udev = if lib.meta.availableOn stdenv.hostPlatform systemdLibs then systemdLibs else libudev-zero;
+  udev = if lib.meta.availableOn stdenv.hostPlatform systemd then systemd.lib else libudev-zero;
 
   sysvtools = sysvinit.override {
     withoutInitTools = true;
