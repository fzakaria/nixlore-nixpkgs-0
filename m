From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tdarr: merge tdarr-server and tdarr-node into tdarr.{server,node}
Date: Sun, 11 Oct 2026 07:13:05 +0000
Message-ID: <572724.patch.99b149ccd7b4@nixpkgs.nixlore.dev>
In-Reply-To: <572724@nixpkgs.nixlore.dev>
References: <572724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572724/commits/99b149ccd7b448d1584c1d544cdd19489aa02cfb
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2611.section.md   |   2 +
 pkgs/by-name/td/tdarr/common.nix              | 221 +++++++++++++++++
 pkgs/by-name/td/tdarr/node.nix                |  14 ++
 pkgs/by-name/td/tdarr/package.nix             |  26 +-
 pkgs/by-name/td/tdarr/server.nix              |  15 ++
 pkgs/by-name/td/tdarr/update-hashes.sh        | 117 +++++++++
 pkgs/tools/misc/tdarr/common.nix              | 225 ------------------
 pkgs/tools/misc/tdarr/default.nix             |   6 -
 pkgs/tools/misc/tdarr/node.nix                |  14 --
 pkgs/tools/misc/tdarr/server.nix              |  15 --
 pkgs/tools/misc/tdarr/update-hashes.sh        | 123 ----------
 pkgs/top-level/aliases.nix                    |   5 +
 pkgs/top-level/all-packages.nix               |   5 -
 13 files changed, 391 insertions(+), 397 deletions(-)
 create mode 100644 pkgs/by-name/td/tdarr/common.nix
 create mode 100644 pkgs/by-name/td/tdarr/node.nix
 create mode 100644 pkgs/by-name/td/tdarr/server.nix
 create mode 100755 pkgs/by-name/td/tdarr/update-hashes.sh
 delete mode 100644 pkgs/tools/misc/tdarr/common.nix
 delete mode 100644 pkgs/tools/misc/tdarr/default.nix
 delete mode 100644 pkgs/tools/misc/tdarr/node.nix
 delete mode 100644 pkgs/tools/misc/tdarr/server.nix
 delete mode 100755 pkgs/tools/misc/tdarr/update-hashes.sh

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 8f756ce7a253..31dc7e313109 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -571,6 +571,8 @@
 - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
   notes](https://docs.temporal.io/self-hosted-guide/upgrade-server) before upgrading between versions.
 
+- The `tdarr-server`, `tdarr-node` and `tdarrPackages` package attributes have been replaced by `tdarr.server` and `tdarr.node`. The old names still work as deprecated aliases.
+
 - The Xen Project Hypervisor has been [updated to version 4.22](https://wiki.xenproject.org/wiki/Xen_Project_4.22_Release_Notes), after [version 4.21](https://wiki.xenproject.org/wiki/Xen_Project_4.21_Release_Notes) was skipped in 26.05. The module now has a separate option to customise the OCaml-based Xen Store Daemon package, `virtualisation.xen.store.package`.
 
 - The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.
diff --git a/pkgs/by-name/td/tdarr/common.nix b/pkgs/by-name/td/tdarr/common.nix
new file mode 100644
index 000000000000..66a71af14efc
--- /dev/null
+++ b/pkgs/by-name/td/tdarr/common.nix
@@ -0,0 +1,221 @@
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
+  inherit pname;
+  version = "2.87.01";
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
+    substituteInPlace node_modules/exiftool-vendored/dist/ExifTool.js \
+      --replace-fail '!_fs.existsSync("/usr/bin/perl")' 'false'
+
+    # * Substitute in nixpkgs version of pnpm as autopatchelf breaks the bundled copy see: https://github.com/NixOS/nixpkgs/issues/544841
+    rm ./runtime/pnpm
+    makeWrapper ${pnpm_10}/bin/pnpm ./runtime/pnpm \
+      --prefix PATH : ${lib.makeBinPath [ nodejs ]}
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
new file mode 100644
index 000000000000..89fac1ef1c5b
--- /dev/null
+++ b/pkgs/by-name/td/tdarr/node.nix
@@ -0,0 +1,14 @@
+{ callPackage, ccextractor }:
+
+callPackage ./common.nix { } {
+  pname = "tdarr-node";
+  component = "node";
+
+  hashes = {
+    linux_x64 = "sha256-F7P0DZ4J10cgwbME1qcWYnJcMlcsALJ+z6u/eVTv5g0=";
+    linux_arm64 = "sha256-oKapd+SjpercZecXCjojbsjHem5oWxctycj/woD0Bwc=";
+    darwin_arm64 = "sha256-muqjEYYTDckM8FesRrE8rAxPOIzMyLcnXOSGcfKfw5Y=";
+  };
+
+  includeInPath = [ ccextractor ];
+}
diff --git a/pkgs/by-name/td/tdarr/package.nix b/pkgs/by-name/td/tdarr/package.nix
index 828baa3ebec9..c7e82baea98b 100644
--- a/pkgs/by-name/td/tdarr/package.nix
+++ b/pkgs/by-name/td/tdarr/package.nix
@@ -1,24 +1,32 @@
 {
   lib,
+  callPackage,
   symlinkJoin,
-  tdarr-server,
-  tdarr-node,
 }:
 
+let
+  server = callPackage ./server.nix { };
+  node = callPackage ./node.nix { };
+in
 symlinkJoin {
-  name = "tdarr-${tdarr-server.version}";
+  name = "tdarr-${server.version}";
   pname = "tdarr";
-  inherit (tdarr-server) version;
+  inherit (server) version;
 
   paths = [
-    tdarr-server
-    tdarr-node
+    server
+    node
   ];
 
   passthru = {
-    server = tdarr-server;
-    node = tdarr-node;
-    tests = tdarr-server.tests or { } // tdarr-node.tests or { };
+    inherit server node;
+    tests = server.tests or { } // node.tests or { };
+
+    # Server and node share one version.
+    updateScript = {
+      command = [ ./update-hashes.sh ];
+      supportedFeatures = [ "commit" ];
+    };
   };
 
   meta = {
diff --git a/pkgs/by-name/td/tdarr/server.nix b/pkgs/by-name/td/tdarr/server.nix
new file mode 100644
index 000000000000..873a4afa89df
--- /dev/null
+++ b/pkgs/by-name/td/tdarr/server.nix
@@ -0,0 +1,15 @@
+{ callPackage, ccextractor }:
+
+callPackage ./common.nix { } {
+  pname = "tdarr-server";
+  component = "server";
+
+  hashes = {
+    linux_x64 = "sha256-dAXcBPJ8wOxx4gg50mN6nEgUcDqEOn17eByX2FvphrQ=";
+    linux_arm64 = "sha256-MDDhkSmMTiOEezKpInR86TItkVnX20IKblUf2JUKnKg=";
+    darwin_arm64 = "sha256-NNEvCFZvPJFy6Elh7voeSe847bGVJpnOt/ac5nLEy7Y=";
+  };
+
+  includeInPath = [ ccextractor ];
+  installIcons = true;
+}
diff --git a/pkgs/by-name/td/tdarr/update-hashes.sh b/pkgs/by-name/td/tdarr/update-hashes.sh
new file mode 100755
index 000000000000..24f2611ed4a3
--- /dev/null
+++ b/pkgs/by-name/td/tdarr/update-hashes.sh
@@ -0,0 +1,117 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq unzip
+set -euo pipefail
+
+# Updates tdarr packages to the latest version
+# This script updates both server and node packages since they share the same version
+
+SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
+COMMON_FILE="$SCRIPT_DIR/common.nix"
+SERVER_FILE="$SCRIPT_DIR/server.nix"
+NODE_FILE="$SCRIPT_DIR/node.nix"
+
+# Fetch the latest version from the versions.json endpoint
+echo "Fetching latest version..." >&2
+LATEST_VERSION=$(curl -s https://storage.tdarr.io/versions.json | jq -r 'keys_unsorted | .[0]')
+
+if [[ -z "$LATEST_VERSION" ]]; then
+    echo "Error: Could not fetch latest version from versions.json" >&2
+    exit 1
+fi
+
+echo "Latest version: $LATEST_VERSION" >&2
+
+# Use the current version injected by update.nix, falling back to grepping common.nix for standalone use
+CURRENT_VERSION="${UPDATE_NIX_OLD_VERSION:-$(grep -oP '(?<=version = ")[^"]+' "$COMMON_FILE")}"
+
+if [[ "$CURRENT_VERSION" == "$LATEST_VERSION" ]]; then
+    echo "Tdarr packages are already on the latest version ($LATEST_VERSION)" >&2
+    echo "[]"
+    exit 0
+fi
+
+echo "Updating from $CURRENT_VERSION to $LATEST_VERSION..." >&2
+
+fetch_and_convert() {
+    local url=$1
+    local tmpdir
+    tmpdir=$(mktemp -d)
+    # Clean up temp directory on return
+    trap "rm -rf '$tmpdir'" RETURN
+
+    curl -sSL -o "$tmpdir/archive.zip" "$url" || { echo "Error: failed to download $url" >&2; return 1; }
+    unzip -q "$tmpdir/archive.zip" -d "$tmpdir/unpacked" || { echo "Error: failed to unzip $url" >&2; return 1; }
+    nix hash path "$tmpdir/unpacked"
+}
+
+# Fetch all hashes for both server and node
+echo "Fetching hashes for server version $LATEST_VERSION..." >&2
+server_linux_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_x64/Tdarr_Server.zip")
+server_linux_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_arm64/Tdarr_Server.zip")
+server_darwin_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_x64/Tdarr_Server.zip")
+server_darwin_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_arm64/Tdarr_Server.zip")
+
+echo "Fetching hashes for node version $LATEST_VERSION..." >&2
+node_linux_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_x64/Tdarr_Node.zip")
+node_linux_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_arm64/Tdarr_Node.zip")
+node_darwin_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_x64/Tdarr_Node.zip")
+node_darwin_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_arm64/Tdarr_Node.zip")
+
+# Update common.nix version
+tmpfile=$(mktemp)
+awk -v ver="$LATEST_VERSION" '
+/^  version = / {
+    print "  version = \"" ver "\";"
+    next
+}
+{ print }
+' "$COMMON_FILE" > "$tmpfile"
+mv "$tmpfile" "$COMMON_FILE"
+echo "Updated version in $COMMON_FILE" >&2
+
+# Update server.nix hashes
+tmpfile=$(mktemp)
+awk -v lx64="$server_linux_x64" -v la64="$server_linux_arm64" -v dx64="$server_darwin_x64" -v da64="$server_darwin_arm64" '
+/^  hashes = {$/ {
+    print $0
+    getline; print "    linux_x64 = \"" lx64 "\";"
+    getline; print "    linux_arm64 = \"" la64 "\";"
+    getline; print "    darwin_x64 = \"" dx64 "\";"
+    getline; print "    darwin_arm64 = \"" da64 "\";"
+    getline; print $0
+    next
+}
+{ print }
+' "$SERVER_FILE" > "$tmpfile"
+mv "$tmpfile" "$SERVER_FILE"
+echo "Updated hashes in $SERVER_FILE" >&2
+
+# Update node.nix hashes
+tmpfile=$(mktemp)
+awk -v lx64="$node_linux_x64" -v la64="$node_linux_arm64" -v dx64="$node_darwin_x64" -v da64="$node_darwin_arm64" '
+/^  hashes = {$/ {
+    print $0
+    getline; print "    linux_x64 = \"" lx64 "\";"
+    getline; print "    linux_arm64 = \"" la64 "\";"
+    getline; print "    darwin_x64 = \"" dx64 "\";"
+    getline; print "    darwin_arm64 = \"" da64 "\";"
+    getline; print $0
+    next
+}
+{ print }
+' "$NODE_FILE" > "$tmpfile"
+mv "$tmpfile" "$NODE_FILE"
+echo "Updated hashes in $NODE_FILE" >&2
+
+echo "Successfully updated tdarr to version $LATEST_VERSION" >&2
+
+cat << EOF
+[
+  {
+    "attrPath": "tdarr",
+    "oldVersion": "$CURRENT_VERSION",
+    "newVersion": "$LATEST_VERSION",
+    "files": ["$COMMON_FILE", "$SERVER_FILE", "$NODE_FILE"]
+  }
+]
+EOF
diff --git a/pkgs/tools/misc/tdarr/common.nix b/pkgs/tools/misc/tdarr/common.nix
deleted file mode 100644
index 6553e00a016a..000000000000
--- a/pkgs/tools/misc/tdarr/common.nix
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
-  version = "2.87.01";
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
-    substituteInPlace node_modules/exiftool-vendored/dist/ExifTool.js \
-      --replace-fail '!_fs.existsSync("/usr/bin/perl")' 'false'
-
-    # * Substitute in nixpkgs version of pnpm as autopatchelf breaks the bundled copy see: https://github.com/NixOS/nixpkgs/issues/544841
-    rm ./runtime/pnpm
-    makeWrapper ${pnpm_10}/bin/pnpm ./runtime/pnpm \
-      --prefix PATH : ${lib.makeBinPath [ nodejs ]}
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
-    updateScript = {
-      command = [ ./update-hashes.sh ];
-      supportedFeatures = [ "commit" ];
-    };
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
diff --git a/pkgs/tools/misc/tdarr/default.nix b/pkgs/tools/misc/tdarr/default.nix
deleted file mode 100644
index 048c02b60963..000000000000
--- a/pkgs/tools/misc/tdarr/default.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ callPackage, ccextractor }:
-
-{
-  server = callPackage ./server.nix { inherit ccextractor; };
-  node = callPackage ./node.nix { };
-}
diff --git a/pkgs/tools/misc/tdarr/node.nix b/pkgs/tools/misc/tdarr/node.nix
deleted file mode 100644
index 89fac1ef1c5b..000000000000
--- a/pkgs/tools/misc/tdarr/node.nix
+++ /dev/null
@@ -1,14 +0,0 @@
-{ callPackage, ccextractor }:
-
-callPackage ./common.nix { } {
-  pname = "tdarr-node";
-  component = "node";
-
-  hashes = {
-    linux_x64 = "sha256-F7P0DZ4J10cgwbME1qcWYnJcMlcsALJ+z6u/eVTv5g0=";
-    linux_arm64 = "sha256-oKapd+SjpercZecXCjojbsjHem5oWxctycj/woD0Bwc=";
-    darwin_arm64 = "sha256-muqjEYYTDckM8FesRrE8rAxPOIzMyLcnXOSGcfKfw5Y=";
-  };
-
-  includeInPath = [ ccextractor ];
-}
diff --git a/pkgs/tools/misc/tdarr/server.nix b/pkgs/tools/misc/tdarr/server.nix
deleted file mode 100644
index 873a4afa89df..000000000000
--- a/pkgs/tools/misc/tdarr/server.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ callPackage, ccextractor }:
-
-callPackage ./common.nix { } {
-  pname = "tdarr-server";
-  component = "server";
-
-  hashes = {
-    linux_x64 = "sha256-dAXcBPJ8wOxx4gg50mN6nEgUcDqEOn17eByX2FvphrQ=";
-    linux_arm64 = "sha256-MDDhkSmMTiOEezKpInR86TItkVnX20IKblUf2JUKnKg=";
-    darwin_arm64 = "sha256-NNEvCFZvPJFy6Elh7voeSe847bGVJpnOt/ac5nLEy7Y=";
-  };
-
-  includeInPath = [ ccextractor ];
-  installIcons = true;
-}
diff --git a/pkgs/tools/misc/tdarr/update-hashes.sh b/pkgs/tools/misc/tdarr/update-hashes.sh
deleted file mode 100755
index 9e50086ca940..000000000000
--- a/pkgs/tools/misc/tdarr/update-hashes.sh
+++ /dev/null
@@ -1,123 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -i bash -p curl jq unzip
-set -euo pipefail
-
-# Updates tdarr packages to the latest version
-# This script updates both server and node packages since they share the same version
-
-SCRIPT_DIR="$(dirname "${BASH_SOURCE[0]}")"
-COMMON_FILE="$SCRIPT_DIR/common.nix"
-SERVER_FILE="$SCRIPT_DIR/server.nix"
-NODE_FILE="$SCRIPT_DIR/node.nix"
-
-# Fetch the latest version from the versions.json endpoint
-echo "Fetching latest version..." >&2
-LATEST_VERSION=$(curl -s https://storage.tdarr.io/versions.json | jq -r 'keys_unsorted | .[0]')
-
-if [[ -z "$LATEST_VERSION" ]]; then
-    echo "Error: Could not fetch latest version from versions.json" >&2
-    exit 1
-fi
-
-echo "Latest version: $LATEST_VERSION" >&2
-
-# Use the current version injected by update.nix, falling back to grepping common.nix for standalone use
-CURRENT_VERSION="${UPDATE_NIX_OLD_VERSION:-$(grep -oP '(?<=version = ")[^"]+' "$COMMON_FILE")}"
-
-if [[ "$CURRENT_VERSION" == "$LATEST_VERSION" ]]; then
-    echo "Tdarr packages are already on the latest version ($LATEST_VERSION)" >&2
-    echo "[]"
-    exit 0
-fi
-
-echo "Updating from $CURRENT_VERSION to $LATEST_VERSION..." >&2
-
-fetch_and_convert() {
-    local url=$1
-    local tmpdir
-    tmpdir=$(mktemp -d)
-    # Clean up temp directory on return
-    trap "rm -rf '$tmpdir'" RETURN
-
-    curl -sSL -o "$tmpdir/archive.zip" "$url" || { echo "Error: failed to download $url" >&2; return 1; }
-    unzip -q "$tmpdir/archive.zip" -d "$tmpdir/unpacked" || { echo "Error: failed to unzip $url" >&2; return 1; }
-    nix hash path "$tmpdir/unpacked"
-}
-
-# Fetch all hashes for both server and node
-echo "Fetching hashes for server version $LATEST_VERSION..." >&2
-server_linux_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_x64/Tdarr_Server.zip")
-server_linux_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_arm64/Tdarr_Server.zip")
-server_darwin_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_x64/Tdarr_Server.zip")
-server_darwin_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_arm64/Tdarr_Server.zip")
-
-echo "Fetching hashes for node version $LATEST_VERSION..." >&2
-node_linux_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_x64/Tdarr_Node.zip")
-node_linux_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/linux_arm64/Tdarr_Node.zip")
-node_darwin_x64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_x64/Tdarr_Node.zip")
-node_darwin_arm64=$(fetch_and_convert "https://storage.tdarr.io/versions/$LATEST_VERSION/darwin_arm64/Tdarr_Node.zip")
-
-# Update common.nix version
-tmpfile=$(mktemp)
-awk -v ver="$LATEST_VERSION" '
-/^  version = / {
-    print "  version = \"" ver "\";"
-    next
-}
-{ print }
-' "$COMMON_FILE" > "$tmpfile"
-mv "$tmpfile" "$COMMON_FILE"
-echo "Updated version in $COMMON_FILE" >&2
-
-# Update server.nix hashes
-tmpfile=$(mktemp)
-awk -v lx64="$server_linux_x64" -v la64="$server_linux_arm64" -v dx64="$server_darwin_x64" -v da64="$server_darwin_arm64" '
-/^  hashes = {$/ {
-    print $0
-    getline; print "    linux_x64 = \"" lx64 "\";"
-    getline; print "    linux_arm64 = \"" la64 "\";"
-    getline; print "    darwin_x64 = \"" dx64 "\";"
-    getline; print "    darwin_arm64 = \"" da64 "\";"
-    getline; print $0
-    next
-}
-{ print }
-' "$SERVER_FILE" > "$tmpfile"
-mv "$tmpfile" "$SERVER_FILE"
-echo "Updated hashes in $SERVER_FILE" >&2
-
-# Update node.nix hashes
-tmpfile=$(mktemp)
-awk -v lx64="$node_linux_x64" -v la64="$node_linux_arm64" -v dx64="$node_darwin_x64" -v da64="$node_darwin_arm64" '
-/^  hashes = {$/ {
-    print $0
-    getline; print "    linux_x64 = \"" lx64 "\";"
-    getline; print "    linux_arm64 = \"" la64 "\";"
-    getline; print "    darwin_x64 = \"" dx64 "\";"
-    getline; print "    darwin_arm64 = \"" da64 "\";"
-    getline; print $0
-    next
-}
-{ print }
-' "$NODE_FILE" > "$tmpfile"
-mv "$tmpfile" "$NODE_FILE"
-echo "Updated hashes in $NODE_FILE" >&2
-
-echo "Successfully updated tdarr to version $LATEST_VERSION" >&2
-
-cat << EOF
-[
-  {
-    "attrPath": "tdarr-server",
-    "oldVersion": "$CURRENT_VERSION",
-    "newVersion": "$LATEST_VERSION",
-    "files": ["$COMMON_FILE", "$SERVER_FILE"]
-  },
-  {
-    "attrPath": "tdarr-node",
-    "oldVersion": "$CURRENT_VERSION",
-    "newVersion": "$LATEST_VERSION",
-    "files": ["$COMMON_FILE", "$NODE_FILE"]
-  }
-]
-EOF
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 3f61ba628a1d..1e29c91bb824 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2662,6 +2662,11 @@ mapAliases {
   tclx = throw "'tclx' has been renamed to/replaced by 'tclPackages.tclx'"; # Converted to throw 2025-10-27
   tcp-cutter = throw "tcp-cutter has been removed because it fails to compile and the source url is dead"; # Added 2025-05-25
   tcptrace = throw "tcptrace has been removed as it was broken and upstream is gone"; # Added 2026-02-02
+  tdarr-node = warnAlias "'tdarr-node' has been moved to 'tdarr.node'" tdarr.node; # Added 2026-10-11
+  tdarr-server = warnAlias "'tdarr-server' has been moved to 'tdarr.server'" tdarr.server; # Added 2026-10-11
+  tdarrPackages =
+    warnAlias "'tdarrPackages' has been removed, use 'tdarr.server' and 'tdarr.node' instead"
+      { inherit (tdarr) server node; }; # Added 2026-10-11
   tdesktop = throw "'tdesktop' has been renamed to/replaced by 'telegram-desktop'"; # Converted to throw 2025-10-27
   tdfgo = throw "'tdfgo' has been removed because it was removed from upstream"; # Added 2025-12-18
   tdlib-purple = throw "'tdlib-purple' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2990c87a198..550a304bbc61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2590,11 +2590,6 @@ with pkgs;
 
   tabview = with python3Packages; toPythonApplication tabview;
 
-  tdarrPackages = callPackage ../tools/misc/tdarr { };
-
-  tdarr-server = tdarrPackages.server;
-  tdarr-node = tdarrPackages.node;
-
   inherit (callPackage ../development/tools/pnpm { })
     pnpm_10_29_2
     pnpm_10_34_0
