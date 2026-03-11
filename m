From: "Naitrate" <git@naitrate.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] xencelabs: init at 1.3.4-26
Date: Wed, 11 Mar 2026 01:16:23 +0000
Message-ID: <498693.patch.ad846623c6b5@nixpkgs.nixlore.dev>
In-Reply-To: <498693@nixpkgs.nixlore.dev>
References: <498693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498693/commits/ad846623c6b59939396c82a434ca3f4c17767457
X-GitHub-Login: Naitrate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/xencelabs.nix  |  44 +++++++++
 pkgs/by-name/xe/xencelabs/package.nix | 134 ++++++++++++++++++++++++++
 2 files changed, 178 insertions(+)
 create mode 100644 nixos/modules/hardware/xencelabs.nix
 create mode 100644 pkgs/by-name/xe/xencelabs/package.nix

diff --git a/nixos/modules/hardware/xencelabs.nix b/nixos/modules/hardware/xencelabs.nix
new file mode 100644
index 000000000000..78e79e524ddc
--- /dev/null
+++ b/nixos/modules/hardware/xencelabs.nix
@@ -0,0 +1,44 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.hardware.xencelabs;
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    naitrate
+  ];
+
+  options = {
+    hardware.xencelabs = {
+      enable = lib.mkOption {
+        default = false;
+        type = lib.types.bool;
+        description = ''
+          Enable Xencelabs hardware udev rules, and service.
+        '';
+      };
+      package = lib.mkPackageOption pkgs "xencelabs" { };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    services.udev.packages = [ cfg.package ];
+
+    systemd.services.xencelabs = lib.mkIf cfg.enable {
+      description = "Xencelabs Multi-User Service";
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "chmod 777 /tmp/qtsingleapp-Xencel-fb8d-lockfile";
+        Restart = "on-failure";
+      };
+    };
+  };
+}
diff --git a/pkgs/by-name/xe/xencelabs/package.nix b/pkgs/by-name/xe/xencelabs/package.nix
new file mode 100644
index 000000000000..c45d9e39f766
--- /dev/null
+++ b/pkgs/by-name/xe/xencelabs/package.nix
@@ -0,0 +1,134 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  autoPatchelfHook,
+  makeBinaryWrapper,
+  libusb1,
+  libx11,
+  libxtst,
+  libxrandr,
+  xkeyboard-config,
+  libGL,
+  qt5,
+}:
+stdenv.mkDerivation rec {
+  pname = "xencelabs";
+  version = "1.3.4-26";
+
+  src = fetchzip {
+    url = "https://download01.xencelabs.com/file/20241225/Xencelabslinux_${version}.zip";
+    sha256 = "sha256-FSxR7SekHqvvRXkNMcSpGumw8TTnRWGPP/N/rya1VOk=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    libusb1
+    libx11
+    libxtst
+    libxrandr
+    xkeyboard-config
+    libGL
+    qt5.qtbase
+    qt5.qtsvg
+  ];
+
+  dontWrapQtApps = true;
+  stripRoot = true;
+
+  installPhase = ''
+        runHook preInstall
+
+        # unpack inner tarball from .zip archive.
+        tar -xzf xencelabs-${version}.tar.gz
+
+        mkdir -p $out/lib $out/bin $out/share
+
+        # Copy application files.
+        cp -r xencelabs-${version}/App/usr/lib/xencelabs $out/lib/
+        cp -r xencelabs-${version}/App/usr/share/* $out/share/
+
+        # Copy udev rules (NixOS handles linking to /etc automatically)
+        mkdir -p $out/lib/udev/rules.d
+        cp xencelabs-${version}/App/lib/udev/rules.d/10-xencelabs.rules $out/lib/udev/rules.d/
+
+        # Create a modified start.sh script that fixes missing device configs.
+        cat > $out/lib/xencelabs/start.sh <<'EOF'
+    #!/usr/bin/env bash
+    pkill xence 2>/dev/null || true
+
+    appname=xencelabs
+    dirname=$(dirname "$0")
+    export LD_LIBRARY_PATH="$dirname/lib"
+
+    USER_CONFIG="$HOME/.local/share/xencelabs"
+    if [ ! -d "$USER_CONFIG" ]; then
+        mkdir -p "$USER_CONFIG"
+        cp -r "$dirname/config/." "$USER_CONFIG/"
+    fi
+    # Set the proper permissions for the config files regardless of if they were just created or not.
+    setfacl -Rb "$USER_CONFIG"
+    chown -R "$(id -u)":"$(id -g)" "$USER_CONFIG"
+    find "$USER_CONFIG" -type d -exec chmod 755 {} +
+    find "$USER_CONFIG" -type f -exec chmod 644 {} +
+
+    lockfile="/tmp/qtsingleapp-Xencel-fb8d-lockfile"
+    touch "$lockfile"
+    chmod 777 "$lockfile"
+
+    exec "$dirname/$appname" "$@"
+    EOF
+
+        # Set start script as executable.
+        chmod +x $out/lib/xencelabs/start.sh
+
+        # Fix desktop file to point to the proper directory rather than /lib.
+        desktopFile="$out/share/applications/xencelabs.desktop"
+        substituteInPlace "$desktopFile" \
+          --replace-fail "/usr/lib/xencelabs/start.sh" "$out/bin/xencelabs" \
+          --replace-fail "/usr/share/icons/xencelabs.png" "$out/share/icons/xencelabs.png"
+
+        # Set the main binary executable.
+        chmod +x $out/lib/xencelabs/xencelabs
+
+        # Copy and modify the systemd service file.
+        mkdir -p $out/lib/systemd/system
+        cp xencelabs-${version}/App/etc/systemd/system/xencelabs.service $out/lib/systemd/system/
+        substituteInPlace $out/lib/systemd/system/xencelabs.service \
+          --replace-fail "/usr/lib/xencelabs/restar.sh" "$out/lib/xencelabs/restar.sh"
+
+        # Copy and modify the restart script, but with the proper start for a Nix script.
+        cp xencelabs-${version}/App/usr/lib/xencelabs/restar.sh $out/lib/xencelabs/restar.sh
+        substituteInPlace $out/lib/xencelabs/restar.sh \
+          --replace-fail "#!/bin/sh" "#!/usr/bin/env sh"
+        substituteInPlace $out/lib/xencelabs/restar.sh \
+          --replace-fail "sudo chmod" "chmod"
+        chmod +x $out/lib/xencelabs/restar.sh
+
+        runHook postInstall
+  '';
+
+  postInstall = ''
+    makeBinaryWrapper \
+      "$out/lib/xencelabs/start.sh" \
+      "$out/bin/xencelabs" \
+      --set LD_LIBRARY_PATH "$out/lib/xencelabs/lib" \
+      --set QT_PLUGIN_PATH "$out/lib/xencelabs/platforms" \
+      --set XDG_DATA_DIRS "$out/share" \
+      --set QT_XKB_CONFIG_ROOT "${xkeyboard-config}/share/X11/xkb"
+  '';
+
+  meta = with lib; {
+    description = "Xencelabs tablet driver and control application";
+    homepage = "https://www.xencelabs.com/us/support/download-drivers";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [
+      naitrate
+    ];
+  };
+}
