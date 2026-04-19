From: "sophronesis" <oleksandr.buzynnyi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nirimod: init at 0-unstable-2026-07-27
Date: Sun, 19 Apr 2026 09:33:00 +0000
Message-ID: <511328.patch.bb8ac5e7cd01@nixpkgs.nixlore.dev>
In-Reply-To: <511328@nixpkgs.nixlore.dev>
References: <511328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511328/commits/bb8ac5e7cd0104b84b3197d7fbfcfedf360d77c6
X-GitHub-Login: sophronesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/ni/nirimod/package.nix | 89 +++++++++++++++++++++++++++++
 1 file changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/ni/nirimod/package.nix

diff --git a/pkgs/by-name/ni/nirimod/package.nix b/pkgs/by-name/ni/nirimod/package.nix
new file mode 100644
index 000000000000..acb923800b84
--- /dev/null
+++ b/pkgs/by-name/ni/nirimod/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  copyDesktopItems,
+  gobject-introspection,
+  gtk4,
+  libadwaita,
+  makeDesktopItem,
+  unstableGitUpdater,
+  wrapGAppsHook4,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "nirimod";
+  version = "0-unstable-2026-07-27";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "srinivasr";
+    repo = "nirimod";
+    rev = "fb62bb30a060cb37868231846810c98bc1eb22d4";
+    hash = "sha256-h4p5Nn7xFTJ+aHw2FALwMygDM5l0GXakvEwRxadx87k=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    gobject-introspection
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  dependencies = [ python3Packages.pygobject3 ];
+
+  postInstall = ''
+    install -Dm644 data/nirimod.svg $out/share/icons/hicolor/scalable/apps/nirimod.svg
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "io.github.nirimod";
+      exec = "nirimod";
+      icon = "nirimod";
+      desktopName = "NiriMod";
+      genericName = "Compositor Settings";
+      comment = "GUI configuration manager for the niri Wayland compositor";
+      categories = [
+        "Utility"
+        "Settings"
+        "DesktopSettings"
+      ];
+      keywords = [
+        "compositor"
+        "windowmanager"
+        "wayland"
+        "niri"
+        "settings"
+        "config"
+      ];
+      startupNotify = true;
+      startupWMClass = "nirimod";
+    })
+  ];
+
+  dontWrapGApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Visual configuration interface for the niri Wayland compositor";
+    homepage = "https://github.com/srinivasr/nirimod";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sophronesis ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nirimod";
+  };
+}
