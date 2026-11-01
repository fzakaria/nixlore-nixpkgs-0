From: "Mike cm" <mikecmcleod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/piavpn: init
Date: Sun, 01 Nov 2026 11:15:47 +0000
Message-ID: <581711.patch.290102690276@nixpkgs.nixlore.dev>
In-Reply-To: <581711@nixpkgs.nixlore.dev>
References: <581711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581711/commits/290102690276babeb8f1b6d345dfa258edc48b01
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                |   1 +
 nixos/modules/services/networking/piavpn.nix |  66 +++++++++++
 pkgs/by-name/pi/piavpn/package.nix           | 114 +++++++++++++++++++
 3 files changed, 181 insertions(+)
 create mode 100644 nixos/modules/services/networking/piavpn.nix
 create mode 100644 pkgs/by-name/pi/piavpn/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 9c63050bf20a..f6907223ae78 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1412,6 +1412,7 @@
   ./services/networking/pangolin.nix
   ./services/networking/pdns-recursor.nix
   ./services/networking/pdnsd.nix
+  ./services/networking/piavpn.nix
   ./services/networking/picosnitch.nix
   ./services/networking/pihole-ftl.nix
   ./services/networking/pixiecore.nix
diff --git a/nixos/modules/services/networking/piavpn.nix b/nixos/modules/services/networking/piavpn.nix
new file mode 100644
index 000000000000..7cd9143ad6c4
--- /dev/null
+++ b/nixos/modules/services/networking/piavpn.nix
@@ -0,0 +1,66 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.piavpn;
+  piaPackage = pkgs.piavpn;
+in
+{
+  options.services.piavpn.enable = lib.mkEnableOption "Private Internet Access VPN";
+
+  config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.rules = [
+      "d /var/lib/piavpn 0755 root root -"
+      "d /var/lib/piavpn/var 0755 root root -"
+      "d /opt/piavpn 0755 root root -"
+
+      "L+ /opt/piavpn/bin - - - - ${piaPackage}/opt/piavpn/bin"
+      "L+ /opt/piavpn/lib - - - - ${piaPackage}/opt/piavpn/lib"
+      "L+ /opt/piavpn/plugins - - - - ${piaPackage}/opt/piavpn/plugins"
+      "L+ /opt/piavpn/qml - - - - ${piaPackage}/opt/piavpn/qml"
+      "L+ /opt/piavpn/share - - - - ${piaPackage}/opt/piavpn/share"
+
+      "L+ /opt/piavpn/var - - - - /var/lib/piavpn/var"
+    ];
+    users.groups = {
+      piavpn = { };
+      piahnsd = { };
+    };
+
+    systemd.services.piavpn = {
+      description = "Private Internet Access daemon";
+      wantedBy = [ "multi-user.target" ];
+      requires = [ "systemd-tmpfiles-setup.service" ];
+      after = [
+        "network.target"
+        "systemd-tmpfiles-setup.service"
+      ];
+
+      path = [
+        pkgs.e2fsprogs
+        pkgs.gawk
+        pkgs.iproute2
+        pkgs.iptables
+        pkgs.openresolv
+      ];
+
+      environment = {
+        LD_LIBRARY_PATH = "${piaPackage}/opt/piavpn/lib";
+      };
+
+      serviceConfig = {
+        ExecStart = "${piaPackage}/opt/piavpn/bin/pia-daemon";
+        Restart = "always";
+        # PIA internal commands use /bin/bash
+        BindReadOnlyPaths = [
+          "${pkgs.bashInteractive}/bin/bash:/bin/bash"
+        ];
+      };
+    };
+  };
+  meta.maintainers = with lib.maintainers; [ mikecm ];
+}
diff --git a/pkgs/by-name/pi/piavpn/package.nix b/pkgs/by-name/pi/piavpn/package.nix
new file mode 100644
index 000000000000..14b7e6df05e5
--- /dev/null
+++ b/pkgs/by-name/pi/piavpn/package.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  libcap_ng,
+  libnsl,
+  stdenv,
+  libxkbcommon,
+  libglvnd,
+  qt6,
+  systemd,
+  openresolv,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "piavpn";
+  version = "3.8.0-08539";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://installers.privateinternetaccess.com/download/pia-linux-3.8-08539.run";
+    hash = "sha256-o88uK1DSlpO6WPCuIy5SxXhfAkSlbm7QBbaEsYdnOZ8=";
+  };
+
+  dontUnpack = true;
+
+  dontWrapQtApps = true;
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  preFixup = ''
+    addAutoPatchelfSearchPath \
+      ${libxkbcommon}/lib \
+      ${libglvnd}/lib \
+      ${qt6.qtsvg}/lib \
+      ${qt6.qtvirtualkeyboard}/lib
+  '';
+
+  buildInputs = [
+    libcap_ng
+    libnsl
+    stdenv.cc.cc.lib
+    libxkbcommon
+    libglvnd
+    qt6.qtsvg
+    qt6.qtvirtualkeyboard
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/opt/piavpn" "$out/bin"
+
+    sh "$src" \
+      --noexec \
+      --keep \
+      --nochown \
+      --target "$TMPDIR/pia-extract"
+
+    cp -a "$TMPDIR/pia-extract/piafiles/." "$out/opt/piavpn/"
+
+    substituteInPlace "$out/opt/piavpn/bin/openvpn-updown.sh" \
+      --replace-fail "/usr/bin/busctl" "${systemd}/bin/busctl"
+
+    substituteInPlace "$out/opt/piavpn/bin/openvpn-updown.sh" \
+      --replace-fail 'echo "Applying nameservers by overwriting resolv.conf..."' \
+      'dns_error "No supported NixOS DNS integration is configured"'
+
+    substituteInPlace "$out/opt/piavpn/bin/openvpn-updown.sh" \
+      --replace-fail \
+        'elif [ $(realpath /etc/resolv.conf) = $resolvconf_link_path ] && hash resolvconf 2> /dev/null; then' \
+        'elif hash resolvconf 2> /dev/null; then'
+
+    substituteInPlace "$out/opt/piavpn/bin/openvpn-updown.sh" \
+      --replace-fail \
+        'elif  [ $(realpath /etc/resolv.conf) = $resolvconf_link_path ] && hash resolvconf 2>/dev/null; then' \
+        'elif hash resolvconf 2>/dev/null; then'
+
+      sed -i '/^for (( i=1 ; ; i++ )); do$/i export PATH="${openresolv}/bin:$PATH"' \
+        "$out/opt/piavpn/bin/openvpn-updown.sh"
+
+    rm -rf \
+      "$out/opt/piavpn/qml/QtQml/StateMachine" \
+      "$out/opt/piavpn/qml/Qt/labs/lottieqt" \
+      "$out/opt/piavpn/qml/QtQuick/Timeline" \
+      "$out/opt/piavpn/qml/QtQuick/Scene3D" \
+      "$out/opt/piavpn/qml/QtQuick/Scene2D"
+
+    for program in pia-client pia-daemon piactl pia-support-tool; do
+      if [ -x "$out/opt/piavpn/bin/$program" ]; then
+        ln -s "$out/opt/piavpn/bin/$program" "$out/bin/$program"
+      fi
+    done
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Private Internet Access VPN client";
+    homepage = "https://www.privateinternetaccess.com/";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [
+      mikecm
+    ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "piactl";
+  };
+}
