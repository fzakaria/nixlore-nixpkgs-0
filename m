From: "Jake Park" <me@jakepark.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mantle: init at 0.0.21
Date: Mon, 30 Nov 2026 03:55:32 +0000
Message-ID: <595357.patch.f061c86c066d@nixpkgs.nixlore.dev>
In-Reply-To: <595357@nixpkgs.nixlore.dev>
References: <595357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595357/commits/f061c86c066d741311cbd94271ac8b29a20fbfbf
X-GitHub-Login: JakeHPark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the LIFX desktop controller from its tagged Rust source. Install a desktop entry and icon, and run the application from an XDG state directory so its log files have a consistent location.
---
 pkgs/by-name/ma/mantle/package.nix | 105 +++++++++++++++++++++++++++++
 pkgs/by-name/ma/mantle/update.sh   |  16 +++++
 2 files changed, 121 insertions(+)
 create mode 100644 pkgs/by-name/ma/mantle/package.nix
 create mode 100755 pkgs/by-name/ma/mantle/update.sh

diff --git a/pkgs/by-name/ma/mantle/package.nix b/pkgs/by-name/ma/mantle/package.nix
new file mode 100644
index 000000000000..a24a1e06392b
--- /dev/null
+++ b/pkgs/by-name/ma/mantle/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+  stdenv,
+  alsa-lib,
+  gtk3,
+  libayatana-appindicator,
+  libevdev,
+  libGL,
+  libglvnd,
+  libx11,
+  libxcursor,
+  libxi,
+  libxkbcommon,
+  libxrandr,
+  libxtst,
+  mesa,
+  udev,
+  wayland,
+  xdotool,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "mantle";
+  version = "0.0.21";
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "samclane";
+    repo = "mantle";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L81+uK1rLzO5iY2FyS6JTxTtn/1UqEPkTzrrfX5kSao=";
+  };
+
+  cargoHash = "sha256-7MiJzuPJVG6TPiHLTAhqC8DOx+a/sWmbMnCLgN7jNbM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    alsa-lib
+    gtk3
+    libayatana-appindicator
+    libevdev
+    libGL
+    libglvnd
+    libx11
+    libxcursor
+    libxi
+    libxkbcommon
+    libxrandr
+    libxtst
+    mesa
+    udev
+    wayland
+    xdotool
+  ];
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "mantle";
+      desktopName = "Mantle";
+      genericName = "LIFX Controller";
+      comment = "Discover and control LIFX smart lights";
+      exec = "mantle";
+      icon = "mantle";
+      terminal = false;
+      categories = [ "Utility" ];
+    })
+  ];
+
+  # Mantle creates logs in the current working directory, so we move it to a consistent location.
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/mantle \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs} \
+      --run 'dir="''${XDG_STATE_HOME:-$HOME/.local/state}/mantle"; mkdir -p "$dir"; cd "$dir"'
+
+    install -Dm644 res/logo32.png $out/share/icons/hicolor/32x32/apps/mantle.png
+  '';
+
+  checkFlags = [
+    "--skip=app::tests::tray_menu_creation_requires_gtk_init"
+  ];
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Desktop application for discovering and controlling LIFX smart lights";
+    homepage = "https://github.com/samclane/mantle";
+    changelog = "https://github.com/samclane/mantle/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.JakeHPark ];
+    mainProgram = "mantle";
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/ma/mantle/update.sh b/pkgs/by-name/ma/mantle/update.sh
new file mode 100755
index 000000000000..51f14fb2b767
--- /dev/null
+++ b/pkgs/by-name/ma/mantle/update.sh
@@ -0,0 +1,16 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i bash -p curl jq nix-update
+
+set -euo pipefail
+
+owner="samclane"
+repo="mantle"
+attr="${UPDATE_NIX_ATTR_PATH:-mantle}"
+
+version="$(
+  curl -fsSL "https://api.github.com/repos/${owner}/${repo}/releases/latest" |
+    jq -r '.tag_name' |
+    sed 's/^v//'
+)"
+
+nix-update "$attr" --version "$version"
