From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] :mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 19:06:25 +0000
Message-ID: <503470.patch.793131bb17e9@nixpkgs.nixlore.dev>
In-Reply-To: <503470@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470/commits/793131bb17e95b422e7f23e630b3dfe7248f481f
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit rewrites the mullvad-browser package to be built from
source. A great help was the build script in guix [1], seemingly the
only other distro that builds this package from source.  The original
package is renamed to mullvad-browser-bin. I thought people might want
to keep it to ensure it matches upstream in all regards affecting
browser fingerprinting. But we can also drop it.

It mostly just uses buildMozillaMach with settings that should mostly
match upstream. To fix font rendering and use the font fingerprinting
protection, all fonts are copied from the prebuilt release (retrieving
them from the original sources is more work).  The update script works
(with it, I made the update to 15.0.8 today), but it depends on a
freshly merged feature not yet available in a release nor nixpkgs [2].
I originally fetched the source tarball from cdn.mullvad.org and the
other mirrors, but it complicates the update script, so it uses GitHub
now.

This package lacks language support besides en-US. I attempted to
provide the correct files, but was blocked by the seeming lack of
support by buildMozillaMach for it.

This work is planned to be extended to also offer a source-built package
for tor-browser.

[1] https://codeberg.org/guix/guix/src/branch/master/gnu/packages/tor-browsers.scm
[2] https://github.com/Mic92/nix-update/pull/561
---
 .../mu/mullvad-browser-bin/package.nix        | 324 ++++++++++++++++++
 .../by-name/mu/mullvad-browser-bin/update.nix |  74 ++++
 .../mu/mullvad-browser-unwrapped/package.nix  | 155 +++++++++
 pkgs/by-name/mu/mullvad-browser/package.nix   | 321 -----------------
 pkgs/by-name/mu/mullvad-browser/update.nix    |  74 ----
 pkgs/top-level/all-packages.nix               |   2 +
 6 files changed, 555 insertions(+), 395 deletions(-)
 create mode 100644 pkgs/by-name/mu/mullvad-browser-bin/package.nix
 create mode 100644 pkgs/by-name/mu/mullvad-browser-bin/update.nix
 create mode 100644 pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
 delete mode 100644 pkgs/by-name/mu/mullvad-browser/package.nix
 delete mode 100644 pkgs/by-name/mu/mullvad-browser/update.nix

diff --git a/pkgs/by-name/mu/mullvad-browser-bin/package.nix b/pkgs/by-name/mu/mullvad-browser-bin/package.nix
new file mode 100644
index 000000000000..c1db4fccc1fd
--- /dev/null
+++ b/pkgs/by-name/mu/mullvad-browser-bin/package.nix
@@ -0,0 +1,324 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  makeDesktopItem,
+  copyDesktopItems,
+  makeWrapper,
+  writeText,
+  wrapGAppsHook3,
+  autoPatchelfHook,
+  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
+  callPackage,
+
+  atk,
+  cairo,
+  dbus,
+  dbus-glib,
+  fontconfig,
+  freetype,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libxcb,
+  libx11,
+  libxext,
+  libxrender,
+  libxt,
+  libxtst,
+  libgbm,
+  pango,
+  pciutils,
+  zlib,
+
+  libnotifySupport ? stdenv.hostPlatform.isLinux,
+  libnotify,
+
+  waylandSupport ? stdenv.hostPlatform.isLinux,
+  libxkbcommon,
+  libdrm,
+  libGL,
+
+  mediaSupport ? true,
+  ffmpeg_7,
+
+  audioSupport ? mediaSupport,
+
+  pipewireSupport ? audioSupport,
+  pipewire,
+
+  pulseaudioSupport ? audioSupport,
+  libpulseaudio,
+  apulse,
+  alsa-lib,
+
+  libvaSupport ? mediaSupport,
+  libva,
+
+  # Extra preferences
+  extraPrefs ? "",
+}:
+
+let
+  libPath = lib.makeLibraryPath (
+    [
+      alsa-lib
+      atk
+      cairo
+      dbus
+      dbus-glib
+      fontconfig
+      freetype
+      gdk-pixbuf
+      glib
+      gtk3
+      libxcb
+      libx11
+      libxext
+      libxrender
+      libxt
+      libxtst
+      libgbm
+      pango
+      pciutils
+      stdenv.cc.cc
+      stdenv.cc.libc
+      zlib
+    ]
+    ++ lib.optionals libnotifySupport [ libnotify ]
+    ++ lib.optionals waylandSupport [
+      libxkbcommon
+      libdrm
+      libGL
+    ]
+    ++ lib.optionals pipewireSupport [ pipewire ]
+    ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
+    ++ lib.optionals libvaSupport [ libva ]
+    ++ lib.optionals mediaSupport [ ffmpeg_7 ]
+  );
+
+  version = "15.0.10";
+
+  sources = {
+    x86_64-linux = fetchurl {
+      urls = [
+        "https://cdn.mullvad.net/browser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+        "https://github.com/mullvad/mullvad-browser/releases/download/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+        "https://archive.torproject.org/tor-package-archive/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+        "https://dist.torproject.org/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+        "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+        "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+      ];
+      hash = "sha256-1XUWPS7GZ+V9iHRGuNGpFxCP0IKPdMIUt3rLLsD4yQ8=";
+    };
+  };
+
+  distributionIni = writeText "distribution.ini" (
+    lib.generators.toINI { } {
+      # Some light branding indicating this build uses our distro preferences
+      Global = {
+        id = "nixos";
+        version = "1.0";
+        about = "Mullvad Browser for NixOS";
+      };
+    }
+  );
+
+  policiesJson = writeText "policies.json" (
+    builtins.toJSON {
+      policies.DisableAppUpdate = true;
+    }
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "mullvad-browser";
+  inherit version;
+
+  src =
+    sources.${stdenv.hostPlatform.system}
+      or (throw "unsupported system: ${stdenv.hostPlatform.system}");
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    patchelfUnstable
+    copyDesktopItems
+    makeWrapper
+    wrapGAppsHook3
+  ];
+  buildInputs = [
+    gtk3
+    alsa-lib
+    dbus-glib
+    libxtst
+  ];
+
+  # Firefox uses "relrhack" to manually process relocations from a fixed offset
+  patchelfFlags = [ "--no-clobber-old-sections" ];
+
+  preferLocalBuild = true;
+  allowSubstitutes = false;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "mullvad-browser";
+      exec = "mullvad-browser %U";
+      icon = "mullvad-browser";
+      desktopName = "Mullvad Browser";
+      genericName = "Web Browser";
+      comment = meta.description;
+      categories = [
+        "Network"
+        "WebBrowser"
+        "Security"
+      ];
+      mimeTypes = [
+        "text/html"
+        "text/xml"
+        "application/xhtml+xml"
+        "application/vnd.mozilla.xul+xml"
+        "x-scheme-handler/http"
+        "x-scheme-handler/https"
+      ];
+    })
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    # For convenience ...
+    MB_IN_STORE=$out/share/mullvad-browser
+
+    # Unpack & enter
+    mkdir -p "$MB_IN_STORE"
+    tar xf "$src" -C "$MB_IN_STORE" --strip-components=2
+    pushd "$MB_IN_STORE"
+
+    # Set ELF interpreter
+    autoPatchelf mullvadbrowser.real
+
+    # mullvadbrowser is a wrapper that checks for a more recent libstdc++ & appends it to the ld path
+    mv mullvadbrowser.real mullvadbrowser
+
+    # store state at `~/.mullvad` instead of relative to executable
+    touch "$MB_IN_STORE/system-install"
+
+    # Add bundled libraries to libPath.
+    libPath=${libPath}:$MB_IN_STORE
+
+    # apulse uses a non-standard library path.  For now special-case it.
+    ${lib.optionalString (audioSupport && !pulseaudioSupport) ''
+      libPath=${apulse}/lib/apulse:$libPath
+    ''}
+
+    # Prepare for autoconfig.
+    #
+    # See https://developer.mozilla.org/en-US/Firefox/Enterprise_deployment
+    cat >defaults/pref/autoconfig.js <<EOF
+    //
+    pref("general.config.filename", "mozilla.cfg");
+    pref("general.config.obscure_value", 0);
+    EOF
+
+    # Hard-coded Firefox preferences.
+    cat >mozilla.cfg <<EOF
+    // First line must be a comment
+
+    // Reset pref that captures store paths.
+    clearPref("extensions.xpiState");
+
+    // Stop obnoxious first-run redirection.
+    lockPref("noscript.firstRunRedirection", false);
+
+    // Allow sandbox access to sound devices if using ALSA directly
+    ${
+      if (audioSupport && !pulseaudioSupport) then
+        ''
+          pref("security.sandbox.content.write_path_whitelist", "/dev/snd/");
+        ''
+      else
+        ''
+          clearPref("security.sandbox.content.write_path_whitelist");
+        ''
+    }
+
+    ${lib.optionalString (extraPrefs != "") ''
+      ${extraPrefs}
+    ''}
+    EOF
+
+    # FONTCONFIG_FILE is required to make fontconfig read the MB
+    # fonts.conf; upstream uses FONTCONFIG_PATH, but FC_DEBUG=1024
+    # indicates the system fonts.conf being used instead.
+    FONTCONFIG_FILE=$MB_IN_STORE/fonts/fonts.conf
+    substituteInPlace "$FONTCONFIG_FILE" \
+      --replace-fail '<dir prefix="cwd">fonts</dir>' "<dir>$MB_IN_STORE/fonts</dir>"
+
+    mkdir -p $out/bin
+
+    makeWrapper "$MB_IN_STORE/mullvadbrowser" "$out/bin/mullvad-browser" \
+      --prefix LD_LIBRARY_PATH : "$libPath" \
+      --set FONTCONFIG_FILE "$FONTCONFIG_FILE" \
+      --set-default MOZ_ENABLE_WAYLAND 1
+
+    # Easier access to docs
+    mkdir -p $out/share/doc
+    ln -s $MB_IN_STORE/MullvadBrowser/Docs $out/share/doc/mullvad-browser
+
+    # Install icons
+    for i in 16 32 48 64 128; do
+      mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps/
+      ln -s $out/share/mullvad-browser/browser/chrome/icons/default/default$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/mullvad-browser.png
+    done
+
+    # Check installed apps
+    echo "Checking mullvad-browser wrapper ..."
+    $out/bin/mullvad-browser --version >/dev/null
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # Install distribution customizations
+    install -Dvm644 ${distributionIni} $out/share/mullvad-browser/distribution/distribution.ini
+    install -Dvm644 ${policiesJson} $out/share/mullvad-browser/distribution/policies.json
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  passthru = {
+    inherit sources;
+    updateScript = callPackage ./update.nix {
+      inherit pname version meta;
+      baseUrl = "https://dist.torproject.org/mullvadbrowser/";
+      name = "mullvad-browser";
+    };
+  };
+
+  meta = {
+    description = "Privacy-focused browser made in a collaboration between The Tor Project and Mullvad";
+    mainProgram = "mullvad-browser";
+    homepage = "https://mullvad.net/en/browser";
+    platforms = lib.attrNames sources;
+    maintainers = with lib.maintainers; [
+      felschr
+      panicgh
+      sigmasquadron
+      whispersofthedawn
+    ];
+    # MPL2.0+, GPL+, &c.  While it's not entirely clear whether
+    # the compound is "libre" in a strict sense (some components place certain
+    # restrictions on redistribution), it's free enough for our purposes.
+    license = with lib.licenses; [
+      mpl20
+      lgpl21Plus
+      lgpl3Plus
+      free
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
diff --git a/pkgs/by-name/mu/mullvad-browser-bin/update.nix b/pkgs/by-name/mu/mullvad-browser-bin/update.nix
new file mode 100644
index 000000000000..16cfdb2cc197
--- /dev/null
+++ b/pkgs/by-name/mu/mullvad-browser-bin/update.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  writeShellScript,
+  coreutils,
+  gnused,
+  gnugrep,
+  curl,
+  gnupg,
+  nix,
+  common-updater-scripts,
+
+  # options
+  pname,
+  version,
+  meta,
+  baseUrl ? "https://dist.torproject.org/torbrowser/",
+  # name used to match published archive
+  name ? "tor-browser",
+  prerelease ? false,
+}:
+
+let
+  versionMatch = if prerelease then ''[0-9]+(\.[0-9]+)*.*'' else ''[0-9]+(\.[0-9]+)*'';
+in
+writeShellScript "update-${pname}" ''
+  PATH="${
+    lib.makeBinPath [
+      coreutils
+      curl
+      gnugrep
+      gnused
+      gnupg
+      nix
+      common-updater-scripts
+    ]
+  }"
+  set -euo pipefail
+
+  trap
+
+  url=${baseUrl}
+  version=$(curl -s $url \
+            | sed -rne 's,^.*href="(${versionMatch})/".*,\1,p' \
+            | sort --version-sort | tail -1)
+
+  if [[ "${version}" = "$version" ]]; then
+      echo "The new version same as the old version."
+      exit 0
+  fi
+
+  HOME=$(mktemp -d)
+  export GNUPGHOME=$(mktemp -d)
+  trap 'rm -rf "$HOME" "$GNUPGHOME"' EXIT
+
+  gpg --auto-key-locate nodefault,wkd --locate-keys torbrowser@torproject.org
+  gpg --output $HOME/tor.keyring --export 0xEF6E286DDA85EA2A4BA7DE684E2C6E8793298290
+
+  curl --silent --show-error --fail -o $HOME/shasums "$url$version/sha256sums-signed-build.txt"
+  curl --silent --show-error --fail -o $HOME/shasums.asc "$url$version/sha256sums-signed-build.txt.asc"
+  gpgv --keyring=$HOME/tor.keyring $HOME/shasums.asc $HOME/shasums
+
+  declare -A platforms=(
+    ['x86_64-linux']='linux-x86_64'
+    ['i686-linux']='linux-i686'
+  )
+
+  for platform in ${lib.escapeShellArgs meta.platforms}; do
+    arch="''${platforms[$platform]}"
+    sha256=$(grep "${name}-$arch-$version.tar.xz" "$HOME/shasums" | head -1 | cut -d" " -f1)
+    hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$sha256")
+
+    update-source-version "${pname}" "$version" "$hash" --ignore-same-version --source-key="sources.$platform"
+  done
+''
diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
new file mode 100644
index 000000000000..ff44364d84c3
--- /dev/null
+++ b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
@@ -0,0 +1,155 @@
+{
+  lib,
+  stdenv,
+  buildMozillaMach,
+  fetchFromGitHub,
+  fetchzip,
+  makeWrapper,
+  nix-update-script,
+}:
+let
+  version = "15.0.10";
+
+  src = fetchFromGitHub {
+    owner = "mullvad";
+    repo = "mullvad-browser";
+    tag = version;
+    hash = "sha256-dNEHcyHGYD7rVK7vbqUk/LHXlD8Kn/OvJ/nm72CQXa8=";
+  };
+
+  mullvadbrowser-assets = fetchzip {
+    urls = [
+      "https://cdn.mullvad.net/browser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+      "https://github.com/mullvad/mullvad-browser/releases/download/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+      "https://archive.torproject.org/tor-package-archive/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+      "https://dist.torproject.org/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+      "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
+    ];
+    hash = "sha256-qAJ+ybstAS0Eiu2DaJ4PhI5ntTNLIPIWeNhBUiZGtVc=";
+  };
+in
+(
+  (buildMozillaMach {
+    pname = "mullvad-browser";
+    inherit src;
+    version = "140.9.0esr";
+    packageVersion = version;
+
+    applicationName = "Mullvad Browser";
+    binaryName = "mullvad-browser";
+    branding = "browser/branding/mb-release";
+
+    extraConfigureFlags =
+      lib.cli.toCommandLineGNU { } (
+        {
+          # our adaptations for nixpkgs
+          with-base-browser-version = version;
+          disable-base-browser-update = true;
+          without-relative-data-dir = true;
+          # default is "default", which is the same as "nightly"
+          enable-update-channel = "release";
+
+          # configs in browser/config/mozconfigs/base-browser
+          disable-unverified-updates = true;
+          enable-bundled-fonts = true;
+          disable-parental-controls = true;
+          enable-proxy-bypass-protection = true;
+          disable-system-policies = true;
+          disable-backgroundtasks = true;
+          disable-legacy-profile-creation = true;
+
+          # configs in browser/config/mozconfigs/mullvad-browser
+          with-user-appdir = "mullvad";
+
+          # common configs in mozconfig-linux-x86_64 and similar
+          disable-strip = true;
+          disable-install-strip = true;
+        }
+        // lib.optionalAttrs stdenv.targetPlatform.isDarwin {
+          # configs in mozconfig-macos
+          enable-strip = true;
+          enable-nss-mar = true;
+          disable-update-agent = true;
+        }
+      )
+      ++ [ "MOZ_TELEMETRY_REPORTING=" ];
+
+    extraNativeBuildInputs = [
+      makeWrapper
+    ];
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--use-github-releases" # else alpha/pre-release versions are selected
+        "--override-filename=${./package.nix}"
+        "--custom-dep=mullvadbrowser-assets"
+      ];
+    };
+    extraPassthru = {
+      inherit mullvadbrowser-assets;
+    };
+
+    meta = {
+      description = "Privacy-focused browser made in collaboration between The Tor Project and Mullvad";
+      homepage = "https://mullvad.net/browser";
+      mainProgram = "mullvad-browser";
+      maintainers = with lib.maintainers; [
+        felschr
+        panicgh
+        sigmasquadron
+        mynacol
+      ];
+      platforms = lib.platforms.unix;
+      # since Firefox 60, build on 32-bit platforms fails with "out of memory".
+      # not in `badPlatforms` because cross-compilation on 64-bit machine might work.
+      broken = stdenv.buildPlatform.is32bit;
+      maxSilent = 7200;
+      license = with lib.licenses; [
+        mpl20
+        lgpl21Plus
+        lgpl3Plus
+        gpl3Plus # uBlock Origin, NoScript
+        asl20 # Noto fonts
+        ofl # Noto CJK fonts
+        free
+      ];
+    };
+  }).override
+  {
+    enableOfficialBranding = true;
+    drmSupport = false;
+    crashreporterSupport = false;
+    geolocationSupport = false; # otherwise we set the provider url to beacondb
+    debugBuild = false;
+  }
+).overrideAttrs
+  (_: {
+    preFixup =
+      let
+        libDir =
+          if stdenv.isDarwin then
+            "Applications/Mullvad Browser.app/Contents/Resources"
+          else
+            "lib/mullvad-browser";
+        executablePath =
+          if stdenv.isDarwin then
+            "Applications/Mullvad Browser.app/Contents/MacOS/mullvad-browser"
+          else
+            "bin/mullvad-browser";
+      in
+      ''
+        # copy fonts from the binary package
+        rm -rf "$out/${libDir}/fonts"
+        cp -r "${mullvadbrowser-assets}/Browser/fonts" "$out/${libDir}/"
+        # fixup font.conf file
+        substituteInPlace "$out/${libDir}/fonts/fonts.conf" --replace-fail '<dir prefix="cwd">fonts</dir>' "<dir>$out/${libDir}/fonts</dir>"
+        # ensure only bundled fonts are used
+        wrapProgram "$out/${executablePath}" --set FONTCONFIG_FILE "$out/${libDir}/fonts/fonts.conf"
+
+        # copy extensions from the binary package
+        cp -r "${mullvadbrowser-assets}/Browser/distribution" "$out/${libDir}/"
+      '';
+
+    strictDeps = true;
+    __structuredAttrs = true;
+  })
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
deleted file mode 100644
index 6af59cfa77ea..000000000000
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ /dev/null
@@ -1,321 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeDesktopItem,
-  copyDesktopItems,
-  makeWrapper,
-  writeText,
-  wrapGAppsHook3,
-  autoPatchelfHook,
-  patchelfUnstable, # have to use patchelfUnstable to support --no-clobber-old-sections
-  callPackage,
-
-  atk,
-  cairo,
-  dbus,
-  dbus-glib,
-  fontconfig,
-  freetype,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  libxcb,
-  libx11,
-  libxext,
-  libxrender,
-  libxt,
-  libxtst,
-  libgbm,
-  pango,
-  pciutils,
-  zlib,
-
-  libnotifySupport ? stdenv.hostPlatform.isLinux,
-  libnotify,
-
-  waylandSupport ? stdenv.hostPlatform.isLinux,
-  libxkbcommon,
-  libdrm,
-  libGL,
-
-  mediaSupport ? true,
-  ffmpeg_7,
-
-  audioSupport ? mediaSupport,
-
-  pipewireSupport ? audioSupport,
-  pipewire,
-
-  pulseaudioSupport ? audioSupport,
-  libpulseaudio,
-  apulse,
-  alsa-lib,
-
-  libvaSupport ? mediaSupport,
-  libva,
-
-  # Extra preferences
-  extraPrefs ? "",
-}:
-
-let
-  libPath = lib.makeLibraryPath (
-    [
-      alsa-lib
-      atk
-      cairo
-      dbus
-      dbus-glib
-      fontconfig
-      freetype
-      gdk-pixbuf
-      glib
-      gtk3
-      libxcb
-      libx11
-      libxext
-      libxrender
-      libxt
-      libxtst
-      libgbm
-      pango
-      pciutils
-      stdenv.cc.cc
-      stdenv.cc.libc
-      zlib
-    ]
-    ++ lib.optionals libnotifySupport [ libnotify ]
-    ++ lib.optionals waylandSupport [
-      libxkbcommon
-      libdrm
-      libGL
-    ]
-    ++ lib.optionals pipewireSupport [ pipewire ]
-    ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
-    ++ lib.optionals libvaSupport [ libva ]
-    ++ lib.optionals mediaSupport [ ffmpeg_7 ]
-  );
-
-  version = "15.0.10";
-
-  sources = {
-    x86_64-linux = fetchurl {
-      urls = [
-        "https://cdn.mullvad.net/browser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
-        "https://github.com/mullvad/mullvad-browser/releases/download/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
-        "https://archive.torproject.org/tor-package-archive/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
-        "https://dist.torproject.org/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
-        "https://tor.eff.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
-        "https://tor.calyxinstitute.org/dist/mullvadbrowser/${version}/mullvad-browser-linux-x86_64-${version}.tar.xz"
-      ];
-      hash = "sha256-1XUWPS7GZ+V9iHRGuNGpFxCP0IKPdMIUt3rLLsD4yQ8=";
-    };
-  };
-
-  distributionIni = writeText "distribution.ini" (
-    lib.generators.toINI { } {
-      # Some light branding indicating this build uses our distro preferences
-      Global = {
-        id = "nixos";
-        version = "1.0";
-        about = "Mullvad Browser for NixOS";
-      };
-    }
-  );
-
-  policiesJson = writeText "policies.json" (
-    builtins.toJSON {
-      policies.DisableAppUpdate = true;
-    }
-  );
-in
-stdenv.mkDerivation rec {
-  pname = "mullvad-browser";
-  inherit version;
-
-  src =
-    sources.${stdenv.hostPlatform.system}
-      or (throw "unsupported system: ${stdenv.hostPlatform.system}");
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    patchelfUnstable
-    copyDesktopItems
-    makeWrapper
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    gtk3
-    alsa-lib
-    dbus-glib
-    libxtst
-  ];
-
-  # Firefox uses "relrhack" to manually process relocations from a fixed offset
-  patchelfFlags = [ "--no-clobber-old-sections" ];
-
-  preferLocalBuild = true;
-  allowSubstitutes = false;
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "mullvad-browser";
-      exec = "mullvad-browser %U";
-      icon = "mullvad-browser";
-      desktopName = "Mullvad Browser";
-      genericName = "Web Browser";
-      comment = meta.description;
-      categories = [
-        "Network"
-        "WebBrowser"
-        "Security"
-      ];
-      mimeTypes = [
-        "text/html"
-        "text/xml"
-        "application/xhtml+xml"
-        "application/vnd.mozilla.xul+xml"
-        "x-scheme-handler/http"
-        "x-scheme-handler/https"
-      ];
-    })
-  ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    # For convenience ...
-    MB_IN_STORE=$out/share/mullvad-browser
-
-    # Unpack & enter
-    mkdir -p "$MB_IN_STORE"
-    tar xf "$src" -C "$MB_IN_STORE" --strip-components=2
-    pushd "$MB_IN_STORE"
-
-    # Set ELF interpreter
-    autoPatchelf mullvadbrowser.real
-
-    # mullvadbrowser is a wrapper that checks for a more recent libstdc++ & appends it to the ld path
-    mv mullvadbrowser.real mullvadbrowser
-
-    # store state at `~/.mullvad` instead of relative to executable
-    touch "$MB_IN_STORE/system-install"
-
-    # Add bundled libraries to libPath.
-    libPath=${libPath}:$MB_IN_STORE
-
-    # apulse uses a non-standard library path.  For now special-case it.
-    ${lib.optionalString (audioSupport && !pulseaudioSupport) ''
-      libPath=${apulse}/lib/apulse:$libPath
-    ''}
-
-    # Prepare for autoconfig.
-    #
-    # See https://developer.mozilla.org/en-US/Firefox/Enterprise_deployment
-    cat >defaults/pref/autoconfig.js <<EOF
-    //
-    pref("general.config.filename", "mozilla.cfg");
-    pref("general.config.obscure_value", 0);
-    EOF
-
-    # Hard-coded Firefox preferences.
-    cat >mozilla.cfg <<EOF
-    // First line must be a comment
-
-    // Reset pref that captures store paths.
-    clearPref("extensions.xpiState");
-
-    // Stop obnoxious first-run redirection.
-    lockPref("noscript.firstRunRedirection", false);
-
-    // Allow sandbox access to sound devices if using ALSA directly
-    ${
-      if (audioSupport && !pulseaudioSupport) then
-        ''
-          pref("security.sandbox.content.write_path_whitelist", "/dev/snd/");
-        ''
-      else
-        ''
-          clearPref("security.sandbox.content.write_path_whitelist");
-        ''
-    }
-
-    ${lib.optionalString (extraPrefs != "") ''
-      ${extraPrefs}
-    ''}
-    EOF
-
-    # FONTCONFIG_FILE is required to make fontconfig read the MB
-    # fonts.conf; upstream uses FONTCONFIG_PATH, but FC_DEBUG=1024
-    # indicates the system fonts.conf being used instead.
-    FONTCONFIG_FILE=$MB_IN_STORE/fonts/fonts.conf
-    substituteInPlace "$FONTCONFIG_FILE" \
-      --replace-fail '<dir prefix="cwd">fonts</dir>' "<dir>$MB_IN_STORE/fonts</dir>"
-
-    mkdir -p $out/bin
-
-    makeWrapper "$MB_IN_STORE/mullvadbrowser" "$out/bin/mullvad-browser" \
-      --prefix LD_LIBRARY_PATH : "$libPath" \
-      --set FONTCONFIG_FILE "$FONTCONFIG_FILE" \
-      --set-default MOZ_ENABLE_WAYLAND 1
-
-    # Easier access to docs
-    mkdir -p $out/share/doc
-    ln -s $MB_IN_STORE/MullvadBrowser/Docs $out/share/doc/mullvad-browser
-
-    # Install icons
-    for i in 16 32 48 64 128; do
-      mkdir -p $out/share/icons/hicolor/''${i}x''${i}/apps/
-      ln -s $out/share/mullvad-browser/browser/chrome/icons/default/default$i.png $out/share/icons/hicolor/''${i}x''${i}/apps/mullvad-browser.png
-    done
-
-    # Check installed apps
-    echo "Checking mullvad-browser wrapper ..."
-    $out/bin/mullvad-browser --version >/dev/null
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    # Install distribution customizations
-    install -Dvm644 ${distributionIni} $out/share/mullvad-browser/distribution/distribution.ini
-    install -Dvm644 ${policiesJson} $out/share/mullvad-browser/distribution/policies.json
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit sources;
-    updateScript = callPackage ./update.nix {
-      inherit pname version meta;
-      baseUrl = "https://dist.torproject.org/mullvadbrowser/";
-      name = "mullvad-browser";
-    };
-  };
-
-  meta = {
-    description = "Privacy-focused browser made in a collaboration between The Tor Project and Mullvad";
-    mainProgram = "mullvad-browser";
-    homepage = "https://mullvad.net/en/browser";
-    platforms = lib.attrNames sources;
-    maintainers = with lib.maintainers; [
-      felschr
-      panicgh
-      sigmasquadron
-      whispersofthedawn
-    ];
-    # MPL2.0+, GPL+, &c.  While it's not entirely clear whether
-    # the compound is "libre" in a strict sense (some components place certain
-    # restrictions on redistribution), it's free enough for our purposes.
-    license = with lib.licenses; [
-      mpl20
-      lgpl21Plus
-      lgpl3Plus
-      free
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-}
diff --git a/pkgs/by-name/mu/mullvad-browser/update.nix b/pkgs/by-name/mu/mullvad-browser/update.nix
deleted file mode 100644
index 16cfdb2cc197..000000000000
--- a/pkgs/by-name/mu/mullvad-browser/update.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  writeShellScript,
-  coreutils,
-  gnused,
-  gnugrep,
-  curl,
-  gnupg,
-  nix,
-  common-updater-scripts,
-
-  # options
-  pname,
-  version,
-  meta,
-  baseUrl ? "https://dist.torproject.org/torbrowser/",
-  # name used to match published archive
-  name ? "tor-browser",
-  prerelease ? false,
-}:
-
-let
-  versionMatch = if prerelease then ''[0-9]+(\.[0-9]+)*.*'' else ''[0-9]+(\.[0-9]+)*'';
-in
-writeShellScript "update-${pname}" ''
-  PATH="${
-    lib.makeBinPath [
-      coreutils
-      curl
-      gnugrep
-      gnused
-      gnupg
-      nix
-      common-updater-scripts
-    ]
-  }"
-  set -euo pipefail
-
-  trap
-
-  url=${baseUrl}
-  version=$(curl -s $url \
-            | sed -rne 's,^.*href="(${versionMatch})/".*,\1,p' \
-            | sort --version-sort | tail -1)
-
-  if [[ "${version}" = "$version" ]]; then
-      echo "The new version same as the old version."
-      exit 0
-  fi
-
-  HOME=$(mktemp -d)
-  export GNUPGHOME=$(mktemp -d)
-  trap 'rm -rf "$HOME" "$GNUPGHOME"' EXIT
-
-  gpg --auto-key-locate nodefault,wkd --locate-keys torbrowser@torproject.org
-  gpg --output $HOME/tor.keyring --export 0xEF6E286DDA85EA2A4BA7DE684E2C6E8793298290
-
-  curl --silent --show-error --fail -o $HOME/shasums "$url$version/sha256sums-signed-build.txt"
-  curl --silent --show-error --fail -o $HOME/shasums.asc "$url$version/sha256sums-signed-build.txt.asc"
-  gpgv --keyring=$HOME/tor.keyring $HOME/shasums.asc $HOME/shasums
-
-  declare -A platforms=(
-    ['x86_64-linux']='linux-x86_64'
-    ['i686-linux']='linux-i686'
-  )
-
-  for platform in ${lib.escapeShellArgs meta.platforms}; do
-    arch="''${platforms[$platform]}"
-    sha256=$(grep "${name}-$arch-$version.tar.xz" "$HOME/shasums" | head -1 | cut -d" " -f1)
-    hash=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 "$sha256")
-
-    update-source-version "${pname}" "$version" "$hash" --ignore-same-version --source-key="sources.$platform"
-  done
-''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3a35959a029a..dc83613744c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9431,6 +9431,8 @@ with pkgs;
     ];
   };
 
+  mullvad-browser = wrapFirefox mullvad-browser-unwrapped { };
+
   floorp-bin = wrapFirefox floorp-bin-unwrapped {
     pname = "floorp-bin";
   };
