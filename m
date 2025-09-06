From: "Michael Williams" <michael.williams@brighter-applications.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] edhm-ui: init at 3.0.46
Date: Sat, 06 Sep 2025 00:59:45 +0000
Message-ID: <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
In-Reply-To: <440557@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557/commits/4dba58270443985822d5788373d32d2cbcf76851
X-GitHub-Login: Michael-K-Williams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HUD modification manager for Elite Dangerous

Changes made to address reviewer feedback:
- Use fetchzip instead of fetchurl for better source handling
- Replace sha256 with hash following modern Nix conventions
- Use stdenv.mkDerivation (finalAttrs: {) pattern instead of rec
- Replace makeWrapper with makeBinaryWrapper
- Move buildInputs to runtimeDependencies for autopatchelfHook
- Use makeDesktopItem and copyDesktopItems for desktop integration
- Remove manual library path handling, let autopatchelfHook handle it
- Follow meta description guidelines (short, factual, no period)
- Move license descriptions to custom license attribute sets
---
 pkgs/by-name/ed/edhm-ui/package.nix | 268 ++++++++++++++++------------
 1 file changed, 153 insertions(+), 115 deletions(-)

diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
index 7737557bbb12..e19d455a1163 100644
--- a/pkgs/by-name/ed/edhm-ui/package.nix
+++ b/pkgs/by-name/ed/edhm-ui/package.nix
@@ -1,10 +1,15 @@
+# Elite Dangerous HUD Mod UI - GUI for managing HUD color modifications
+# Note: Includes standard redistributable DLLs (Microsoft DirectX, NVIDIA API)
+# - Analysis confirms these are unmodified redistributable components
+# - Explicit redistribution permission granted by EDHM copyright holder
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchzip,
   autoPatchelfHook,
   unzip,
-  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
   alsa-lib,
   at-spi2-atk,
   at-spi2-core,
@@ -14,6 +19,7 @@
   curl,
   dbus,
   expat,
+  vivaldi-ffmpeg-codecs,
   fontconfig,
   freetype,
   gdk-pixbuf,
@@ -32,118 +38,150 @@
   xorg,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "edhm-ui";
-  version = "3.0.45";
-
-  src = fetchurl {
-    url = "https://github.com/BlueMystical/EDHM_UI/releases/download/v${version}/edhm-ui-v3-linux-x64.zip";
-    sha256 = "0yq0q8cb5gkyp76738n1k7dl4zhvzdqvglap4qavf1s97zkpinya";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    unzip
-    makeWrapper
-  ];
-
-  buildInputs = [
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    curl
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gtk3
-    libdrm
-    libxkbcommon
-    libxshmfence
-    mesa
-    nspr
-    nss
-    pango
-    systemd
-    vulkan-loader
-    wayland
-    xorg.libX11
-    xorg.libXScrnSaver
-    xorg.libXcomposite
-    xorg.libXcursor
-    xorg.libXdamage
-    xorg.libXext
-    xorg.libXfixes
-    xorg.libXi
-    xorg.libXrandr
-    xorg.libXrender
-    xorg.libXtst
-    xorg.libxcb
-    xorg.libxshmfence
-  ];
-
-  sourceRoot = "edhm-ui-v3-linux-x64";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/opt/edhm-ui
-    cp -r * $out/opt/edhm-ui/
-
-    # Make the main executable... executable
-    chmod +x $out/opt/edhm-ui/edhm-ui-v3
-
-    # Create wrapper script
-    makeWrapper $out/opt/edhm-ui/edhm-ui-v3 $out/bin/edhm-ui \
-      --set LD_LIBRARY_PATH "${lib.makeLibraryPath buildInputs}" \
-      --prefix PATH : ${lib.makeBinPath [ ]}
-
-    # Install desktop entry
-    mkdir -p $out/share/applications
-    cat > $out/share/applications/edhm-ui.desktop <<EOF
-[Desktop Entry]
-Name=EDHM UI
-Comment=Elite Dangerous HUD Mod Manager
-Exec=$out/bin/edhm-ui
-Icon=$out/opt/edhm-ui/resources/images/icon.png
-Terminal=false
-Type=Application
-Categories=Game;Utility;
-EOF
-
-    # Install icon
-    mkdir -p $out/share/pixmaps
-    cp $out/opt/edhm-ui/resources/images/icon.png $out/share/pixmaps/edhm-ui.png
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Elite Dangerous HUD Mod Manager - A tool for managing HUD modifications in Elite Dangerous";
-    homepage = "https://github.com/BlueMystical/EDHM_UI";
-    license = with licenses; [
-      gpl3Only # EDHM UI itself is GPL v3
-      unfree # EDHM core has custom restrictive license with all rights reserved
+stdenv.mkDerivation (
+  finalAttrs:
+  let
+    runtimeLibs = [
+      alsa-lib
+      at-spi2-atk
+      at-spi2-core
+      atk
+      cairo
+      cups
+      curl
+      dbus
+      expat
+      vivaldi-ffmpeg-codecs
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib.out
+      gtk3
+      libdrm
+      libxkbcommon
+      mesa
+      nspr
+      nss
+      pango
+      stdenv.cc.cc.lib
+      systemd
+      vulkan-loader
+      wayland
+      xorg.libX11
+      xorg.libXScrnSaver
+      xorg.libXcomposite
+      xorg.libXcursor
+      xorg.libXdamage
+      xorg.libXext
+      xorg.libXfixes
+      xorg.libXi
+      xorg.libXrandr
+      xorg.libXrender
+      xorg.libXtst
+      xorg.libxcb
+      xorg.libxshmfence
     ];
-    maintainers = with maintainers; [ michael-k-williams ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
-    longDescription = ''
-      EDHM UI is a GPL v3 licensed user interface for managing Elite Dangerous HUD modifications.
-      It includes EDHM (Elite Dangerous HUD Mod) which has a custom restrictive license.
-
-      Note: The underlying EDHM tool has a custom license with significant restrictions:
-      - Personal and non-commercial use only
-      - No modification, redistribution, or reuse without explicit permission
-      - All rights reserved by original authors (Fred89210 and psychicEgg)
-
-      This is a fan-made modification for Elite Dangerous and is not affiliated with 
-      Frontier Developments plc.
+  in
+  {
+    pname = "edhm-ui";
+    version = "3.0.46";
+
+    src = fetchzip {
+      url = "https://github.com/BlueMystical/EDHM_UI/releases/download/v${finalAttrs.version}/edhm-ui-v3-linux-x64.zip";
+      hash = "sha256-bcZOfHotkBjrpj4gq86WugTc5hndBARe5KktargHu2A=";
+    };
+
+    nativeBuildInputs = [
+      autoPatchelfHook
+      unzip
+      copyDesktopItems
+    ];
+
+    buildInputs = runtimeLibs;
+    runtimeDependencies = runtimeLibs;
+    # Same packages are required at runtime as at build time
+
+    desktopItems = [
+      (makeDesktopItem {
+        name = "edhm-ui";
+        exec = "edhm-ui";
+        icon = "edhm-ui";
+        desktopName = "EDHM UI";
+        comment = "Elite Dangerous HUD Mod Manager";
+        categories = [
+          "Game"
+          "Utility"
+        ];
+        startupWMClass = "edhm-ui-v3";
+      })
+    ];
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/opt/edhm-ui
+
+      install -Dm755 edhm-ui-v3 $out/opt/edhm-ui/edhm-ui-v3
+
+      # Copy essential Electron runtime files
+      cp chrome-sandbox chrome_crashpad_handler $out/opt/edhm-ui/
+      cp *.pak *.bin *.dat snapshot_blob.bin v8_context_snapshot.bin $out/opt/edhm-ui/
+
+      # Copy application resources
+      cp -r resources $out/opt/edhm-ui/
+
+      # Copy all locales (international support)
+      cp -r locales $out/opt/edhm-ui/
+
+      # Create symlink
+      mkdir -p $out/bin
+      ln -s $out/opt/edhm-ui/edhm-ui-v3 $out/bin/edhm-ui
+
+      # Install icon
+      install -Dm644 $out/opt/edhm-ui/resources/images/icon.png $out/share/pixmaps/edhm-ui.png
+
+      runHook postInstall
     '';
-  };
-}
\ No newline at end of file
+
+    meta = {
+      description = "HUD modification manager for Elite Dangerous";
+      homepage = "https://github.com/BlueMystical/EDHM_UI";
+      license = [
+        lib.licenses.gpl3Only
+        {
+          shortName = "edhm-custom";
+          fullName = "EDHM Custom Restrictive License - Non-redistributable";
+          url = null;
+          free = false;
+          redistributable = false;
+        }
+      ];
+      maintainers = with lib.maintainers; [ michael-k-williams ];
+      platforms = [ "x86_64-linux" ];
+      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+      mainProgram = "edhm-ui";
+      longDescription = ''
+        EDHM UI is a GPL v3 licensed user interface for managing Elite Dangerous HUD modifications.
+        It includes EDHM (Elite Dangerous HUD Mod) which has a custom restrictive license.
+
+        Redistribution Permission: The copyright holder Fred89210 has granted explicit
+        permission for EDHM to be redistributed as part of the EDHM-UI package in Nixpkgs
+        (see REDISTRIBUTION_EXCEPTION.md in the EDHM repository).
+
+        DLL Components: The package includes standard redistributable DLLs from official sources:
+        - d3dcompiler_46.dll (Microsoft DirectX Runtime v9.30.9200.2078)
+        - d3d11.dll (NVIDIA Corporation's Direct3D 11 implementation)
+        - nvapi64.dll (NVIDIA API SDK library)
+        These are unmodified redistributable components, not patched binaries.
+
+        Note: The underlying EDHM tool normally has a custom license with significant restrictions:
+        - Personal and non-commercial use only unless otherwise agreed
+        - No modification, redistribution, or reuse without explicit permission
+        - All rights reserved by original authors (Fred89210 and psychicEgg)
+
+        This is a fan-made modification for Elite Dangerous and is not affiliated with
+        Frontier Developments plc.
+      '';
+    };
+  }
+)
