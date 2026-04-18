From: "WitteShadovv" <26429638+WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brave-origin: init at 1.91.157
Date: Sat, 18 Apr 2026 10:37:18 +0000
Message-ID: <511131.patch.2b8106a310a3@nixpkgs.nixlore.dev>
In-Reply-To: <511131@nixpkgs.nixlore.dev>
References: <511131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511131/commits/2b8106a310a3ac7cb6bc97437d133c4042505e49
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brave-origin/make-brave.nix | 314 ++++++++++++++++++++
 pkgs/by-name/br/brave-origin/package.nix    |  27 ++
 pkgs/by-name/br/brave-origin/update.sh      | 107 +++++++
 3 files changed, 448 insertions(+)
 create mode 100644 pkgs/by-name/br/brave-origin/make-brave.nix
 create mode 100644 pkgs/by-name/br/brave-origin/package.nix
 create mode 100755 pkgs/by-name/br/brave-origin/update.sh

diff --git a/pkgs/by-name/br/brave-origin/make-brave.nix b/pkgs/by-name/br/brave-origin/make-brave.nix
new file mode 100644
index 000000000000..6fc1a16e4148
--- /dev/null
+++ b/pkgs/by-name/br/brave-origin/make-brave.nix
@@ -0,0 +1,314 @@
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
+  packagePath = "brave-origin-beta";
+  appName = "Brave Origin Beta";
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
+      (buildPackages.wrapGAppsHook3.override {
+        makeWrapper = buildPackages.makeShellWrapper;
+      })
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
+      export BINARYWRAPPER=$out/opt/brave.com/${packagePath}/${packagePath}
+
+      # Fix path to bash in $BINARYWRAPPER
+      substituteInPlace $BINARYWRAPPER \
+          --replace-fail /bin/bash ${stdenv.shell} \
+          --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
+
+      ln -sf $BINARYWRAPPER $out/bin/brave-origin
+
+      for exe in $out/opt/brave.com/${packagePath}/{brave,chrome_crashpad_handler}; do
+          patchelf \
+              --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
+              --set-rpath "${rpath}" $exe
+      done
+
+      # Fix paths
+      substituteInPlace $out/share/applications/{brave-origin-beta,com.brave.Origin.beta}.desktop \
+          --replace-fail /usr/bin/brave-origin-beta $out/bin/brave-origin
+      substituteInPlace $out/share/gnome-control-center/default-apps/brave-origin-beta.xml \
+          --replace-fail /opt/brave.com $out/opt/brave.com
+      substituteInPlace $out/opt/brave.com/${packagePath}/default-app-block \
+          --replace-fail /opt/brave.com $out/opt/brave.com
+
+      # Correct icons location
+      icon_sizes=("16" "24" "32" "48" "64" "128" "256")
+
+      for icon in ''${icon_sizes[*]}
+      do
+          mkdir -p $out/share/icons/hicolor/$icon\x$icon/apps
+          ln -s $out/opt/brave.com/${packagePath}/product_logo_''${icon}_beta.png $out/share/icons/hicolor/$icon\x$icon/apps/brave-origin-beta.png
+      done
+
+      # Replace xdg-settings and xdg-mime
+      ln -sf ${xdg-utils}/bin/xdg-settings $out/opt/brave.com/${packagePath}/xdg-settings
+      ln -sf ${xdg-utils}/bin/xdg-mime $out/opt/brave.com/${packagePath}/xdg-mime
+
+      runHook postInstall
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      runHook preInstall
+
+      mkdir -p $out/{Applications,bin}
+
+      cp -r . "$out/Applications/${appName}.app"
+
+      makeWrapper "$out/Applications/${appName}.app/Contents/MacOS/${appName}" $out/bin/brave-origin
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
+    $out/opt/brave.com/${packagePath}/brave --version
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    homepage = "https://brave.com/origin/download-beta/";
+    description = "Privacy-oriented browser for Desktop and Laptop computers";
+    changelog =
+      "https://github.com/brave/brave-browser/blob/master/CHANGELOG_DESKTOP_ORIGIN.md#"
+      + lib.replaceStrings [ "." ] [ "" ] version;
+    longDescription = ''
+      Brave browser blocks the ads and trackers that slow you down,
+      chew up your bandwidth, and invade your privacy. Brave lets you
+      contribute to your favorite creators automatically.
+    '';
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ WitteShadovv ];
+    platforms = builtins.attrNames archives;
+    mainProgram = "brave-origin";
+  };
+}
diff --git a/pkgs/by-name/br/brave-origin/package.nix b/pkgs/by-name/br/brave-origin/package.nix
new file mode 100644
index 000000000000..ca0185bc3424
--- /dev/null
+++ b/pkgs/by-name/br/brave-origin/package.nix
@@ -0,0 +1,27 @@
+# Expression generated by update.sh; do not edit it by hand!
+{ stdenv, callPackage, ... }@args:
+
+let
+  pname = "brave-origin";
+  version = "1.91.157";
+
+  allArchives = {
+    x86_64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
+      hash = "sha256-mLIEt8P+Auo06rNYOP/EsjsSGiM1pPiQxvrE8YbOEYY=";
+    };
+    aarch64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-v${version}-darwin-arm64.zip";
+      hash = "sha256-M58xB5zmRIRnkdFL51c4YdL1YdX6AyL6O1WgXcAHnME=";
+    };
+    x86_64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-v${version}-darwin-x64.zip";
+      hash = "sha256-/yfOjyxujO4FmDtN7TphWJBusRWuIKEC0/ojt6zBD2Y=";
+    };
+  };
+
+in
+callPackage ./make-brave.nix (removeAttrs args [ "callPackage" ]) {
+  inherit pname version;
+  archives = allArchives;
+}
diff --git a/pkgs/by-name/br/brave-origin/update.sh b/pkgs/by-name/br/brave-origin/update.sh
new file mode 100755
index 000000000000..227fc892c025
--- /dev/null
+++ b/pkgs/by-name/br/brave-origin/update.sh
@@ -0,0 +1,107 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl nix jq
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" &>/dev/null && pwd)"
+
+releasesJson="$(curl --fail -s ${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} "https://api.github.com/repos/brave/brave-browser/releases?per_page=20")"
+
+releaseJson="$(
+  jq -c '
+    map(
+      select(.prerelease)
+      | .tag_name as $tag
+      | .assets as $assets
+      | select(any($assets[]?.name; . == ("brave-origin-beta_" + ($tag | ltrimstr("v")) + "_amd64.deb")))
+    )
+    | first
+  ' <<<"$releasesJson"
+)"
+
+latestVersion="$(jq -r '.tag_name | ltrimstr("v")' <<<"$releaseJson")"
+
+if [[ -z "$latestVersion" || "$latestVersion" == "null" ]]; then
+  echo "Could not determine latest brave-origin version." >&2
+  exit 1
+fi
+
+hasAsset() {
+  jq -e --arg name "$1" 'any(.assets[]?.name; . == $name)' <<<"$releaseJson" >/dev/null
+}
+
+requireAsset() {
+  if ! hasAsset "$1"; then
+    echo "Missing expected asset: $1" >&2
+    exit 1
+  fi
+}
+
+requireAsset "brave-origin-beta_${latestVersion}_amd64.deb"
+
+if hasAsset "brave-origin-beta_${latestVersion}_arm64.deb"; then
+  hashAarch64="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-beta_${latestVersion}_arm64.deb")")"
+fi
+
+hashAmd64="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-beta_${latestVersion}_amd64.deb")")"
+
+if hasAsset "brave-origin-v${latestVersion}-darwin-arm64.zip"; then
+  hashAarch64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-v${latestVersion}-darwin-arm64.zip")")"
+fi
+
+if hasAsset "brave-origin-v${latestVersion}-darwin-x64.zip"; then
+  hashAmd64Darwin="$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url --type sha256 "https://github.com/brave/brave-browser/releases/download/v${latestVersion}/brave-origin-v${latestVersion}-darwin-x64.zip")")"
+fi
+
+cat >"$SCRIPT_DIR/package.nix" <<EOF
+# Expression generated by update.sh; do not edit it by hand!
+{ stdenv, callPackage, ... }@args:
+
+let
+  pname = "brave-origin";
+  version = "${latestVersion}";
+
+  allArchives = {
+EOF
+
+if hasAsset "brave-origin-beta_${latestVersion}_arm64.deb"; then
+  cat >>"$SCRIPT_DIR/package.nix" <<EOF
+    aarch64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v\${version}/brave-origin-beta_\${version}_arm64.deb";
+      hash = "${hashAarch64}";
+    };
+EOF
+fi
+
+cat >>"$SCRIPT_DIR/package.nix" <<EOF
+    x86_64-linux = {
+      url = "https://github.com/brave/brave-browser/releases/download/v\${version}/brave-origin-beta_\${version}_amd64.deb";
+      hash = "${hashAmd64}";
+    };
+EOF
+
+if hasAsset "brave-origin-v${latestVersion}-darwin-arm64.zip"; then
+  cat >>"$SCRIPT_DIR/package.nix" <<EOF
+    aarch64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v\${version}/brave-origin-v\${version}-darwin-arm64.zip";
+      hash = "${hashAarch64Darwin}";
+    };
+EOF
+fi
+
+if hasAsset "brave-origin-v${latestVersion}-darwin-x64.zip"; then
+  cat >>"$SCRIPT_DIR/package.nix" <<EOF
+    x86_64-darwin = {
+      url = "https://github.com/brave/brave-browser/releases/download/v\${version}/brave-origin-v\${version}-darwin-x64.zip";
+      hash = "${hashAmd64Darwin}";
+    };
+EOF
+fi
+
+cat >>"$SCRIPT_DIR/package.nix" <<EOF
+  };
+
+in
+callPackage ./make-brave.nix (removeAttrs args [ "callPackage" ]) {
+  inherit pname version;
+  archives = allArchives;
+}
+EOF
