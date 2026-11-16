From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdarr{-server,-node}: modify packge to have version string in package.nix
Date: Mon, 16 Nov 2026 13:27:27 +0000
Message-ID: <589014.patch.8bf90ecbcaea@nixpkgs.nixlore.dev>
In-Reply-To: <589014@nixpkgs.nixlore.dev>
References: <589014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589014/commits/8bf90ecbcaea5ab5a92a11bec76d4021e19f1742
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdarr/common.nix       | 225 -------------------------
 pkgs/by-name/td/tdarr/mktdarr.nix      | 225 +++++++++++++++++++++++++
 pkgs/by-name/td/tdarr/node.nix         |   4 +-
 pkgs/by-name/td/tdarr/package.nix      |  11 +-
 pkgs/by-name/td/tdarr/server.nix       |   4 +-
 pkgs/by-name/td/tdarr/update-hashes.sh |  16 +-
 6 files changed, 244 insertions(+), 241 deletions(-)
 delete mode 100644 pkgs/by-name/td/tdarr/common.nix
 create mode 100644 pkgs/by-name/td/tdarr/mktdarr.nix

diff --git a/pkgs/by-name/td/tdarr/common.nix b/pkgs/by-name/td/tdarr/common.nix
deleted file mode 100644
index 60aba5dfc418..000000000000
--- a/pkgs/by-name/td/tdarr/common.nix
+++ /dev/null
@@ -1,225 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  autoPatchelfHook,
-  makeWrapper,
-  copyDesktopItems,
-  makeDesktopItem,
-  jellyfin-ffmpeg,
-  handbrake,
-  mkvtoolnix,
-  ccextractor,
-  gtk3,
-  libayatana-appindicator,
-  wayland,
-  libxkbcommon,
-  libxcb,
-  leptonica,
-  glib,
-  gobject-introspection,
-  libx11,
-  libxcursor,
-  libxfixes,
-  tesseract4,
-  perl,
-  apprise,
-  openssl,
-  nixosTests,
-  pnpm_10,
-  nodejs,
-}:
-{
-  pname,
-  component, # "server" or "node"
-  hashes,
-  includeInPath ? [ ], # Additional packages to include in PATH
-  installIcons ? false, # Whether to install icon files
-  passthru ? { }, # Additional passthru attributes
-}:
-let
-  platform =
-    {
-      x86_64-linux = "linux_x64";
-      aarch64-linux = "linux_arm64";
-      aarch64-darwin = "darwin_arm64";
-    }
-    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
-
-  componentUpper =
-    lib.toUpper (builtins.substring 0 1 component)
-    + builtins.substring 1 (builtins.stringLength component) component;
-  componentName = "Tdarr_${componentUpper}";
-  componentTrayName = "${componentName}_Tray";
-
-  binPath = lib.makeBinPath (
-    [
-      jellyfin-ffmpeg
-      mkvtoolnix
-      pnpm_10
-      nodejs
-    ]
-    ++ includeInPath
-    # ! Handbrake is currently marked as broken on darwin
-    ++ lib.optional (!stdenv.hostPlatform.isDarwin) handbrake
-  );
-
-  commonWrapperArgs = lib.escapeShellArgs (
-    [
-      "--prefix"
-      "PATH"
-      ":"
-      binPath
-      "--run"
-      "export rootDataPath=\${rootDataPath:-\${XDG_DATA_HOME:-$HOME/.local/share}/tdarr/${component}}; mkdir -p \"$rootDataPath\"/configs \"$rootDataPath\"/logs; cd \"$rootDataPath\""
-    ]
-    ++ lib.optionals (component == "node") [
-      "--run"
-      "mkdir -p \"$rootDataPath\"/assets/app/plugins"
-    ]
-    ++ [
-      "--run"
-      ''_cfg="$rootDataPath/configs/${componentName}_Config.json"; if [ -f "$_cfg" ]; then grep -q ffprobePath "$_cfg" || sed -i '1s/{/{"ffprobePath":"",/' "$_cfg"; else printf '{"ffprobePath":""}' > "$_cfg"; fi''
-      "--set-default"
-      "ffmpegPath"
-      "${jellyfin-ffmpeg}/bin/ffmpeg"
-      "--set-default"
-      "ffprobePath"
-      "${jellyfin-ffmpeg}/bin/ffprobe"
-      "--set-default"
-      "mkvpropeditPath"
-      "${mkvtoolnix}/bin/mkvpropedit"
-      "--set-default"
-      "ccextractorPath"
-      "${ccextractor}/bin/ccextractor"
-    ]
-    # ! Handbrake is currently marked as broken on darwin
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      "--set-default"
-      "handbrakePath"
-      "${handbrake}/bin/HandBrakeCLI"
-    ]
-  );
-in
-stdenv.mkDerivation (finalAttrs: {
-  inherit pname;
-  version = "3.06.00";
-
-  src = fetchzip {
-    url = "https://storage.tdarr.io/versions/${finalAttrs.version}/${platform}/${componentName}.zip";
-    sha256 = hashes.${platform} or (throw "Unsupported platform: ${platform}");
-    stripRoot = false;
-  };
-
-  nativeBuildInputs = [
-    makeWrapper
-    copyDesktopItems
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    stdenv.cc.cc.lib
-    gtk3
-    libayatana-appindicator
-    wayland
-    libxkbcommon
-    libxcb
-    tesseract4
-    leptonica
-    glib
-    gobject-introspection
-    libx11
-    libxcursor
-    libxfixes
-    apprise
-    openssl
-  ];
-
-  postPatch = ''
-    rm -rf ./assets/app/ffmpeg
-    rm -rf ./assets/app/ccextractor
-
-    substituteInPlace node_modules/exiftool-vendored.pl/bin/exiftool \
-      --replace-fail "#!/usr/bin/perl" "#!${perl}/bin/perl"
-
-    # * exiftool-vendored checks for /usr/bin/perl existence; when missing (NixOS), it sets ignoreShebang=true which breaks spawn by using shell:true with an env lacking PATH. Since we patched the shebang, force ignoreShebang to false.
-    substituteInPlace node_modules/exiftool-vendored/index.js \
-      --replace-fail '!_fs.existsSync("/usr/bin/perl")' 'false'
-
-    # * Substitute in nixpkgs version of pnpm as autopatchelf breaks the bundled copy see: https://github.com/NixOS/nixpkgs/issues/544841
-    rm ./runtime/pnpm
-    makeWrapper ${pnpm_10}/bin/pnpm ./runtime/pnpm \
-      --prefix PATH : ${lib.makeBinPath [ nodejs ]}
-
-    # * replace in-built node runtime with vendored node_js
-    rm ./runtime/${componentName}_Runtime
-    ln -s ${lib.getExe nodejs} ./runtime/${componentName}_Runtime
-  '';
-
-  preInstall = ''
-    mkdir -p $out/{bin,share/${pname}}
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    # Copy contents (source is already unpacked)
-    cp -r . $out/share/${pname}/
-
-    chmod +x $out/share/${pname}/${componentName}
-
-    runHook postInstall
-  '';
-
-  postInstall = ''
-    # Remove musl-only prebuilt Node addons on glibc systems.
-    # autoPatchelf scans all ELF files in $out and fails if musl libc is missing.
-    ${lib.optionalString (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl) ''
-      find $out/share/${pname} -type f -name '*.musl.node' -delete
-    ''}
-
-    makeWrapper $out/share/${pname}/${componentName} $out/bin/${pname} ${commonWrapperArgs}
-    makeWrapper $out/share/${pname}/${componentTrayName} $out/bin/${pname}-tray ${commonWrapperArgs}
-  ''
-  + lib.optionalString installIcons ''
-
-    # Install icons from the copied source files
-    for size in 192 512; do
-      if [ -f $out/share/${pname}/public/logo''${size}.png ]; then
-        install -Dm644 $out/share/${pname}/public/logo''${size}.png \
-          $out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png
-      fi
-    done
-  ''
-  + "";
-
-  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
-    (makeDesktopItem {
-      desktopName = "Tdarr ${componentUpper} Tray";
-      name = "Tdarr ${componentUpper} Tray";
-      exec = "${pname}-tray";
-      terminal = false;
-      type = "Application";
-      icon = if installIcons then pname else "";
-      categories = [ "Utility" ];
-    })
-  ];
-
-  passthru = {
-    tests.nixos = nixosTests.tdarr;
-  }
-  // passthru;
-
-  meta = {
-    description = "Distributed transcode automation ${component} using FFmpeg/HandBrake";
-    homepage = "https://tdarr.io";
-    license = lib.licenses.unfree;
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-      "aarch64-darwin"
-    ];
-    maintainers = with lib.maintainers; [ mistyttm ];
-    mainProgram = pname;
-  };
-})
diff --git a/pkgs/by-name/td/tdarr/mktdarr.nix b/pkgs/by-name/td/tdarr/mktdarr.nix
new file mode 100644
index 000000000000..e18b31e03dac
--- /dev/null
+++ b/pkgs/by-name/td/tdarr/mktdarr.nix
@@ -0,0 +1,225 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  autoPatchelfHook,
+  makeWrapper,
+  copyDesktopItems,
+  makeDesktopItem,
+  jellyfin-ffmpeg,
+  handbrake,
+  mkvtoolnix,
+  ccextractor,
+  gtk3,
+  libayatana-appindicator,
+  wayland,
+  libxkbcommon,
+  libxcb,
+  leptonica,
+  glib,
+  gobject-introspection,
+  libx11,
+  libxcursor,
+  libxfixes,
+  tesseract4,
+  perl,
+  apprise,
+  openssl,
+  nixosTests,
+  pnpm_10,
+  nodejs,
+  version,
+}:
+{
+  pname,
+  component, # "server" or "node"
+  hashes,
+  includeInPath ? [ ], # Additional packages to include in PATH
+  installIcons ? false, # Whether to install icon files
+  passthru ? { }, # Additional passthru attributes
+}:
+let
+  platform =
+    {
+      x86_64-linux = "linux_x64";
+      aarch64-linux = "linux_arm64";
+      aarch64-darwin = "darwin_arm64";
+    }
+    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  componentUpper =
+    lib.toUpper (builtins.substring 0 1 component)
+    + builtins.substring 1 (builtins.stringLength component) component;
+  componentName = "Tdarr_${componentUpper}";
+  componentTrayName = "${componentName}_Tray";
+
+  binPath = lib.makeBinPath (
+    [
+      jellyfin-ffmpeg
+      mkvtoolnix
+      pnpm_10
+      nodejs
+    ]
+    ++ includeInPath
+    # ! Handbrake is currently marked as broken on darwin
+    ++ lib.optional (!stdenv.hostPlatform.isDarwin) handbrake
+  );
+
+  commonWrapperArgs = lib.escapeShellArgs (
+    [
+      "--prefix"
+      "PATH"
+      ":"
+      binPath
+      "--run"
+      "export rootDataPath=\${rootDataPath:-\${XDG_DATA_HOME:-$HOME/.local/share}/tdarr/${component}}; mkdir -p \"$rootDataPath\"/configs \"$rootDataPath\"/logs; cd \"$rootDataPath\""
+    ]
+    ++ lib.optionals (component == "node") [
+      "--run"
+      "mkdir -p \"$rootDataPath\"/assets/app/plugins"
+    ]
+    ++ [
+      "--run"
+      ''_cfg="$rootDataPath/configs/${componentName}_Config.json"; if [ -f "$_cfg" ]; then grep -q ffprobePath "$_cfg" || sed -i '1s/{/{"ffprobePath":"",/' "$_cfg"; else printf '{"ffprobePath":""}' > "$_cfg"; fi''
+      "--set-default"
+      "ffmpegPath"
+      "${jellyfin-ffmpeg}/bin/ffmpeg"
+      "--set-default"
+      "ffprobePath"
+      "${jellyfin-ffmpeg}/bin/ffprobe"
+      "--set-default"
+      "mkvpropeditPath"
+      "${mkvtoolnix}/bin/mkvpropedit"
+      "--set-default"
+      "ccextractorPath"
+      "${ccextractor}/bin/ccextractor"
+    ]
+    # ! Handbrake is currently marked as broken on darwin
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      "--set-default"
+      "handbrakePath"
+      "${handbrake}/bin/HandBrakeCLI"
+    ]
+  );
+in
+stdenv.mkDerivation (finalAttrs: {
+  inherit pname version;
+
+  src = fetchzip {
+    url = "https://storage.tdarr.io/versions/${finalAttrs.version}/${platform}/${componentName}.zip";
+    sha256 = hashes.${platform} or (throw "Unsupported platform: ${platform}");
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ autoPatchelfHook ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    stdenv.cc.cc.lib
+    gtk3
+    libayatana-appindicator
+    wayland
+    libxkbcommon
+    libxcb
+    tesseract4
+    leptonica
+    glib
+    gobject-introspection
+    libx11
+    libxcursor
+    libxfixes
+    apprise
+    openssl
+  ];
+
+  postPatch = ''
+    rm -rf ./assets/app/ffmpeg
+    rm -rf ./assets/app/ccextractor
+
+    substituteInPlace node_modules/exiftool-vendored.pl/bin/exiftool \
+      --replace-fail "#!/usr/bin/perl" "#!${perl}/bin/perl"
+
+    # * exiftool-vendored checks for /usr/bin/perl existence; when missing (NixOS), it sets ignoreShebang=true which breaks spawn by using shell:true with an env lacking PATH. Since we patched the shebang, force ignoreShebang to false.
+    substituteInPlace node_modules/exiftool-vendored/index.js \
+      --replace-fail '!_fs.existsSync("/usr/bin/perl")' 'false'
+
+    # * Substitute in nixpkgs version of pnpm as autopatchelf breaks the bundled copy see: https://github.com/NixOS/nixpkgs/issues/544841
+    rm ./runtime/pnpm
+    makeWrapper ${pnpm_10}/bin/pnpm ./runtime/pnpm \
+      --prefix PATH : ${lib.makeBinPath [ nodejs ]}
+
+    # * replace in-built node runtime with vendored node_js
+    rm ./runtime/${componentName}_Runtime
+    ln -s ${lib.getExe nodejs} ./runtime/${componentName}_Runtime
+  '';
+
+  preInstall = ''
+    mkdir -p $out/{bin,share/${pname}}
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # Copy contents (source is already unpacked)
+    cp -r . $out/share/${pname}/
+
+    chmod +x $out/share/${pname}/${componentName}
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    # Remove musl-only prebuilt Node addons on glibc systems.
+    # autoPatchelf scans all ELF files in $out and fails if musl libc is missing.
+    ${lib.optionalString (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isMusl) ''
+      find $out/share/${pname} -type f -name '*.musl.node' -delete
+    ''}
+
+    makeWrapper $out/share/${pname}/${componentName} $out/bin/${pname} ${commonWrapperArgs}
+    makeWrapper $out/share/${pname}/${componentTrayName} $out/bin/${pname}-tray ${commonWrapperArgs}
+  ''
+  + lib.optionalString installIcons ''
+
+    # Install icons from the copied source files
+    for size in 192 512; do
+      if [ -f $out/share/${pname}/public/logo''${size}.png ]; then
+        install -Dm644 $out/share/${pname}/public/logo''${size}.png \
+          $out/share/icons/hicolor/''${size}x''${size}/apps/${pname}.png
+      fi
+    done
+  ''
+  + "";
+
+  desktopItems = lib.optionals stdenv.hostPlatform.isLinux [
+    (makeDesktopItem {
+      desktopName = "Tdarr ${componentUpper} Tray";
+      name = "Tdarr ${componentUpper} Tray";
+      exec = "${pname}-tray";
+      terminal = false;
+      type = "Application";
+      icon = if installIcons then pname else "";
+      categories = [ "Utility" ];
+    })
+  ];
+
+  passthru = {
+    tests.nixos = nixosTests.tdarr;
+  }
+  // passthru;
+
+  meta = {
+    description = "Distributed transcode automation ${component} using FFmpeg/HandBrake";
+    homepage = "https://tdarr.io";
+    license = lib.licenses.unfree;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+      "aarch64-darwin"
+    ];
+    maintainers = with lib.maintainers; [ mistyttm ];
+    mainProgram = pname;
+  };
+})
diff --git a/pkgs/by-name/td/tdarr/node.nix b/pkgs/by-name/td/tdarr/node.nix
index 84e860ad7409..3e60c8b9f571 100644
--- a/pkgs/by-name/td/tdarr/node.nix
+++ b/pkgs/by-name/td/tdarr/node.nix
@@ -1,6 +1,6 @@
-{ callPackage, ccextractor }:
+{ mkTdarr, ccextractor }:
 
-callPackage ./common.nix { } {
+mkTdarr {
   pname = "tdarr-node";
   component = "node";
 
diff --git a/pkgs/by-name/td/tdarr/package.nix b/pkgs/by-name/td/tdarr/package.nix
index c7e82baea98b..ad2587e4fe39 100644
--- a/pkgs/by-name/td/tdarr/package.nix
+++ b/pkgs/by-name/td/tdarr/package.nix
@@ -5,13 +5,16 @@
 }:
 
 let
-  server = callPackage ./server.nix { };
-  node = callPackage ./node.nix { };
+  version = "3.06.00";
+
+  mkTdarr = callPackage ./mktdarr.nix { inherit version; };
+  server = callPackage ./server.nix { inherit mkTdarr; };
+  node = callPackage ./node.nix { inherit mkTdarr; };
 in
 symlinkJoin {
-  name = "tdarr-${server.version}";
+  name = "tdarr-${version}";
   pname = "tdarr";
-  inherit (server) version;
+  inherit version;
 
   paths = [
     server
diff --git a/pkgs/by-name/td/tdarr/server.nix b/pkgs/by-name/td/tdarr/server.nix
index 989da0e5a386..83e5dca95441 100644
--- a/pkgs/by-name/td/tdarr/server.nix
+++ b/pkgs/by-name/td/tdarr/server.nix
@@ -1,6 +1,6 @@
-{ callPackage, ccextractor }:
+{ mkTdarr, ccextractor }:
 
-callPackage ./common.nix { } {
+mkTdarr {
   pname = "tdarr-server";
   component = "server";
 
diff --git a/pkgs/by-name/td/tdarr/update-hashes.sh b/pkgs/by-name/td/tdarr/update-hashes.sh
index 12b4db179c97..4623585b2ed6 100755
--- a/pkgs/by-name/td/tdarr/update-hashes.sh
+++ b/pkgs/by-name/td/tdarr/update-hashes.sh
@@ -6,7 +6,7 @@ set -euo pipefail
 # This script updates both server and node packages since they share the same version
 
 SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
-COMMON_FILE="$SCRIPT_DIR/common.nix"
+PACKAGE_FILE="$SCRIPT_DIR/package.nix"
 SERVER_FILE="$SCRIPT_DIR/server.nix"
 NODE_FILE="$SCRIPT_DIR/node.nix"
 
@@ -21,8 +21,8 @@ fi
 
 echo "Latest version: $LATEST_VERSION" >&2
 
-# Use the current version injected by update.nix, falling back to grepping common.nix for standalone use
-CURRENT_VERSION="${UPDATE_NIX_OLD_VERSION:-$(grep -oP '(?<=version = ")[^"]+' "$COMMON_FILE")}"
+# Use the current version injected by update.nix, falling back to grepping package.nix for standalone use
+CURRENT_VERSION="${UPDATE_NIX_OLD_VERSION:-$(grep -oP '(?<=version = ")[^"]+' "$PACKAGE_FILE")}"
 
 if [[ "$CURRENT_VERSION" == "$LATEST_VERSION" ]]; then
     echo "Tdarr packages are already on the latest version ($LATEST_VERSION)" >&2
@@ -55,7 +55,7 @@ node_linux_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VE
 node_linux_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_arm64/Tdarr_Node.zip")
 node_darwin_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_arm64/Tdarr_Node.zip")
 
-# Update common.nix version
+# Update package.nix version
 tmpfile=$(mktemp)
 awk -v ver="$LATEST_VERSION" '
 /^  version = / {
@@ -63,9 +63,9 @@ awk -v ver="$LATEST_VERSION" '
     next
 }
 { print }
-' "$COMMON_FILE" > "$tmpfile"
-mv "$tmpfile" "$COMMON_FILE"
-echo "Updated version in $COMMON_FILE" >&2
+' "$PACKAGE_FILE" > "$tmpfile"
+mv "$tmpfile" "$PACKAGE_FILE"
+echo "Updated version in $PACKAGE_FILE" >&2
 
 # Update server.nix hashes
 tmpfile=$(mktemp)
@@ -107,7 +107,7 @@ cat << EOF
     "attrPath": "tdarr",
     "oldVersion": "$CURRENT_VERSION",
     "newVersion": "$LATEST_VERSION",
-    "files": ["$COMMON_FILE", "$SERVER_FILE", "$NODE_FILE"]
+    "files": ["$PACKAGE_FILE", "$SERVER_FILE", "$NODE_FILE"]
   }
 ]
 EOF
