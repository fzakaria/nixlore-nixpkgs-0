From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Thu, 11 Sep 2025 18:03:13 +0000
Message-ID: <440557.rc2341947129@nixpkgs.nixlore.dev>
In-Reply-To: <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
References: <440557@nixpkgs.nixlore.dev> <440557.patch.4dba58270443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557#discussion_r2341947129
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
> @@ -0,0 +1,187 @@
> [...]
> +      autoPatchelfHook
> +      unzip
> +      copyDesktopItems
> +    ];
> +
> +    buildInputs = runtimeLibs;
> +    runtimeDependencies = runtimeLibs;
> +    # Same packages are required at runtime as at build time

You misunderstand, `buildInputs` are basically the libraries the package needs at runtime. They are input into the build so the headers can be read. `runtimeDependencies` are unconditionally added to RPATH. So each package should only be requires to be in either `buildInputs` or `runtimeDependencies`, unless some binaries dlopen some .so files and some just have them with DT_NEEDED. The way to figure out which is needed is to just all of them to runtimeDependencies, then see what autopatchelf complains about. I did this myself and came up with this patch:

```patch
diff --git a/pkgs/by-name/ed/edhm-ui/package.nix b/pkgs/by-name/ed/edhm-ui/package.nix
index e19d455a11..f66da26663 100644
--- a/pkgs/by-name/ed/edhm-ui/package.nix
+++ b/pkgs/by-name/ed/edhm-ui/package.nix
@@ -12,8 +12,7 @@
   copyDesktopItems,
   alsa-lib,
   at-spi2-atk,
-  at-spi2-core,
-  atk,
+  libgbm,
   cairo,
   cups,
   curl,
@@ -38,150 +37,144 @@
   xorg,
 }:
 
-stdenv.mkDerivation (
-  finalAttrs:
-  let
-    runtimeLibs = [
-      alsa-lib
-      at-spi2-atk
-      at-spi2-core
-      atk
-      cairo
-      cups
-      curl
-      dbus
-      expat
-      vivaldi-ffmpeg-codecs
-      fontconfig
-      freetype
-      gdk-pixbuf
-      glib.out
-      gtk3
-      libdrm
-      libxkbcommon
-      mesa
-      nspr
-      nss
-      pango
-      stdenv.cc.cc.lib
-      systemd
-      vulkan-loader
-      wayland
-      xorg.libX11
-      xorg.libXScrnSaver
-      xorg.libXcomposite
-      xorg.libXcursor
-      xorg.libXdamage
-      xorg.libXext
-      xorg.libXfixes
-      xorg.libXi
-      xorg.libXrandr
-      xorg.libXrender
-      xorg.libXtst
-      xorg.libxcb
-      xorg.libxshmfence
-    ];
-  in
-  {
-    pname = "edhm-ui";
-    version = "3.0.46";
-
-    src = fetchzip {
-      url = "https://github.com/BlueMystical/EDHM_UI/releases/download/v${finalAttrs.version}/edhm-ui-v3-linux-x64.zip";
-      hash = "sha256-bcZOfHotkBjrpj4gq86WugTc5hndBARe5KktargHu2A=";
-    };
-
-    nativeBuildInputs = [
-      autoPatchelfHook
-      unzip
-      copyDesktopItems
-    ];
-
-    buildInputs = runtimeLibs;
-    runtimeDependencies = runtimeLibs;
-    # Same packages are required at runtime as at build time
-
-    desktopItems = [
-      (makeDesktopItem {
-        name = "edhm-ui";
-        exec = "edhm-ui";
-        icon = "edhm-ui";
-        desktopName = "EDHM UI";
-        comment = "Elite Dangerous HUD Mod Manager";
-        categories = [
-          "Game"
-          "Utility"
-        ];
-        startupWMClass = "edhm-ui-v3";
-      })
-    ];
-
-    installPhase = ''
-      runHook preInstall
-
-      mkdir -p $out/opt/edhm-ui
-
-      install -Dm755 edhm-ui-v3 $out/opt/edhm-ui/edhm-ui-v3
-
-      # Copy essential Electron runtime files
-      cp chrome-sandbox chrome_crashpad_handler $out/opt/edhm-ui/
-      cp *.pak *.bin *.dat snapshot_blob.bin v8_context_snapshot.bin $out/opt/edhm-ui/
-
-      # Copy application resources
-      cp -r resources $out/opt/edhm-ui/
-
-      # Copy all locales (international support)
-      cp -r locales $out/opt/edhm-ui/
-
-      # Create symlink
-      mkdir -p $out/bin
-      ln -s $out/opt/edhm-ui/edhm-ui-v3 $out/bin/edhm-ui
-
-      # Install icon
-      install -Dm644 $out/opt/edhm-ui/resources/images/icon.png $out/share/pixmaps/edhm-ui.png
-
-      runHook postInstall
-    '';
-
-    meta = {
-      description = "HUD modification manager for Elite Dangerous";
-      homepage = "https://github.com/BlueMystical/EDHM_UI";
-      license = [
-        lib.licenses.gpl3Only
-        {
-          shortName = "edhm-custom";
-          fullName = "EDHM Custom Restrictive License - Non-redistributable";
-          url = null;
-          free = false;
-          redistributable = false;
-        }
+stdenv.mkDerivation (finalAttrs: {
+  pname = "edhm-ui";
+  version = "3.0.46";
+
+  src = fetchzip {
+    url = "https://github.com/BlueMystical/EDHM_UI/releases/download/v${finalAttrs.version}/edhm-ui-v3-linux-x64.zip";
+    hash = "sha256-bcZOfHotkBjrpj4gq86WugTc5hndBARe5KktargHu2A=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    unzip
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.libgcc or null
+    vivaldi-ffmpeg-codecs
+    glib
+    nss
+    dbus
+    at-spi2-atk
+    cups
+    gtk3
+    libgbm
+    alsa-lib
+  ];
+
+  runtimeDependencies = [
+    cairo
+    curl
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    libdrm
+    libxkbcommon
+    mesa
+    nspr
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
+  desktopItems = [
+    (makeDesktopItem {
+      name = "edhm-ui";
+      exec = "edhm-ui";
+      icon = "edhm-ui";
+      desktopName = "EDHM UI";
+      comment = "Elite Dangerous HUD Mod Manager";
+      categories = [
+        "Game"
+        "Utility"
       ];
-      maintainers = with lib.maintainers; [ michael-k-williams ];
-      platforms = [ "x86_64-linux" ];
-      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-      mainProgram = "edhm-ui";
-      longDescription = ''
-        EDHM UI is a GPL v3 licensed user interface for managing Elite Dangerous HUD modifications.
-        It includes EDHM (Elite Dangerous HUD Mod) which has a custom restrictive license.
-
-        Redistribution Permission: The copyright holder Fred89210 has granted explicit
-        permission for EDHM to be redistributed as part of the EDHM-UI package in Nixpkgs
-        (see REDISTRIBUTION_EXCEPTION.md in the EDHM repository).
-
-        DLL Components: The package includes standard redistributable DLLs from official sources:
-        - d3dcompiler_46.dll (Microsoft DirectX Runtime v9.30.9200.2078)
-        - d3d11.dll (NVIDIA Corporation's Direct3D 11 implementation)
-        - nvapi64.dll (NVIDIA API SDK library)
-        These are unmodified redistributable components, not patched binaries.
-
-        Note: The underlying EDHM tool normally has a custom license with significant restrictions:
-        - Personal and non-commercial use only unless otherwise agreed
-        - No modification, redistribution, or reuse without explicit permission
-        - All rights reserved by original authors (Fred89210 and psychicEgg)
-
-        This is a fan-made modification for Elite Dangerous and is not affiliated with
-        Frontier Developments plc.
-      '';
-    };
-  }
-)
+      startupWMClass = "edhm-ui-v3";
+    })
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/edhm-ui
+
+    install -Dm755 edhm-ui-v3 $out/opt/edhm-ui/edhm-ui-v3
+
+    # Copy essential Electron runtime files
+    cp chrome-sandbox chrome_crashpad_handler $out/opt/edhm-ui/
+    cp *.pak *.bin *.dat snapshot_blob.bin v8_context_snapshot.bin $out/opt/edhm-ui/
+
+    # Copy application resources
+    cp -r resources $out/opt/edhm-ui/
+
+    # Copy all locales (international support)
+    cp -r locales $out/opt/edhm-ui/
+
+    # Create symlink
+    mkdir -p $out/bin
+    ln -s $out/opt/edhm-ui/edhm-ui-v3 $out/bin/edhm-ui
+
+    # Install icon
+    install -Dm644 $out/opt/edhm-ui/resources/images/icon.png $out/share/pixmaps/edhm-ui.png
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "HUD modification manager for Elite Dangerous";
+    homepage = "https://github.com/BlueMystical/EDHM_UI";
+    license = [
+      lib.licenses.gpl3Only
+      {
+        shortName = "edhm-custom";
+        fullName = "EDHM Custom Restrictive License - Non-redistributable";
+        url = null;
+        free = false;
+        redistributable = false;
+      }
+    ];
+    maintainers = with lib.maintainers; [ michael-k-williams ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "edhm-ui";
+    longDescription = ''
+      EDHM UI is a GPL v3 licensed user interface for managing Elite Dangerous HUD modifications.
+      It includes EDHM (Elite Dangerous HUD Mod) which has a custom restrictive license.
+
+      Redistribution Permission: The copyright holder Fred89210 has granted explicit
+      permission for EDHM to be redistributed as part of the EDHM-UI package in Nixpkgs
+      (see REDISTRIBUTION_EXCEPTION.md in the EDHM repository).
+
+      DLL Components: The package includes standard redistributable DLLs from official sources:
+      - d3dcompiler_46.dll (Microsoft DirectX Runtime v9.30.9200.2078)
+      - d3d11.dll (NVIDIA Corporation's Direct3D 11 implementation)
+      - nvapi64.dll (NVIDIA API SDK library)
+      These are unmodified redistributable components, not patched binaries.
+
+      Note: The underlying EDHM tool normally has a custom license with significant restrictions:
+      - Personal and non-commercial use only unless otherwise agreed
+      - No modification, redistribution, or reuse without explicit permission
+      - All rights reserved by original authors (Fred89210 and psychicEgg)
+
+      This is a fan-made modification for Elite Dangerous and is not affiliated with
+      Frontier Developments plc.
+    '';
+  };
+})
```

If it doesn't work (meaning that some binaries dlopen, and some have librarie registered as NEEDED) then you can duplicate some to runtimeDeps. 

The reason this is semi-important is because RPATH scanning can be slow, while NEEDED puts the full paths in so nothing is scanned.
