From: "Beau Harrison" <3767966+beauremus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] porymap: init at 6.3.1
Date: Sat, 09 May 2026 04:41:47 +0000
Message-ID: <518264.patch.d59663f0ebcc@nixpkgs.nixlore.dev>
In-Reply-To: <518264@nixpkgs.nixlore.dev>
References: <518264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518264/commits/d59663f0ebcc0041505cadd2f28219540c395168
X-GitHub-Login: beauremus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/porymap/package.nix | 83 +++++++++++++++++++++++++++++
 1 file changed, 83 insertions(+)
 create mode 100644 pkgs/by-name/po/porymap/package.nix

diff --git a/pkgs/by-name/po/porymap/package.nix b/pkgs/by-name/po/porymap/package.nix
new file mode 100644
index 000000000000..1e9b9bb53551
--- /dev/null
+++ b/pkgs/by-name/po/porymap/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  qt6,
+  gtk3,
+  gsettings-desktop-schemas,
+  adwaita-icon-theme,
+  hicolor-icon-theme,
+  openssl,
+  imagemagick,
+  copyDesktopItems,
+  makeDesktopItem,
+  wrapGAppsHook3,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "porymap";
+  version = "6.3.1";
+
+  src = fetchFromGitHub {
+    owner = "huderlem";
+    repo = "porymap";
+    rev = finalAttrs.version;
+    hash = "sha256-EG09aOgJrIe5X+e/SKcZn+mxkZ2N4mBmRxlEV3LYvgo=";
+  };
+
+  nativeBuildInputs = [
+    qt6.qmake
+    qt6.wrapQtAppsHook
+    wrapGAppsHook3
+    imagemagick
+    copyDesktopItems
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtcharts
+    qt6.qtdeclarative
+    qt6.qtwayland
+    gtk3
+    gsettings-desktop-schemas
+    adwaita-icon-theme
+    hicolor-icon-theme
+    openssl
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "porymap";
+      exec = "porymap";
+      icon = "porymap";
+      desktopName = "Porymap";
+      genericName = "Pokémon Map Editor";
+      categories = [ "Development" ];
+    })
+  ];
+
+  # This app doesn't have an install target in its qmake file
+  installPhase = ''
+    runHook preInstall
+    install -Dm755 porymap $out/bin/porymap
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    magick resources/icons/porymap-icon-2.ico porymap.png
+    icon_file=$(ls porymap-*.png | sort -V | tail -n 1)
+    install -Dm644 "''${icon_file:-porymap.png}" $out/share/icons/hicolor/256x256/apps/porymap.png
+  '';
+
+  meta = {
+    description = "A map editor for the Pokémon generation 3 decompilation projects";
+    homepage = "https://github.com/huderlem/porymap";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ beauremus ];
+    platforms = lib.platforms.linux;
+    mainProgram = "porymap";
+  };
+})
