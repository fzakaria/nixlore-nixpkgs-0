From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brave, brave-origin: drop
Date: Tue, 03 Nov 2026 21:43:03 +0000
Message-ID: <582838.patch.73120ec5921e@nixpkgs.nixlore.dev>
In-Reply-To: <582838@nixpkgs.nixlore.dev>
References: <582838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582838/commits/73120ec5921e9afb22471e885d68651acbf6c619
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Browsers must have at least one committer among the maintainers, who
actively reviews, merges and backports updates.
This ensures no critical fixes are delayed unnecessarily, endangering
unsuspecting users.

This requirement is not met for brave and brave-origin.
---
 nixos/modules/programs/browserpass.nix        |   4 -
 nixos/modules/programs/chromium.nix           |  12 +-
 .../networking/browsers/brave/default.nix     |  37 --
 .../networking/browsers/brave/make-brave.nix  | 357 ------------------
 .../browsers/brave/packages/brave-origin.nix  |  21 --
 .../browsers/brave/packages/brave.nix         |  20 -
 .../networking/browsers/brave/update.py       |  90 -----
 pkgs/top-level/aliases.nix                    |   2 +
 pkgs/top-level/all-packages.nix               |   3 -
 9 files changed, 3 insertions(+), 543 deletions(-)
 delete mode 100644 pkgs/applications/networking/browsers/brave/default.nix
 delete mode 100644 pkgs/applications/networking/browsers/brave/make-brave.nix
 delete mode 100644 pkgs/applications/networking/browsers/brave/packages/brave-origin.nix
 delete mode 100644 pkgs/applications/networking/browsers/brave/packages/brave.nix
 delete mode 100755 pkgs/applications/networking/browsers/brave/update.py

diff --git a/nixos/modules/programs/browserpass.nix b/nixos/modules/programs/browserpass.nix
index 7053117e914c..667b05fb73c9 100644
--- a/nixos/modules/programs/browserpass.nix
+++ b/nixos/modules/programs/browserpass.nix
@@ -27,10 +27,6 @@
         # vivaldi
         "opt/vivaldi/native-messaging-hosts/${appId}".source = source "hosts/chromium";
         "opt/vivaldi/policies/managed/${appId}".source = source "policies/chromium";
-
-        # brave
-        "opt/brave/native-messaging-hosts/${appId}".source = source "hosts/chromium";
-        "opt/brave/policies/managed/${appId}".source = source "policies/chromium";
       };
     programs.firefox.nativeMessagingHosts.packages = [ pkgs.browserpass ];
   };
diff --git a/nixos/modules/programs/chromium.nix b/nixos/modules/programs/chromium.nix
index 2d2aefd421ce..3838d60da023 100644
--- a/nixos/modules/programs/chromium.nix
+++ b/nixos/modules/programs/chromium.nix
@@ -22,7 +22,7 @@ in
 
   options = {
     programs.chromium = {
-      enable = lib.mkEnableOption "policies for chromium based browsers like Chromium, Google Chrome or Brave";
+      enable = lib.mkEnableOption "policies for chromium based browsers like Chromium or Google Chrome";
 
       enablePlasmaBrowserIntegration = lib.mkEnableOption "Native Messaging Host for Plasma Browser Integration";
 
@@ -187,16 +187,6 @@ in
       "opt/chrome/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
         text = builtins.toJSON cfg.extraOptsRecommended;
       };
-      # for brave
-      "brave/policies/managed/default.json" = lib.mkIf (defaultProfile != { }) {
-        text = builtins.toJSON defaultProfile;
-      };
-      "brave/policies/managed/extra.json" = lib.mkIf (cfg.extraOpts != { }) {
-        text = builtins.toJSON cfg.extraOpts;
-      };
-      "brave/policies/recommended/extra.json" = lib.mkIf (cfg.extraOptsRecommended != { }) {
-        text = builtins.toJSON cfg.extraOptsRecommended;
-      };
     };
   };
 }
diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
deleted file mode 100644
index 6064c243e22f..000000000000
--- a/pkgs/applications/networking/browsers/brave/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{ callPackage }:
-
-let
-  flavorData = {
-    browser = {
-      optStem = "brave";
-      fileStem = "brave-browser";
-      appIdStem = "com.brave.Browser";
-      darwinStem = "Brave Browser";
-      changelogFile = "CHANGELOG_DESKTOP.md";
-      homepage = "https://brave.com/";
-      innerBinary = "brave";
-    };
-    origin = {
-      optStem = "brave-origin";
-      fileStem = "brave-origin";
-      appIdStem = "com.brave.Origin";
-      darwinStem = "Brave Origin";
-      changelogFile = "CHANGELOG_DESKTOP_ORIGIN.md";
-      homepage = "https://brave.com/origin/";
-      innerBinary = "brave";
-    };
-  };
-
-  mkBrave =
-    release:
-    let
-      pkg = import release;
-      fd = flavorData.${pkg.flavor or "browser"};
-    in
-    callPackage ((import ./make-brave.nix) (pkg // fd)) { };
-
-in
-{
-  brave = mkBrave ./packages/brave.nix;
-  brave-origin = mkBrave ./packages/brave-origin.nix;
-}
diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
deleted file mode 100644
index 7edde35ae429..000000000000
--- a/pkgs/applications/networking/browsers/brave/make-brave.nix
+++ /dev/null
@@ -1,357 +0,0 @@
-{
-  pname,
-  version,
-  # Map from Nix system strings ("x86_64-linux", "aarch64-darwin", ...) to
-  # the corresponding upstream `{ url, sha256 }` record. Encoding the per-system
-  # sources as data rather than positional arguments lets channel-specific
-  # package.nix files drop platforms that upstream hasn't published yet.
-  archives,
-  # Upstream product flavor: "browser" (the regular Brave) or "origin" (the
-  # stripped-down Brave Origin).
-  flavor ? "browser",
-  # Flavor-specific paths supplied by the caller (default.nix).
-  optStem,
-  fileStem,
-  appIdStem,
-  darwinStem,
-  changelogFile,
-  homepage,
-  innerBinary,
-}:
-
-{
-  lib,
-  stdenv,
-  fetchurl,
-  buildPackages,
-  alsa-lib,
-  at-spi2-atk,
-  at-spi2-core,
-  atk,
-  cairo,
-  cups,
-  dbus,
-  dpkg,
-  expat,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  adwaita-icon-theme,
-  gsettings-desktop-schemas,
-  gtk3,
-  gtk4,
-  qt6,
-  libx11,
-  libxscrnsaver,
-  libxcomposite,
-  libxcursor,
-  libxdamage,
-  libxext,
-  libxfixes,
-  libxi,
-  libxrandr,
-  libxrender,
-  libxtst,
-  libdrm,
-  libkrb5,
-  libuuid,
-  libxkbcommon,
-  libxshmfence,
-  libgbm,
-  nspr,
-  nss,
-  pango,
-  pciutils,
-  pipewire,
-  snappy,
-  speechd-minimal,
-  udev,
-  wayland,
-  xdg-utils,
-  coreutils,
-  libxcb,
-  vulkan-loader,
-  zlib,
-  # Darwin dependencies
-  undmg,
-  makeWrapper,
-  # command line arguments which are always set e.g "--disable-gpu"
-  commandLineArgs ? "",
-  # Necessary for USB audio devices.
-  pulseSupport ? stdenv.hostPlatform.isLinux,
-  libpulseaudio,
-  # For GPU acceleration support on Wayland (without the lib it doesn't seem to work)
-  libGL,
-  # For video acceleration via VA-API (--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoEncoder)
-  libvaSupport ? stdenv.hostPlatform.isLinux,
-  libva,
-  enableVideoAcceleration ? libvaSupport,
-  # For Vulkan support (--enable-features=Vulkan); disabled by default as it seems to break VA-API
-  vulkanSupport ? false,
-  enableVulkan ? vulkanSupport,
-}:
-
-let
-  inherit (lib)
-    optional
-    optionals
-    makeLibraryPath
-    makeSearchPathOutput
-    makeBinPath
-    optionalString
-    strings
-    escapeShellArg
-    ;
-
-  # /opt/brave.com/<optName>/
-  optName = optStem;
-  # Basename used for .desktop, gnome-control-center xml and icon files.
-  fileBase = fileStem;
-  # Secondary .desktop app-id.
-  appId = appIdStem;
-  # Upstream shell wrapper inside /opt.
-  innerWrapper = fileStem;
-  # macOS .app bundle name (inside the zip).
-  darwinApp = darwinStem;
-  # Upstream Exec= target in .desktop files (replaced with our wrapper).
-  upstreamBin = "brave-${flavor}-stable";
-
-  deps = [
-    alsa-lib
-    at-spi2-atk
-    at-spi2-core
-    atk
-    cairo
-    cups
-    dbus
-    expat
-    fontconfig
-    freetype
-    gdk-pixbuf
-    glib
-    gtk3
-    gtk4
-    libdrm
-    libx11
-    libGL
-    libxkbcommon
-    libxscrnsaver
-    libxcomposite
-    libxcursor
-    libxdamage
-    libxext
-    libxfixes
-    libxi
-    libxrandr
-    libxrender
-    libxshmfence
-    libxtst
-    libuuid
-    libgbm
-    nspr
-    nss
-    pango
-    pciutils # ANGLE dlopens libpci to identify GPUs, including for VA-API device selection.
-    pipewire
-    udev
-    wayland
-    libxcb
-    zlib
-    snappy
-    speechd-minimal # Text-to-speech through speech-dispatcher (--enable-speech-dispatcher).
-    libkrb5
-    vulkan-loader # Chromium and Dawn dlopen libvulkan.so.1 by name.
-    qt6.qtbase
-  ]
-  ++ optional pulseSupport libpulseaudio
-  ++ optional libvaSupport libva;
-
-  rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
-  binpath = makeBinPath deps;
-
-  enableFeatures =
-    optionals enableVideoAcceleration [
-      "AcceleratedVideoDecodeLinuxGL"
-      "AcceleratedVideoEncoder"
-    ]
-    ++ optional enableVulkan "Vulkan";
-
-  disableFeatures = [
-    "OutdatedBuildDetector"
-  ] # disable automatic updates
-  # The feature disable is needed for VAAPI to work correctly: https://github.com/brave/brave-browser/issues/20935
-  ++ optionals enableVideoAcceleration [ "UseChromeOSDirectVideoDecoder" ];
-
-  archive =
-    assert lib.assertMsg (builtins.hasAttr stdenv.hostPlatform.system archives)
-      "${pname} is not available for ${stdenv.hostPlatform.system}";
-    archives.${stdenv.hostPlatform.system};
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  __structuredAttrs = true;
-  strictDeps = true;
-
-  src = fetchurl { inherit (archive) url hash; };
-
-  sourceRoot = lib.optionalString stdenv.hostPlatform.isDarwin "${darwinApp}.app";
-
-  dontConfigure = true;
-  dontBuild = true;
-  dontPatchELF = true;
-  dontStrip = stdenv.hostPlatform.isDarwin;
-  doInstallCheck = stdenv.hostPlatform.isLinux;
-
-  nativeBuildInputs =
-    lib.optionals stdenv.hostPlatform.isLinux [
-      dpkg
-      # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
-      # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
-      (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      undmg
-      makeWrapper
-    ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    # needed for GSETTINGS_SCHEMAS_PATH
-    glib
-    gsettings-desktop-schemas
-    gtk3
-    gtk4
-
-    # needed for XDG_ICON_DIRS
-    adwaita-icon-theme
-  ];
-
-  installPhase =
-    lib.optionalString stdenv.hostPlatform.isLinux ''
-      runHook preInstall
-
-      mkdir -p $out $out/bin
-
-      cp -R usr/share $out
-      cp -R opt/ $out/opt
-
-      export BINARYWRAPPER=$out/opt/brave.com/${optName}/${innerWrapper}
-
-      # Fix path to bash in $BINARYWRAPPER
-      substituteInPlace $BINARYWRAPPER \
-          --replace-fail /bin/bash ${stdenv.shell} \
-          --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
-
-      ln -sf $BINARYWRAPPER $out/bin/${pname}
-
-      for exe in $out/opt/brave.com/${optName}/{${innerBinary},chrome_crashpad_handler}; do
-          patchelf \
-              --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-              --set-rpath "${rpath}" $exe
-      done
-
-      # Fix paths
-      substituteInPlace $out/share/applications/{${fileBase},${appId}}.desktop \
-          --replace-fail /usr/bin/${upstreamBin} $out/bin/${pname}
-      substituteInPlace $out/share/gnome-control-center/default-apps/${fileBase}.xml \
-          --replace-fail /opt/brave.com $out/opt/brave.com
-      substituteInPlace $out/opt/brave.com/${optName}/default-app-block \
-          --replace-fail /opt/brave.com $out/opt/brave.com
-
-      # Correct icons location
-      icon_sizes=("16" "24" "32" "48" "64" "128" "256")
-
-      for icon in ''${icon_sizes[*]}
-      do
-          mkdir -p $out/share/icons/hicolor/''${icon}x''${icon}/apps
-          ln -s $out/opt/brave.com/${optName}/product_logo_''${icon}.png $out/share/icons/hicolor/''${icon}x''${icon}/apps/${fileBase}.png
-      done
-
-      # ANGLE loads this copy by absolute path; the NixOS-patched loader finds ICDs
-      # under /run/opengl-driver, the bundled one does not.
-      rm $out/opt/brave.com/${optName}/libvulkan.so.1
-      ln -s ${lib.getLib vulkan-loader}/lib/libvulkan.so.1 $out/opt/brave.com/${optName}/libvulkan.so.1
-
-      # Replace xdg-settings and xdg-mime
-      ln -sf ${xdg-utils}/bin/xdg-settings $out/opt/brave.com/${optName}/xdg-settings
-      ln -sf ${xdg-utils}/bin/xdg-mime $out/opt/brave.com/${optName}/xdg-mime
-
-      runHook postInstall
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      runHook preInstall
-
-      mkdir -p $out/{Applications,bin}
-
-      cp -r . "$out/Applications/${darwinApp}.app"
-
-      makeWrapper "$out/Applications/${darwinApp}.app/Contents/MacOS/${darwinApp}" $out/bin/${pname}
-
-      runHook postInstall
-    '';
-
-  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    # Add command line args to wrapGApp.
-    gappsWrapperArgs+=(
-      --prefix LD_LIBRARY_PATH : ${rpath}
-      --prefix PATH : ${binpath}
-      --suffix PATH : ${
-        lib.makeBinPath [
-          xdg-utils
-          coreutils
-        ]
-      }
-      --set CHROME_WRAPPER ${pname}
-      ${optionalString (enableFeatures != [ ]) ''
-        --add-flags "--enable-features=${strings.concatStringsSep "," enableFeatures}\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+,WaylandWindowDecorations --enable-wayland-ime=true}}"
-      ''}
-      ${optionalString (disableFeatures != [ ]) ''
-        --add-flags "--disable-features=${strings.concatStringsSep "," disableFeatures}"
-      ''}
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto}}"
-      --add-flags ${escapeShellArg commandLineArgs}
-    )
-  '';
-
-  installCheckPhase = ''
-    # Bypass upstream wrapper which suppresses errors
-    $out/opt/brave.com/${optName}/brave --version
-  '';
-
-  passthru.updateScript = ./update.py;
-
-  meta = {
-    homepage = homepage;
-    description =
-      "Privacy-oriented browser for Desktop and Laptop computers"
-      + lib.optionalString (flavor == "origin") " (Origin variant)";
-    changelog =
-      "https://github.com/brave/brave-browser/blob/master/${changelogFile}#"
-      + lib.replaceStrings [ "." ] [ "" ] version;
-    longDescription =
-      if flavor == "origin" then
-        ''
-          Brave Origin is a stripped-down variant of the Brave browser that
-          removes most non-privacy features (rewards, wallet, AI, etc.) while
-          keeping the core privacy, adblock and Chromium-based browsing
-          experience.
-        ''
-      else
-        ''
-          Brave browser blocks the ads and trackers that slow you down,
-          chew up your bandwidth, and invade your privacy. Brave lets you
-          contribute to your favorite creators automatically.
-        '';
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [
-      uskudnik
-      jefflabonte
-      buckley310
-      rachalaraj
-    ];
-    platforms = builtins.attrNames archives;
-    mainProgram = if flavor == "origin" then "brave-origin" else "brave";
-  };
-}
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave-origin.nix b/pkgs/applications/networking/browsers/brave/packages/brave-origin.nix
deleted file mode 100644
index c6664886d526..000000000000
--- a/pkgs/applications/networking/browsers/brave/packages/brave-origin.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-# Expression generated by update.py; do not edit it by hand!
-rec {
-  pname = "brave-origin";
-  version = "1.98.63";
-  flavor = "origin";
-
-  archives = {
-    aarch64-linux = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_arm64.deb";
-      hash = "sha256-8nkMT9jDBJ1H2u6TJ4f2Hq50B8LKMN5q6Dar9TV9n4s=";
-    };
-    x86_64-linux = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
-      hash = "sha256-7b2eyO1VmShI/2iJYX+V1OnvFiW9ouWKLSJv9WBNScg=";
-    };
-    aarch64-darwin = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/Brave-Origin-arm64.dmg";
-      hash = "sha256-/7RJV8G2xczV8yHU1nGWv7Y65EOxAdPlhsUSwC/qksg=";
-    };
-  };
-}
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave.nix b/pkgs/applications/networking/browsers/brave/packages/brave.nix
deleted file mode 100644
index eabf32054165..000000000000
--- a/pkgs/applications/networking/browsers/brave/packages/brave.nix
+++ /dev/null
@@ -1,20 +0,0 @@
-# Expression generated by update.py; do not edit it by hand!
-rec {
-  pname = "brave";
-  version = "1.98.63";
-
-  archives = {
-    aarch64-linux = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_arm64.deb";
-      hash = "sha256-jQtKAVXCgQ7JwuK3VRWbmieL1R+50Nd2ynrE9C4MwvM=";
-    };
-    x86_64-linux = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-      hash = "sha256-JCJ81aklnr3FEI2zlMxZmN9aw2NfhPiDinRkp7XN3VU=";
-    };
-    aarch64-darwin = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/Brave-Browser-arm64.dmg";
-      hash = "sha256-13XmtzqQIFTu3gj2aeIFDtbDaRJfhLbEsKd0biTBV7k=";
-    };
-  };
-}
diff --git a/pkgs/applications/networking/browsers/brave/update.py b/pkgs/applications/networking/browsers/brave/update.py
deleted file mode 100755
index 1c678b580420..000000000000
--- a/pkgs/applications/networking/browsers/brave/update.py
+++ /dev/null
@@ -1,90 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i python3 -p python3
-
-import base64
-import os
-import urllib.request
-
-download_urls = {
-    "brave": {
-        "aarch64-linux": "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_arm64.deb",
-        "x86_64-linux": "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb",
-        "aarch64-darwin": "https://github.com/brave/brave-browser/releases/download/v${version}/Brave-Browser-arm64.dmg",
-    },
-    "brave-origin": {
-        "aarch64-linux": "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_arm64.deb",
-        "x86_64-linux": "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb",
-        "aarch64-darwin": "https://github.com/brave/brave-browser/releases/download/v${version}/Brave-Origin-arm64.dmg",
-    },
-}
-
-
-def wget(url):
-    res = urllib.request.urlopen(url)
-    assert res.code == 200
-    return res.read().decode("ascii")
-
-
-def sha256_to_sri(hash):
-    hash = base64.b64encode(bytes.fromhex(hash)).decode('utf-8')
-    return f"sha256-{hash}"
-
-
-def get_version(base_url):
-    # Grab version strings for each system, and make sure they all match.
-    versions = set(
-        wget(f"{base_url}{channel_platform}.version")
-        for channel_platform in [
-            "release-linux-arm64",
-            "release-linux-x64",
-            "release-macos-arm64",
-        ]
-    )
-    assert len(versions) == 1
-    return versions.pop()
-
-
-def write_package(flavor, version):
-    with open(f"packages/{flavor}.nix", "wt") as f:
-
-        print("# Expression generated by update.py; do not edit it by hand!", file=f)
-        print("rec {", file=f)
-        print(f'  pname = "{flavor}";', file=f)
-        print(f'  version = "{version}";', file=f)
-
-        if flavor == "brave-origin":
-            print('  flavor = "origin";', file=f)
-
-        print("\n  archives = {", file=f)
-
-        for arch in download_urls[flavor].keys():
-            url = download_urls[flavor][arch]
-            hashurl = url.replace("${version}", version) + ".sha256"
-            hash = sha256_to_sri(wget(hashurl).split(" ")[0])
-
-            print(f"    {arch} = {{", file=f)
-            print(f'      url = "{url}";', file=f)
-            print(f'      hash = "{hash}";', file=f)
-            print(f"    }};", file=f)
-
-        print("  };", file=f)
-        print("}", file=f)
-
-
-def main():
-    os.chdir(os.path.dirname(__file__))
-
-    brave_version = get_version(f"https://versions.brave.com/latest/")
-    origin_version = get_version(f"https://versions.brave.com/latest/origin-")
-
-    print(f"brave ver  -> {brave_version}")
-    print(f"origin ver -> {origin_version}")
-
-    write_package("brave", brave_version)
-    write_package("brave-origin", origin_version)
-
-    print("Successfully updated!")
-
-
-if __name__ == "__main__":
-    main()
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e0e9acfa280a..fec1fa659f8f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -457,6 +457,8 @@ mapAliases {
   bower2nix = throw "bower2nix has been removed as bower was removed. It is recommended to migrate to yarn."; # Added 2025-09-17
   boxfs = throw "'boxfs' has been removed, as it depends on unsupported fuse2 and unmaintained upstream"; # Added 2026-05-30
   brasero-original = throw "'brasero-original' has been renamed to/replaced by 'brasero-unwrapped'"; # Converted to throw 2025-10-27
+  brave = throw "brave has been removed from nixpkgs, as there were no committers among its maintainers to unblock security issues"; # Added 2026-11-03
+  brave-origin = throw "brave-origin has been removed from nixpkgs, as there were no committers among its maintainers to unblock security issues"; # Added 2026-11-03
   breads-ad = throw "'breads-ad' has been removed because its source is no longer available"; # Added 2025-12-20
   break-time = throw "'break-time' has been removed because it is not maintained upstream and has insecure dependencies."; # Added 2025-12-01
   breath-theme = throw "'breath-theme' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c191a4bd1d7..0977c300b83b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8041,9 +8041,6 @@ with pkgs;
 
   bitwig-studio = bitwig-studio6;
 
-  brave = (callPackage ../applications/networking/browsers/brave { }).brave;
-  brave-origin = (callPackage ../applications/networking/browsers/brave { }).brave-origin;
-
   breezy = with python3Packages; toPythonApplication breezy;
 
   # calico-felix and calico-node have not been packaged due to libbpf, linking issues
