From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] realvnc-rvncconnect: init at 8.1.0
Date: Sun, 10 Aug 2025 00:00:04 +0000
Message-ID: <432394.patch.8aeae9d3bd9c@nixpkgs.nixlore.dev>
In-Reply-To: <432394@nixpkgs.nixlore.dev>
References: <432394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432394/commits/8aeae9d3bd9c725abaa9399531275c224b43321f
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../modules/programs/realvnc-rvncconnect.nix  | 52 ++++++++++
 nixos/tests/realvnc-rvncconnect.nix           | 22 +++++
 .../re/realvnc-rvncconnect/package.nix        | 94 +++++++++++++++++++
 4 files changed, 169 insertions(+)
 create mode 100644 nixos/modules/programs/realvnc-rvncconnect.nix
 create mode 100644 nixos/tests/realvnc-rvncconnect.nix
 create mode 100644 pkgs/by-name/re/realvnc-rvncconnect/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 77e96c2d85a8..aa09de9483e2 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -295,6 +295,7 @@
   ./programs/qgroundcontrol.nix
   ./programs/qt5ct.nix
   ./programs/quark-goldleaf.nix
+  ./programs/realvnc-rvncconnect.nix
   ./programs/regreet.nix
   ./programs/rog-control-center.nix
   ./programs/rush.nix
diff --git a/nixos/modules/programs/realvnc-rvncconnect.nix b/nixos/modules/programs/realvnc-rvncconnect.nix
new file mode 100644
index 000000000000..562de3e9266a
--- /dev/null
+++ b/nixos/modules/programs/realvnc-rvncconnect.nix
@@ -0,0 +1,52 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+
+let
+  cfg = config.programs.realvnc-rvncconnect;
+in
+{
+  options.programs.realvnc-rvncconnect = {
+    enable = lib.mkEnableOption "RealVNC Connect server functionality";
+
+    package = lib.mkPackageOption pkgs "realvnc-rvncconnect" { };
+
+    openFirewall = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = "Whether to open the firewall ports for RealVNC Connect.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    networking.firewall = lib.mkIf cfg.openFirewall {
+      allowedTCPPorts = [ 5900 ];
+      allowedUDPPorts = [ 5900 ];
+    };
+
+    security.pam.services.rvncconnect = { };
+
+    systemd.services.rvncserver-x11-serviced = {
+      description = "RealVNC Connect service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${cfg.package}/lib/rvncconnect/rvncserver-x11-serviced -fg";
+        Restart = "on-failure";
+        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+        KillMode = "process";
+      };
+      path = with pkgs; [
+        sudo
+        xorg.xrandr
+      ];
+    };
+
+    environment.systemPackages = [ cfg.package ];
+  };
+
+  meta.maintainers = pkgs.realvnc-rvncconnect.meta.maintainers;
+}
diff --git a/nixos/tests/realvnc-rvncconnect.nix b/nixos/tests/realvnc-rvncconnect.nix
new file mode 100644
index 000000000000..6f84b02cc947
--- /dev/null
+++ b/nixos/tests/realvnc-rvncconnect.nix
@@ -0,0 +1,22 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "realvnc-rvncconnect";
+  meta.maintainers = pkgs.realvnc-rvncconnect.meta.maintainers;
+
+  nodes.machine =
+    { ... }:
+    {
+      programs.realvnc-rvncconnect = {
+        enable = true;
+        openFirewall = true;
+      };
+    };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("rvncserver-x11-serviced.service")
+    machine.succeed("systemctl status rvncserver-x11-serviced.service")
+    machine.succeed("rvncconnect -help")
+  '';
+}
diff --git a/pkgs/by-name/re/realvnc-rvncconnect/package.nix b/pkgs/by-name/re/realvnc-rvncconnect/package.nix
new file mode 100644
index 000000000000..e6614678a8b2
--- /dev/null
+++ b/pkgs/by-name/re/realvnc-rvncconnect/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  makeDesktopItem,
+  copyDesktopItems,
+  autoPatchelfHook,
+  makeWrapper,
+
+  gtk3,
+  pango,
+  at-spi2-atk,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  libepoxy,
+  fontconfig,
+  xorg,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "realvnc-rvncconnect";
+  version = "8.1.0";
+
+  src = fetchurl {
+    url = "https://downloads.realvnc.com/download/file/realvnc-connect/RealVNC-Connect-${finalAttrs.version}-Linux-x64.deb";
+    hash = "sha256-H/A8dNBKxXcnoneGbGP2HiLgi4TbEoX9Dkt232jtjNw=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildInputs = [
+    gtk3
+    pango
+    at-spi2-atk
+    cairo
+    gdk-pixbuf
+    glib
+    libepoxy
+    fontconfig
+    xorg.libXtst
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+    cp -r usr/share/{icons,doc} $out/share
+
+    phome=$out/lib/rvncconnect
+    mkdir -p $phome
+    cp -r usr/lib/rvncconnect/* $phome
+
+    makeWrapper $phome/rvncconnect $out/bin/rvncconnect
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "com.realvnc.rvncconnect";
+      desktopName = "RealVNC Connect";
+      comment = "Connect to other computers running RealVNC Connect";
+      exec = "rvncconnect";
+      icon = "com.realvnc.rvncconnect";
+      categories = [
+        "Network"
+        "RemoteAccess"
+      ];
+    })
+    (makeDesktopItem {
+      name = "com.realvnc.rvncconnect.connect.uri";
+      desktopName = "RealVNC Connect URL Handler";
+      exec = "rvncconnect -uri %u";
+      mimeTypes = [ "x-scheme-handler/com.realvnc.vncviewer.connect" ];
+      noDisplay = true;
+    })
+  ];
+
+  meta = {
+    description = "Remote desktop software by RealVNC";
+    homepage = "https://www.realvnc.com/en/connect";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "rvncconnect";
+  };
+})
