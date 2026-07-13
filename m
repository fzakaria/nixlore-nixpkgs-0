From: "EarthGman" <EarthGman@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] star-pixel-icons: init at 0-unstable-03-09-2025
Date: Mon, 13 Jul 2026 01:15:32 +0000
Message-ID: <541272.patch.d79664e1dff7@nixpkgs.nixlore.dev>
In-Reply-To: <541272@nixpkgs.nixlore.dev>
References: <541272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541272/commits/d79664e1dff7307f72d36f201d926c6819f5cfca
X-GitHub-Login: EarthGman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add strictDeps and __structuredAttrs
---
 pkgs/by-name/st/star-pixel-icons/package.nix | 58 ++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/st/star-pixel-icons/package.nix

diff --git a/pkgs/by-name/st/star-pixel-icons/package.nix b/pkgs/by-name/st/star-pixel-icons/package.nix
new file mode 100644
index 000000000000..97ec74ac9a84
--- /dev/null
+++ b/pkgs/by-name/st/star-pixel-icons/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  hicolor-icon-theme,
+  adwaita-icon-theme,
+  kdePackages,
+  gnome-icon-theme,
+  gtk3,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "star-pixel-icons";
+  version = "0-unstable-03-09-2025";
+
+  src = fetchFromGitHub {
+    owner = "Starciad";
+    repo = "star-pixel-icons-theme";
+    rev = "44625afc5ee831f1513d6687c601d4805892129c";
+    hash = "sha256-XDAWlCbdVAC74qZ/E1sok9jRkB0yForhQnVVg1WYnQc=";
+  };
+
+  nativeBuildInputs = [ gtk3 ];
+
+  propagatedBuildInputs = [
+    hicolor-icon-theme
+    adwaita-icon-theme
+    gnome-icon-theme
+    kdePackages.breeze-icons
+    kdePackages.oxygen-icons
+  ];
+
+  dontDropIconThemeCache = true;
+
+  dontWrapQtApps = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    ICON_DIR=$out/share/icons/star-pixel-icons
+    mkdir -p $ICON_DIR
+    cp -r src/SPI/* $ICON_DIR
+    gtk-update-icon-cache $ICON_DIR
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://github.com/Starciad/star-pixel-icons-theme";
+    description = "Pixel icon theme for Linux";
+    license = lib.licenses.cc-by-sa-40;
+    platforms = lib.platforms.linux;
+    maintainers = [ lib.maintainers.EarthGman ];
+  };
+}
