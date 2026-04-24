From: "DreamingCodes" <me@dreaming.codes>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] brave: extract shared builder
Date: Fri, 24 Apr 2026 18:46:42 +0000
Message-ID: <513143.patch.fda21cf61ae5@nixpkgs.nixlore.dev>
In-Reply-To: <513143@nixpkgs.nixlore.dev>
References: <513143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513143/commits/fda21cf61ae57c313535bebb939b8632df84bc1c
X-GitHub-Login: Dreaming-Codes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the derivation out of pkgs/by-name/ and into a dedicated directory
so beta, nightly and origin channels can reuse the same make-brave.nix
without duplicating it. Behaviour is unchanged for the stable channel.
---
 .../networking/browsers/brave/default.nix     |   8 +
 .../networking/browsers/brave/make-brave.nix  | 318 ++++++++++++++++++
 .../browsers/brave/packages/brave.nix         |  24 ++
 .../networking/browsers/brave/update.sh       |  89 +++++
 pkgs/by-name/br/brave/make-brave.nix          | 314 -----------------
 pkgs/by-name/br/brave/package.nix             |  39 ---
 pkgs/by-name/br/brave/update.sh               |  53 ---
 pkgs/top-level/all-packages.nix               |   4 +
 8 files changed, 443 insertions(+), 406 deletions(-)
 create mode 100644 pkgs/applications/networking/browsers/brave/default.nix
 create mode 100644 pkgs/applications/networking/browsers/brave/make-brave.nix
 create mode 100644 pkgs/applications/networking/browsers/brave/packages/brave.nix
 create mode 100755 pkgs/applications/networking/browsers/brave/update.sh
 delete mode 100644 pkgs/by-name/br/brave/make-brave.nix
 delete mode 100644 pkgs/by-name/br/brave/package.nix
 delete mode 100755 pkgs/by-name/br/brave/update.sh

diff --git a/pkgs/applications/networking/browsers/brave/default.nix b/pkgs/applications/networking/browsers/brave/default.nix
new file mode 100644
index 000000000000..85bf662af5d2
--- /dev/null
+++ b/pkgs/applications/networking/browsers/brave/default.nix
@@ -0,0 +1,8 @@
+{ callPackage }:
+
+let
+  mkBrave = release: callPackage ./make-brave.nix { } (import release);
+in
+{
+  brave = mkBrave ./packages/brave.nix;
+}
diff --git a/pkgs/applications/networking/browsers/brave/make-brave.nix b/pkgs/applications/networking/browsers/brave/make-brave.nix
new file mode 100644
index 000000000000..5fcfbed63c3a
--- /dev/null
+++ b/pkgs/applications/networking/browsers/brave/make-brave.nix
@@ -0,0 +1,318 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  buildPackages,
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  cairo,
+  cups,
+  dbus,
+  dpkg,
+  expat,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  adwaita-icon-theme,
+  gsettings-desktop-schemas,
+  gtk3,
+  gtk4,
+  qt6,
+  libx11,
+  libxscrnsaver,
+  libxcomposite,
+  libxcursor,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxi,
+  libxrandr,
+  libxrender,
+  libxtst,
+  libdrm,
+  libkrb5,
+  libuuid,
+  libxkbcommon,
+  libxshmfence,
+  libgbm,
+  nspr,
+  nss,
+  pango,
+  pipewire,
+  snappy,
+  udev,
+  wayland,
+  xdg-utils,
+  coreutils,
+  libxcb,
+  zlib,
+
+  # Darwin dependencies
+  unzip,
+  makeWrapper,
+
+  # command line arguments which are always set e.g "--disable-gpu"
+  commandLineArgs ? "",
+
+  # Necessary for USB audio devices.
+  pulseSupport ? stdenv.hostPlatform.isLinux,
+  libpulseaudio,
+
+  # For GPU acceleration support on Wayland (without the lib it doesn't seem to work)
+  libGL,
+
+  # For video acceleration via VA-API (--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoEncoder)
+  libvaSupport ? stdenv.hostPlatform.isLinux,
+  libva,
+  enableVideoAcceleration ? libvaSupport,
+
+  # For Vulkan support (--enable-features=Vulkan); disabled by default as it seems to break VA-API
+  vulkanSupport ? false,
+  addDriverRunpath,
+  enableVulkan ? vulkanSupport,
+}:
+
+{
+  pname,
+  version,
+  # Map from Nix system strings ("x86_64-linux", "aarch64-darwin", ...) to
+  # the corresponding upstream `{ url, hash }` record. Encoding the per-system
+  # sources as data rather than positional arguments lets channel-specific
+  # package.nix files drop platforms that upstream hasn't published yet.
+  archives,
+}:
+
+let
+  inherit (lib)
+    optional
+    optionals
+    makeLibraryPath
+    makeSearchPathOutput
+    makeBinPath
+    optionalString
+    strings
+    escapeShellArg
+    ;
+
+  deps = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    fontconfig
+    freetype
+    gdk-pixbuf
+    glib
+    gtk3
+    gtk4
+    libdrm
+    libx11
+    libGL
+    libxkbcommon
+    libxscrnsaver
+    libxcomposite
+    libxcursor
+    libxdamage
+    libxext
+    libxfixes
+    libxi
+    libxrandr
+    libxrender
+    libxshmfence
+    libxtst
+    libuuid
+    libgbm
+    nspr
+    nss
+    pango
+    pipewire
+    udev
+    wayland
+    libxcb
+    zlib
+    snappy
+    libkrb5
+    qt6.qtbase
+  ]
+  ++ optional pulseSupport libpulseaudio
+  ++ optional libvaSupport libva;
+
+  rpath = makeLibraryPath deps + ":" + makeSearchPathOutput "lib" "lib64" deps;
+  binpath = makeBinPath deps;
+
+  enableFeatures =
+    optionals enableVideoAcceleration [
+      "AcceleratedVideoDecodeLinuxGL"
+      "AcceleratedVideoEncoder"
+    ]
+    ++ optional enableVulkan "Vulkan";
+
+  disableFeatures = [
+    "OutdatedBuildDetector"
+  ] # disable automatic updates
+  # The feature disable is needed for VAAPI to work correctly: https://github.com/brave/brave-browser/issues/20935
+  ++ optionals enableVideoAcceleration [ "UseChromeOSDirectVideoDecoder" ];
+
+  archive =
+    assert lib.assertMsg (builtins.hasAttr stdenv.hostPlatform.system archives)
+      "${pname} is not available for ${stdenv.hostPlatform.system}";
+    archives.${stdenv.hostPlatform.system};
+in
+stdenv.mkDerivation {
+  inherit pname version;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl { inherit (archive) url hash; };
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontPatchELF = true;
+  doInstallCheck = stdenv.hostPlatform.isLinux;
+
+  nativeBuildInputs =
+    lib.optionals stdenv.hostPlatform.isLinux [
+      dpkg
+      # override doesn't preserve splicing https://github.com/NixOS/nixpkgs/issues/132651
+      # Has to use `makeShellWrapper` from `buildPackages` even though `makeShellWrapper` from the inputs is spliced because `propagatedBuildInputs` would pick the wrong one because of a different offset.
+      (buildPackages.wrapGAppsHook3.override { makeWrapper = buildPackages.makeShellWrapper; })
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      unzip
+      makeWrapper
+    ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    # needed for GSETTINGS_SCHEMAS_PATH
+    glib
+    gsettings-desktop-schemas
+    gtk3
+    gtk4
+
+    # needed for XDG_ICON_DIRS
+    adwaita-icon-theme
+  ];
+
+  installPhase =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      runHook preInstall
+
+      mkdir -p $out $out/bin
+
+      cp -R usr/share $out
+      cp -R opt/ $out/opt
+
+      export BINARYWRAPPER=$out/opt/brave.com/brave/brave-browser
+
+      # Fix path to bash in $BINARYWRAPPER
+      substituteInPlace $BINARYWRAPPER \
+          --replace-fail /bin/bash ${stdenv.shell} \
+          --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
+
+      ln -sf $BINARYWRAPPER $out/bin/brave
+
+      for exe in $out/opt/brave.com/brave/{brave,chrome_crashpad_handler}; do
+          patchelf \
+              --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+              --set-rpath "${rpath}" $exe
+      done
+
+      # Fix paths
+      substituteInPlace $out/share/applications/{brave-browser,com.brave.Browser}.desktop \
+          --replace-fail /usr/bin/brave-browser-stable $out/bin/brave
+      substituteInPlace $out/share/gnome-control-center/default-apps/brave-browser.xml \
+          --replace-fail /opt/brave.com $out/opt/brave.com
+      substituteInPlace $out/opt/brave.com/brave/default-app-block \
+          --replace-fail /opt/brave.com $out/opt/brave.com
+
+      # Correct icons location
+      icon_sizes=("16" "24" "32" "48" "64" "128" "256")
+
+      for icon in ''${icon_sizes[*]}
+      do
+          mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps
+          ln -s $out/opt/brave.com/brave/product_logo_$icon.png $out/share/icons/hicolor/$icon\x$icon/apps/brave-browser.png
+      done
+
+      # Replace xdg-settings and xdg-mime
+      ln -sf ${xdg-utils}/bin/xdg-settings $out/opt/brave.com/brave/xdg-settings
+      ln -sf ${xdg-utils}/bin/xdg-mime $out/opt/brave.com/brave/xdg-mime
+
+      runHook postInstall
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      runHook preInstall
+
+      mkdir -p $out/{Applications,bin}
+
+      cp -r . "$out/Applications/Brave Browser.app"
+
+      makeWrapper "$out/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" $out/bin/brave
+
+      runHook postInstall
+    '';
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    # Add command line args to wrapGApp.
+    gappsWrapperArgs+=(
+      --prefix LD_LIBRARY_PATH : ${rpath}
+      --prefix PATH : ${binpath}
+      --suffix PATH : ${
+        lib.makeBinPath [
+          xdg-utils
+          coreutils
+        ]
+      }
+      --set CHROME_WRAPPER ${pname}
+      ${optionalString (enableFeatures != [ ]) ''
+        --add-flags "--enable-features=${strings.concatStringsSep "," enableFeatures}\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+,WaylandWindowDecorations --enable-wayland-ime=true}}"
+      ''}
+      ${optionalString (disableFeatures != [ ]) ''
+        --add-flags "--disable-features=${strings.concatStringsSep "," disableFeatures}"
+      ''}
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto}}"
+      ${optionalString vulkanSupport ''
+        --prefix XDG_DATA_DIRS  : "${addDriverRunpath.driverLink}/share"
+      ''}
+      --add-flags ${escapeShellArg commandLineArgs}
+    )
+  '';
+
+  installCheckPhase = ''
+    # Bypass upstream wrapper which suppresses errors
+    $out/opt/brave.com/brave/brave --version
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    homepage = "https://brave.com/";
+    description = "Privacy-oriented browser for Desktop and Laptop computers";
+    changelog =
+      "https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP.md#"
+      + lib.replaceStrings [ "." ] [ "" ] version;
+    longDescription = ''
+      Brave browser blocks the ads and trackers that slow you down,
+      chew up your bandwidth, and invade your privacy. Brave lets you
+      contribute to your favorite creators automatically.
+    '';
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      uskudnik
+      jefflabonte
+      nasirhm
+      buckley310
+    ];
+    platforms = builtins.attrNames archives;
+    mainProgram = pname;
+  };
+}
diff --git a/pkgs/applications/networking/browsers/brave/packages/brave.nix b/pkgs/applications/networking/browsers/brave/packages/brave.nix
new file mode 100644
index 000000000000..dddbbdfdec5a
--- /dev/null
+++ b/pkgs/applications/networking/browsers/brave/packages/brave.nix
@@ -0,0 +1,24 @@
+# Expression generated by update.sh; do not edit it by hand!
+rec {
+  pname = "brave";
+  version = "1.91.168";
+
+  archives = {
+    aarch64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_arm64.deb";
+      hash = "sha256-lH1AvdAkhpQtaGdMtbKfnm8bA4w5DpgM7fEEWsSVcoA=";
+    };
+    x86_64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
+      hash = "sha256-5xW0HhDM9cgh7h0hQ+B0NxaHw7DObLSXzgwixo+jNtc=";
+    };
+    aarch64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-v${version}-darwin-arm64.zip";
+      hash = "sha256-kE4/GSEL4dDTy4aqqg6JqyzNIlCcIDGdPxAgCAPEN3Q=";
+    };
+    x86_64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-v${version}-darwin-x64.zip";
+      hash = "sha256-ocRwDMegXcGMFRQSVVTNjT/OlHlNiTHYCjHWJSaz1Z8=";
+    };
+  };
+}
diff --git a/pkgs/applications/networking/browsers/brave/update.sh b/pkgs/applications/networking/browsers/brave/update.sh
new file mode 100755
index 000000000000..e12adc3bf379
--- /dev/null
+++ b/pkgs/applications/networking/browsers/brave/update.sh
@@ -0,0 +1,89 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl nix jq
+# shellcheck shell=bash
+#
+# Regenerates pkgs/applications/networking/browsers/brave/packages/*.nix.
+#
+# Stable Brave is resolved via GitHub's /releases/latest endpoint, which by
+# definition skips drafts and prereleases. Upstream tags a release either as
+# stable, beta or nightly depending on which channel's builds it ships; there
+# is no reliable signal in the release metadata beyond the asset filenames,
+# so we identify each asset by its deterministic name pattern.
+
+set -euo pipefail
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
+
+GH_AUTH=(${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"})
+REPO="brave/brave-browser"
+
+sri_hash() {
+  nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "$1")"
+}
+
+# Emits a `<platform> = { url = ...; hash = ...; };` block if the release has
+# an asset matching the given filename template. The generated Nix keeps
+# `${version}` interpolations so subsequent bumps only refresh hashes.
+#
+# $1: release JSON (single object)
+# $2: version (tag without leading "v")
+# $3: asset filename template with literal ${version} placeholders
+# $4: platform key to emit
+emit_archive_entry() {
+  local releaseJson="$1" version="$2" template="$3" platform="$4"
+  local name="${template//\$\{version\}/$version}"
+
+  if ! jq -e --arg n "$name" '.assets | map(.name) | index($n) != null' \
+         <<<"$releaseJson" > /dev/null; then
+    return 0
+  fi
+
+  local url="https://github.com/${REPO}/releases/download/v${version}/${name}"
+  local hash
+  hash="$(sri_hash "$url")"
+
+  cat <<EOF
+    ${platform} = {
+      url = "https://github.com/${REPO}/releases/download/v\${version}/${template}";
+      hash = "${hash}";
+    };
+EOF
+}
+
+# Writes pkgs/.../packages/<pname>.nix for one (pname, release) pair.
+#
+# $1: pname (e.g. "brave")
+# $2: release JSON object
+# $3: Linux .deb filename stem (e.g. "brave-browser")
+# $4: macOS .zip filename stem (always "brave" for the regular browser; each
+#     release tag uniquely identifies the channel)
+write_package_nix() {
+  local pname="$1" releaseJson="$2" debStem="$3" darwinStem="$4"
+
+  local version
+  version="$(jq -r '.tag_name | ltrimstr("v")' <<<"$releaseJson")"
+  echo "=> ${pname}: ${version}" >&2
+
+  local outFile="${SCRIPT_DIR}/packages/${pname}.nix"
+  {
+    echo '# Expression generated by update.sh; do not edit it by hand!'
+    # `rec` so ${version} can be referenced from inside `archives` URLs.
+    echo 'rec {'
+    echo "  pname = \"${pname}\";"
+    echo "  version = \"${version}\";"
+    echo ''
+    echo '  archives = {'
+    emit_archive_entry "$releaseJson" "$version" "${debStem}_\${version}_arm64.deb"      "aarch64-linux"
+    emit_archive_entry "$releaseJson" "$version" "${debStem}_\${version}_amd64.deb"      "x86_64-linux"
+    emit_archive_entry "$releaseJson" "$version" "${darwinStem}-v\${version}-darwin-arm64.zip" "aarch64-darwin"
+    emit_archive_entry "$releaseJson" "$version" "${darwinStem}-v\${version}-darwin-x64.zip"   "x86_64-darwin"
+    echo '  };'
+    echo '}'
+  } > "$outFile"
+}
+
+# Stable: GitHub's /releases/latest endpoint always points at the newest
+# non-prerelease, non-draft release, which matches the stable channel.
+stableJson="$(curl --fail -s "${GH_AUTH[@]}" \
+  "https://api.github.com/repos/${REPO}/releases/latest")"
+write_package_nix "brave" "$stableJson" "brave-browser" "brave"
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
deleted file mode 100644
index 497820c9f4cf..000000000000
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ /dev/null
@@ -1,314 +0,0 @@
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
-  pipewire,
-  snappy,
-  udev,
-  wayland,
-  xdg-utils,
-  coreutils,
-  libxcb,
-  zlib,
-
-  # Darwin dependencies
-  unzip,
-  makeWrapper,
-
-  # command line arguments which are always set e.g "--disable-gpu"
-  commandLineArgs ? "",
-
-  # Necessary for USB audio devices.
-  pulseSupport ? stdenv.hostPlatform.isLinux,
-  libpulseaudio,
-
-  # For GPU acceleration support on Wayland (without the lib it doesn't seem to work)
-  libGL,
-
-  # For video acceleration via VA-API (--enable-features=AcceleratedVideoDecodeLinuxGL,AcceleratedVideoEncoder)
-  libvaSupport ? stdenv.hostPlatform.isLinux,
-  libva,
-  enableVideoAcceleration ? libvaSupport,
-
-  # For Vulkan support (--enable-features=Vulkan); disabled by default as it seems to break VA-API
-  vulkanSupport ? false,
-  addDriverRunpath,
-  enableVulkan ? vulkanSupport,
-}:
-
-{
-  pname,
-  version,
-  hash,
-  url,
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
-    pipewire
-    udev
-    wayland
-    libxcb
-    zlib
-    snappy
-    libkrb5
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
-in
-stdenv.mkDerivation {
-  inherit pname version;
-
-  src = fetchurl {
-    inherit url hash;
-  };
-
-  dontConfigure = true;
-  dontBuild = true;
-  dontPatchELF = true;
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
-      unzip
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
-      export BINARYWRAPPER=$out/opt/brave.com/brave/brave-browser
-
-      # Fix path to bash in $BINARYWRAPPER
-      substituteInPlace $BINARYWRAPPER \
-          --replace-fail /bin/bash ${stdenv.shell} \
-          --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
-
-      ln -sf $BINARYWRAPPER $out/bin/brave
-
-      for exe in $out/opt/brave.com/brave/{brave,chrome_crashpad_handler}; do
-          patchelf \
-              --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
-              --set-rpath "${rpath}" $exe
-      done
-
-      # Fix paths
-      substituteInPlace $out/share/applications/{brave-browser,com.brave.Browser}.desktop \
-          --replace-fail /usr/bin/brave-browser-stable $out/bin/brave
-      substituteInPlace $out/share/gnome-control-center/default-apps/brave-browser.xml \
-          --replace-fail /opt/brave.com $out/opt/brave.com
-      substituteInPlace $out/opt/brave.com/brave/default-app-block \
-          --replace-fail /opt/brave.com $out/opt/brave.com
-
-      # Correct icons location
-      icon_sizes=("16" "24" "32" "48" "64" "128" "256")
-
-      for icon in ''${icon_sizes[*]}
-      do
-          mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps
-          ln -s $out/opt/brave.com/brave/product_logo_$icon.png $out/share/icons/hicolor/$icon\x$icon/apps/brave-browser.png
-      done
-
-      # Replace xdg-settings and xdg-mime
-      ln -sf ${xdg-utils}/bin/xdg-settings $out/opt/brave.com/brave/xdg-settings
-      ln -sf ${xdg-utils}/bin/xdg-mime $out/opt/brave.com/brave/xdg-mime
-
-      runHook postInstall
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      runHook preInstall
-
-      mkdir -p $out/{Applications,bin}
-
-      cp -r . "$out/Applications/Brave Browser.app"
-
-      makeWrapper "$out/Applications/Brave Browser.app/Contents/MacOS/Brave Browser" $out/bin/brave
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
-      ${optionalString vulkanSupport ''
-        --prefix XDG_DATA_DIRS  : "${addDriverRunpath.driverLink}/share"
-      ''}
-      --add-flags ${escapeShellArg commandLineArgs}
-    )
-  '';
-
-  installCheckPhase = ''
-    # Bypass upstream wrapper which suppresses errors
-    $out/opt/brave.com/brave/brave --version
-  '';
-
-  passthru.updateScript = ./update.sh;
-
-  meta = {
-    homepage = "https://brave.com/";
-    description = "Privacy-oriented browser for Desktop and Laptop computers";
-    changelog =
-      "https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP.md#"
-      + lib.replaceStrings [ "." ] [ "" ] version;
-    longDescription = ''
-      Brave browser blocks the ads and trackers that slow you down,
-      chew up your bandwidth, and invade your privacy. Brave lets you
-      contribute to your favorite creators automatically.
-    '';
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [
-      uskudnik
-      jefflabonte
-      nasirhm
-      buckley310
-    ];
-    platforms = [
-      "aarch64-linux"
-      "x86_64-linux"
-      "aarch64-darwin"
-      "x86_64-darwin"
-    ];
-    mainProgram = "brave";
-  };
-}
diff --git a/pkgs/by-name/br/brave/package.nix b/pkgs/by-name/br/brave/package.nix
deleted file mode 100644
index 508e2f4d5612..000000000000
--- a/pkgs/by-name/br/brave/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-# Expression generated by update.sh; do not edit it by hand!
-{ stdenv, callPackage, ... }@args:
-
-let
-  pname = "brave";
-  version = "1.91.168";
-
-  allArchives = {
-    aarch64-linux = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_arm64.deb";
-      hash = "sha256-lH1AvdAkhpQtaGdMtbKfnm8bA4w5DpgM7fEEWsSVcoA=";
-    };
-    x86_64-linux = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
-      hash = "sha256-5xW0HhDM9cgh7h0hQ+B0NxaHw7DObLSXzgwixo+jNtc=";
-    };
-    aarch64-darwin = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-v${version}-darwin-arm64.zip";
-      hash = "sha256-kE4/GSEL4dDTy4aqqg6JqyzNIlCcIDGdPxAgCAPEN3Q=";
-    };
-    x86_64-darwin = {
-      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-v${version}-darwin-x64.zip";
-      hash = "sha256-ocRwDMegXcGMFRQSVVTNjT/OlHlNiTHYCjHWJSaz1Z8=";
-    };
-  };
-
-  archive =
-    if builtins.hasAttr stdenv.system allArchives then
-      allArchives.${stdenv.system}
-    else
-      throw "Unsupported platform.";
-
-in
-callPackage ./make-brave.nix (removeAttrs args [ "callPackage" ]) (
-  archive
-  // {
-    inherit pname version;
-  }
-)
diff --git a/pkgs/by-name/br/brave/update.sh b/pkgs/by-name/br/brave/update.sh
deleted file mode 100755
index f806154aa9dc..000000000000
--- a/pkgs/by-name/br/brave/update.sh
+++ /dev/null
@@ -1,53 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl gnused nix jq
-
-SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
-
-latestVersion="$(curl --fail -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/brave/brave-browser/releases/latest" | jq -r '.tag_name' | sed 's/^v//')"
-
-hashAarch64="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-browser_${latestVersion}_arm64.deb")")"
-hashAmd64="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-browser_${latestVersion}_amd64.deb")")"
-hashAarch64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-v${latestVersion}-darwin-arm64.zip")")"
-hashAmd64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-v${latestVersion}-darwin-x64.zip")")"
-
-cat > $SCRIPT_DIR/package.nix << EOF
-# Expression generated by update.sh; do not edit it by hand!
-{ stdenv, callPackage, ... }@args:
-
-let
-  pname = "brave";
-  version = "${latestVersion}";
-
-  allArchives = {
-    aarch64-linux = {
-      url = "https://github.com/brave/brave-browser/releases/download/v\${version}/brave-browser_\${version}_arm64.deb";
-      hash = "${hashAarch64}";
-    };
-    x86_64-linux = {
-      url = "https://github.com/brave/brave-browser/releases/download/v\${version}/brave-browser_\${version}_amd64.deb";
-      hash = "${hashAmd64}";
-    };
-    aarch64-darwin = {
-      url = "https://github.com/brave/brave-browser/releases/download/v\${version}/brave-v\${version}-darwin-arm64.zip";
-      hash = "${hashAarch64Darwin}";
-    };
-    x86_64-darwin = {
-      url = "https://github.com/brave/brave-browser/releases/download/v\${version}/brave-v\${version}-darwin-x64.zip";
-      hash = "${hashAmd64Darwin}";
-    };
-  };
-
-  archive =
-    if builtins.hasAttr stdenv.system allArchives then
-      allArchives.\${stdenv.system}
-    else
-      throw "Unsupported platform.";
-
-in
-callPackage ./make-brave.nix (removeAttrs args [ "callPackage" ]) (
-  archive
-  // {
-    inherit pname version;
-  }
-)
-EOF
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 024d7bdd823f..bf0e69ff78cf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8805,6 +8805,10 @@ with pkgs;
 
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or { });
 
+  inherit (callPackage ../applications/networking/browsers/brave { })
+    brave
+    ;
+
   cni = callPackage ../applications/networking/cluster/cni { };
   cni-plugins = callPackage ../applications/networking/cluster/cni/plugins.nix { };
 
