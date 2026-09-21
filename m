From: "Jade Wilk" <p.wilk@student.reading.ac.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] marvisclient-linux: init at 1.0.1
Date: Mon, 21 Sep 2026 14:41:40 +0000
Message-ID: <565567.patch.6fa00e262ce6@nixpkgs.nixlore.dev>
In-Reply-To: <565567@nixpkgs.nixlore.dev>
References: <565567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565567/commits/6fa00e262ce64d7723d78dddca06ccb9f7a5b1a8
X-GitHub-Login: jadewilk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../marvisclient-linux-unwrapped/package.nix  | 58 +++++++++++++++++++
 .../by-name/ma/marvisclient-linux/package.nix | 55 ++++++++++++++++++
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/ma/marvisclient-linux-unwrapped/package.nix
 create mode 100644 pkgs/by-name/ma/marvisclient-linux/package.nix

diff --git a/pkgs/by-name/ma/marvisclient-linux-unwrapped/package.nix b/pkgs/by-name/ma/marvisclient-linux-unwrapped/package.nix
new file mode 100644
index 000000000000..f3b073bdf61b
--- /dev/null
+++ b/pkgs/by-name/ma/marvisclient-linux-unwrapped/package.nix
@@ -0,0 +1,58 @@
+{
+  fetchurl,
+  lib,
+  makeWrapper,
+  dpkg,
+  binutils,
+  stdenv,
+  installShellFiles,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "marvisclient-linux-unwrapped";
+  version = "1.0.1";
+
+  src = fetchurl {
+    url = "https://mobile.mist.com/installers/marvisclient/linux_debian_x86/${finalAttrs.version}/marvisclient-installer.deb";
+    hash = "sha256-/KBH9D6fAUjW62k4SpOA5sVNxgo07yH23+fsXIxSrQ0=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    makeWrapper
+    binutils
+    installShellFiles
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # binaries
+     installBin usr/bin/marvisclient-linux
+
+     # desktop
+     install -Dm 444 "usr/share/applications/Marvis Client.desktop" "$out/share/applications/Marvis Client.desktop"
+
+     # icons
+    for size in 32 128; do
+      mkdir -p $out/share/icons/hicolor/''${size}x''${size}/apps
+      install -Dm644 usr/share/icons/hicolor/''${size}x''${size}/apps/marvisclient-linux.png $out/share/icons/hicolor/''${size}x''${size}/apps/marvisclient-linux.png
+     done
+
+     runHook postInstall
+  '';
+
+  meta = {
+    description = ''
+      Secure, lightweight application that simplifies connecting Linux devices to the enterprise network.
+      NOTE: This cannot currently elevate its privileges to install a `.nmconnection`. It will create the necessary certificates in `~/.config/marvisclient/certs`, which you can use to connect however you wish
+    '';
+    homepage = "https://www.juniper.net/documentation/us/en/software/mist/mist-aiops/topics/topic-map/marvis-client-linux.html";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      jadewilk
+    ];
+    mainProgram = "marvisclient-linux";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
diff --git a/pkgs/by-name/ma/marvisclient-linux/package.nix b/pkgs/by-name/ma/marvisclient-linux/package.nix
new file mode 100644
index 000000000000..7b20263b3b1c
--- /dev/null
+++ b/pkgs/by-name/ma/marvisclient-linux/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  pkgs,
+  buildFHSEnv,
+  marvisclient-linux-unwrapped,
+}:
+buildFHSEnv {
+  pname = "marvisclient-linux";
+  inherit (marvisclient-linux-unwrapped) version;
+
+  runScript = "marvisclient-linux";
+
+  targetPkgs = pkgs: [
+    marvisclient-linux-unwrapped
+  ];
+
+  # NOTE: This is a statically compiled tauri app
+  multiPkgs =
+    pkgs: with pkgs; [
+      glib
+      glibc
+      gtk3
+      gst_all_1.gst-plugins-base # Resolves `GStreamer element appsink not found. Please install it.``
+      cairo
+      gdk-pixbuf
+      libsoup_3
+      webkitgtk_4_1
+      libcap
+      libpthread-stubs
+      libselinux
+      glib-networking
+      xdg-utils
+      desktop-file-utils
+      shared-mime-info
+      openssl
+    ];
+
+  extraInstallCommands = ''
+    mkdir -p $out/share
+    ln -sf ${marvisclient-linux-unwrapped}/share/applications $out/share
+    ln -sf ${marvisclient-linux-unwrapped}/share/icons $out/share
+  '';
+
+  meta = {
+    inherit (marvisclient-linux-unwrapped.meta)
+      homepage
+      description
+      platforms
+      license
+      maintainers
+      broken
+      ;
+    mainProgram = "marvisclient-linux";
+  };
+}
