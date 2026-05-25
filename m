From: "Karolis Stasaitis" <contact@carlossless.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q2repro: init at 0-unstable-2026-09-27
Date: Mon, 25 May 2026 12:33:57 +0000
Message-ID: <523993.patch.d659a91e4874@nixpkgs.nixlore.dev>
In-Reply-To: <523993@nixpkgs.nixlore.dev>
References: <523993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523993/commits/d659a91e487479fc8eb24c4bd84e3bd161d720ca
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q2/q2repro/package.nix | 167 ++++++++++++++++++++++++++++
 pkgs/by-name/q2/q2repro/update.sh   |  23 ++++
 2 files changed, 190 insertions(+)
 create mode 100644 pkgs/by-name/q2/q2repro/package.nix
 create mode 100755 pkgs/by-name/q2/q2repro/update.sh

diff --git a/pkgs/by-name/q2/q2repro/package.nix b/pkgs/by-name/q2/q2repro/package.nix
new file mode 100644
index 000000000000..e4bb0ef08079
--- /dev/null
+++ b/pkgs/by-name/q2/q2repro/package.nix
@@ -0,0 +1,167 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  pkg-config,
+  ninja,
+  zlib,
+  libpng,
+  libjpeg,
+  curl,
+  SDL2,
+  openal-soft,
+  libGL,
+  fmt,
+  jsoncpp,
+  libx11,
+  libxi,
+  wayland,
+  wayland-protocols,
+  libdecor,
+  ffmpeg,
+  wayland-scanner,
+  makeBinaryWrapper,
+  versionCheckHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  desktopToDarwinBundle,
+  x11Support ? stdenv.hostPlatform.isLinux,
+  waylandSupport ? stdenv.hostPlatform.isLinux,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "q2repro";
+  version = "0-unstable-2026-09-27";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromGitHub {
+    owner = "Paril";
+    repo = "q2repro";
+    rev = "e6b9273672a1d6ea65038ce9033979b25f1b94be";
+    fetchSubmodules = true;
+    hash = "sha256-PeA2EuA7XBH9fhorkPtMD6UvHgajYwMtf8MRBXnCr28=";
+  };
+
+  # build date and rev number is displayed in the game's console
+  revCount = "4613"; # git rev-list --count ${src.rev}
+  SOURCE_DATE_EPOCH = "1790475158"; # git show -s --format=%ct ${src.rev}
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+    makeBinaryWrapper
+    copyDesktopItems
+  ]
+  ++ lib.optional waylandSupport wayland-scanner
+  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
+
+  buildInputs = [
+    zlib
+    libpng
+    libjpeg
+    curl
+    SDL2
+    libGL
+    ffmpeg
+    openal-soft
+    # required by the bundled re-release game DLL (subprojects/rerelease-game)
+    fmt
+    jsoncpp
+  ]
+  ++ lib.optionals waylandSupport [
+    wayland
+    wayland-protocols
+    libdecor
+  ]
+  ++ lib.optionals x11Support [
+    libx11
+    libxi
+  ];
+
+  mesonBuildType = "release";
+
+  mesonFlags = [
+    (lib.mesonBool "anticheat-server" true)
+    (lib.mesonBool "packetdup-hack" true)
+    # install into the standard prefix layout (bin/, lib/, share/) instead of
+    # the portable single-directory layout used by default
+    (lib.mesonBool "system-wide" true)
+    # client-gtv (duplicate `psFlags` member) and variable-fps (redefinition of
+    # `set_server_fps`, which is now compiled in unconditionally) currently fail
+    # to build, so both are left at their upstream default of disabled.
+    (lib.mesonEnable "wayland" waylandSupport)
+    (lib.mesonEnable "x11" x11Support)
+    (lib.mesonEnable "icmp-errors" stdenv.hostPlatform.isLinux)
+    (lib.mesonEnable "windows-crash-dumps" false)
+  ];
+
+  internalVersion = "r${finalAttrs.revCount}~${builtins.substring 0 8 finalAttrs.src.rev}";
+  postPatch = ''
+    echo '${finalAttrs.internalVersion}' > VERSION
+
+    # The bundled re-release game library (subprojects/rerelease-game) only
+    # marks its GetGameAPI entry point visible on Windows/Linux/BSD; on macOS
+    # the export macro expands to nothing, so with hidden symbol visibility the
+    # engine loads the dylib but cannot resolve GetGameAPI and aborts with
+    # "Failed to load game library". Treat Apple like the other platforms that
+    # use the visibility attribute.
+    substituteInPlace subprojects/rerelease-game/rerelease/game.h \
+      --replace-fail \
+        'defined(__linux__) || defined(__FreeBSD__) || defined(__OpenBSD__)' \
+        'defined(__linux__) || defined(__FreeBSD__) || defined(__OpenBSD__) || defined(__APPLE__)'
+  '';
+
+  postInstall =
+    let
+      ldLibraryPathEnvName =
+        if stdenv.hostPlatform.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+    in
+    ''
+      for bin in q2repro q2reproded; do
+        mv -v $out/bin/$bin $out/bin/$bin-unwrapped
+        makeWrapper $out/bin/$bin-unwrapped $out/bin/$bin \
+          --prefix ${ldLibraryPathEnvName} : "${lib.makeLibraryPath finalAttrs.buildInputs}"
+      done
+
+      install -D ${finalAttrs.src}/src/unix/res/q2pro.xpm $out/share/icons/hicolor/32x32/apps/q2repro.xpm
+    '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  preVersionCheck = ''
+    export version='${finalAttrs.internalVersion}'
+  '';
+  doInstallCheck = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "q2repro";
+      desktopName = "Q2REPRO";
+      exec = if stdenv.hostPlatform.isDarwin then "q2repro" else "q2repro +connect %u";
+      icon = "q2repro";
+      terminal = false;
+      mimeTypes = [
+        "x-scheme-handler/quake2"
+      ];
+      type = "Application";
+      categories = [
+        "Game"
+        "ActionGame"
+      ];
+    })
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Fork of Q2PRO designed to be a drop-in replacement of the Kex Quake II re-release engine";
+    homepage = "https://github.com/Paril/q2repro";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ carlossless ];
+    platforms = lib.platforms.unix;
+    mainProgram = "q2repro";
+  };
+})
diff --git a/pkgs/by-name/q2/q2repro/update.sh b/pkgs/by-name/q2/q2repro/update.sh
new file mode 100755
index 000000000000..654be0644d67
--- /dev/null
+++ b/pkgs/by-name/q2/q2repro/update.sh
@@ -0,0 +1,23 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p git common-updater-scripts
+set -euo pipefail
+
+attr="q2repro"
+
+tmpdir=$(mktemp -d "/tmp/$attr.XXX")
+repo="$tmpdir/repo"
+trap 'rm -rf $tmpdir' EXIT
+
+git clone https://github.com/Paril/q2repro.git "$repo"
+
+rev="$(git -C "$repo" rev-parse HEAD)"
+revCount="$(git -C "$repo" rev-list --count HEAD)"
+sourceDate="$(git -C "$repo" show -s --format=%cd --date=format:'%Y-%m-%d' HEAD)"
+sourceDateEpoch="$(git -C "$repo" show -s --format=%ct HEAD)"
+version="0-unstable-$sourceDate"
+
+echo "Updating q2repro to version $version (rev: $rev, date: $sourceDateEpoch)"
+
+update-source-version "$attr" "$version" --rev="${rev}"
+update-source-version "$attr" "$revCount" --ignore-same-hash --version-key=revCount
+update-source-version "$attr" "$sourceDateEpoch" --ignore-same-hash --version-key=SOURCE_DATE_EPOCH
