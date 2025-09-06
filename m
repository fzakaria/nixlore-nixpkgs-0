From: "Michael Williams" <michael.williams@brighter-applications.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add michael-k-williams
Date: Sat, 06 Sep 2025 00:59:43 +0000
Message-ID: <440557.patch.ccd3539434fd@nixpkgs.nixlore.dev>
In-Reply-To: <440557@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557/commits/ccd3539434fd8ea8532e9cb3e426d6d8c52ab2f6
X-GitHub-Login: Michael-K-Williams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edhm-ui: init at 3.0.45

Elite Dangerous HUD Mod Manager - A tool for managing HUD modifications in Elite Dangerous.

EDHM UI is a GPL v3 licensed user interface for managing Elite Dangerous HUD modifications.
It includes EDHM (Elite Dangerous HUD Mod) which has a custom restrictive license.
---
 maintainers/maintainer-list.nix     |   6 ++
 pkgs/by-name/ed/edhm-ui/package.nix | 149 ++++++++++++++++++++++++++++
 2 files changed, 155 insertions(+)
 create mode 100644 pkgs/by-name/ed/edhm-ui/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 762e8f8f00c4..3a17905b41c2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16593,6 +16593,12 @@
     githubId = 96200;
     name = "Jörg Thalheim";
   };
+  michael-k-williams = {
+    name = "Michael Williams";
+    email = "michael.williams@brighter-applications.com";
+    github = "Michael-K-Williams";
+    githubId = 74472864;
+  };
   michaeladler = {
     email = "therisen06@gmail.com";
     github = "michaeladler";
diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
new file mode 100644
index 000000000000..ef2ecb817c99
--- /dev/null
+++ b/pkgs/by-name/ed/edhm-ui/package.nix
@@ -0,0 +1,149 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  unzip,
+  makeWrapper,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  curl,
+  dbus,
+  expat,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libdrm,
+  libxkbcommon,
+  libxshmfence,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  systemd,
+  vulkan-loader,
+  wayland,
+  xorg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "edhm-ui";
+  version = "3.0.45";
+
+  src = fetchurl {
+    url = "https://github.com/BlueMystical/EDHM_UI/releases/download/v${version}/edhm-ui-v3-linux-x64.zip";
+    sha256 = "0yq0q8cb5gkyp76738n1k7dl4zhvzdqvglap4qavf1s97zkpinya";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    unzip
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    curl
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    libdrm
+    libxkbcommon
+    libxshmfence
+    mesa
+    nspr
+    nss
+    pango
+    systemd
+    vulkan-loader
+    wayland
+    xorg.libX11
+    xorg.libXScrnSaver
+    xorg.libXcomposite
+    xorg.libXcursor
+    xorg.libXdamage
+    xorg.libXext
+    xorg.libXfixes
+    xorg.libXi
+    xorg.libXrandr
+    xorg.libXrender
+    xorg.libXtst
+    xorg.libxcb
+    xorg.libxshmfence
+  ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/edhm-ui
+    cp -r edhm-ui-v3-linux-x64/* $out/opt/edhm-ui/
+
+    # Make the main executable... executable
+    chmod +x $out/opt/edhm-ui/edhm-ui-v3
+
+    # Create wrapper script
+    makeWrapper $out/opt/edhm-ui/edhm-ui-v3 $out/bin/edhm-ui \
+      --set LD_LIBRARY_PATH "${lib.makeLibraryPath buildInputs}" \
+      --prefix PATH : ${lib.makeBinPath [ ]}
+
+    # Install desktop entry
+    mkdir -p $out/share/applications
+    cat > $out/share/applications/edhm-ui.desktop <<EOF
+[Desktop Entry]
+Name=EDHM UI
+Comment=Elite Dangerous HUD Mod Manager
+Exec=$out/bin/edhm-ui
+Icon=$out/opt/edhm-ui/resources/images/icon.png
+Terminal=false
+Type=Application
+Categories=Game;Utility;
+EOF
+
+    # Install icon
+    mkdir -p $out/share/pixmaps
+    cp $out/opt/edhm-ui/resources/images/icon.png $out/share/pixmaps/edhm-ui.png
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Elite Dangerous HUD Mod Manager - A tool for managing HUD modifications in Elite Dangerous";
+    homepage = "https://github.com/BlueMystical/EDHM_UI";
+    license = with licenses; [
+      gpl3Only # EDHM UI itself is GPL v3
+      unfree # EDHM core has custom restrictive license with all rights reserved
+    ];
+    maintainers = with maintainers; [ michael-k-williams ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    longDescription = ''
+      EDHM UI is a GPL v3 licensed user interface for managing Elite Dangerous HUD modifications.
+      It includes EDHM (Elite Dangerous HUD Mod) which has a custom restrictive license.
+
+      Note: The underlying EDHM tool has a custom license with significant restrictions:
+      - Personal and non-commercial use only
+      - No modification, redistribution, or reuse without explicit permission
+      - All rights reserved by original authors (Fred89210 and psychicEgg)
+
+      This is a fan-made modification for Elite Dangerous and is not affiliated with 
+      Frontier Developments plc.
+    '';
+  };
+}
\ No newline at end of file
