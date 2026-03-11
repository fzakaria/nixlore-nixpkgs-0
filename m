From: "FazalAAli" <fazal.ali.contact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] surfshark: init package and NixOS module
Date: Wed, 11 Mar 2026 00:14:22 +0000
Message-ID: <498676.patch.c63a0a67b128@nixpkgs.nixlore.dev>
In-Reply-To: <498676@nixpkgs.nixlore.dev>
References: <498676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498676/commits/c63a0a67b128905966709a65db6bb81374b86861
X-GitHub-Login: FazalAAli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../modules/services/networking/surfshark.nix |  44 +++++
 pkgs/by-name/su/surfshark/package.nix         | 160 ++++++++++++++++++
 3 files changed, 205 insertions(+)
 create mode 100644 nixos/modules/services/networking/surfshark.nix
 create mode 100644 pkgs/by-name/su/surfshark/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f79839fbbb8c..5c3a903d03c3 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1397,6 +1397,7 @@
   ./services/networking/sunshine.nix
   ./services/networking/supplicant.nix
   ./services/networking/supybot.nix
+  ./services/networking/surfshark.nix
   ./services/networking/suricata/default.nix
   ./services/networking/syncplay.nix
   ./services/networking/syncthing-relay.nix
diff --git a/nixos/modules/services/networking/surfshark.nix b/nixos/modules/services/networking/surfshark.nix
new file mode 100644
index 000000000000..f201da7be2be
--- /dev/null
+++ b/nixos/modules/services/networking/surfshark.nix
@@ -0,0 +1,44 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.surfshark;
+in
+{
+  options.services.surfshark = {
+    enable = lib.mkEnableOption "Surfshark VPN client";
+    package = lib.mkPackageOption pkgs "surfshark" { };
+  };
+
+  config = lib.mkIf cfg.enable {
+    environment.systemPackages = [ cfg.package ];
+
+    # Install the systemd units shipped inside the package
+    systemd.packages = [ cfg.package ];
+
+    # surfsharkd2 — system daemon (manages VPN tunnels via openvpn/wireguard)
+    systemd.services.surfsharkd2 = {
+      wantedBy = [ "multi-user.target" ];
+      path = with pkgs; [
+        coreutils
+        procps
+        which
+        iputils
+      ];
+    };
+
+    # surfsharkd — per-user daemon (IPC bridge between GUI and system daemon)
+    systemd.user.services.surfsharkd = {
+      wantedBy = [ "default.target" ];
+      environment = {
+        # Required by the GJS daemon to import the NetworkManager typelib
+        GI_TYPELIB_PATH = "${pkgs.networkmanager}/lib/girepository-1.0";
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ FazalAAli ];
+}
diff --git a/pkgs/by-name/su/surfshark/package.nix b/pkgs/by-name/su/surfshark/package.nix
new file mode 100644
index 000000000000..710b8c98bf2e
--- /dev/null
+++ b/pkgs/by-name/su/surfshark/package.nix
@@ -0,0 +1,160 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  makeBinaryWrapper,
+  dpkg,
+  gjs,
+  glib,
+  nss,
+  nspr,
+  at-spi2-atk,
+  cups,
+  libdrm,
+  gtk3,
+  pango,
+  cairo,
+  libgbm,
+  expat,
+  libxkbcommon,
+  alsa-lib,
+  libnotify,
+  mesa,
+  vulkan-loader,
+  systemd,
+  coreutils,
+  procps,
+  which,
+  iputils,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libxtst,
+}:
+let
+  xorgDeps = [
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxtst
+  ];
+
+  deps = [
+    glib
+    nss
+    nspr
+    at-spi2-atk
+    cups
+    libdrm
+    gtk3
+    pango
+    cairo
+    libgbm
+    expat
+    libxkbcommon
+    alsa-lib
+    libnotify
+    mesa
+    vulkan-loader
+  ]
+  ++ xorgDeps;
+
+  libPath = lib.makeLibraryPath (deps ++ [ (lib.getLib systemd) ]);
+  binPath = lib.makeBinPath [
+    coreutils
+    procps
+    which
+    iputils
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "surfshark";
+  version = "3.9.0";
+
+  src = fetchurl {
+    url = "https://ocean.surfshark.com/debian/pool/main/s/surfshark_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-1GdtzTQt4wIg+8rABNHq1kyGE2rf2cZTqxfQqRIIkao=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeBinaryWrapper
+  ];
+
+  buildInputs = deps;
+
+  runtimeDependencies = [ (lib.getLib systemd) ];
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/surfshark,lib/systemd/system,lib/systemd/user}
+
+    # App bundle
+    cp -r opt/Surfshark/. $out/share/surfshark/
+
+    # Desktop entry, icons, docs
+    cp -r usr/share/. $out/share/
+
+    # OpenVPN certs
+    mkdir -p $out/etc/openvpn/client/surfshark
+    cp -r etc/openvpn/client/surfshark/. $out/etc/openvpn/client/surfshark/
+
+    # systemd service units — patch hardcoded /opt/Surfshark paths
+    substitute usr/lib/systemd/system/surfsharkd2.service $out/lib/systemd/system/surfsharkd2.service \
+      --replace-fail "/opt/Surfshark" "$out/share/surfshark"
+    substitute usr/lib/systemd/user/surfsharkd.service $out/lib/systemd/user/surfsharkd.service \
+      --replace-fail "/opt/Surfshark" "$out/share/surfshark"
+
+    # Patch GJS shebang and make daemon scripts executable
+    for js in surfsharkd.js surfsharkd2.js; do
+      daemon="$out/share/surfshark/resources/dist/resources/$js"
+      substituteInPlace "$daemon" \
+        --replace-fail "#!/usr/bin/gjs" "#!${gjs}/bin/gjs"
+      chmod +x "$daemon"
+    done
+
+    # Fix .desktop Exec path
+    sed -i "s|Exec=/opt/Surfshark/surfshark|Exec=$out/bin/surfshark|" \
+      $out/share/applications/surfshark.desktop
+
+    # Vulkan loader symlink (so bundled ANGLE finds libvulkan)
+    ln -sf ${lib.getLib vulkan-loader}/lib/libvulkan.so.1 \
+      $out/share/surfshark/libvulkan.so.1
+
+    # Patch bundled GL libs rpath
+    patchelf $out/share/surfshark/lib*GL* --set-rpath ${libPath} || true
+
+    makeBinaryWrapper $out/share/surfshark/surfshark $out/bin/surfshark \
+      --add-flags "--no-sandbox" \
+      --prefix PATH : ${binPath} \
+      --prefix LD_LIBRARY_PATH : ${libPath}
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Surfshark VPN client";
+    homepage = "https://surfshark.com";
+    downloadPage = "https://surfshark.com/download/linux";
+    mainProgram = "surfshark";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ FazalAAli ];
+  };
+})
