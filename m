From: "Silk" <quotestrife@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Added mignon pastel icon theme
Date: Fri, 12 Sep 2025 21:48:03 +0000
Message-ID: <442488.patch.db85e59bd094@nixpkgs.nixlore.dev>
In-Reply-To: <442488@nixpkgs.nixlore.dev>
References: <442488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442488/commits/db85e59bd094bc31a4f90438774cb02a671cc556
X-GitHub-Login: quotejericho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mignon-icon-theme/package.nix | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/mi/mignon-icon-theme/package.nix

diff --git a/pkgs/by-name/mi/mignon-icon-theme/package.nix b/pkgs/by-name/mi/mignon-icon-theme/package.nix
new file mode 100644
index 000000000000..df034d88d841
--- /dev/null
+++ b/pkgs/by-name/mi/mignon-icon-theme/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  runCommandNoCC,
+  fetchFromGitHub,
+  gtk3,
+  kdePackages,
+  hicolor-icon-theme,
+  adwaita-icon-theme,
+  mint-y-icons,
+}:
+
+runCommandNoCC "mignon-icon-theme-unstable-2025-09-05" {
+  pname = "mignon-icon-theme";
+  version = "unstable-2025-09-05";
+
+  src = fetchFromGitHub {
+    owner = "IgorFerreiraMoraes";
+    repo = "Mignon-icon-theme";
+    rev = "5b065dba10b0fbaec6f8e65e604f3fca193c31a4";
+    hash = "sha256-Rtr6NFGVMgs1Oqu/XqHiqaWeGsuvFzdwd/kbqTntQUg=";
+  };
+
+  buildInputs = [
+    gtk3
+    mint-y-icons
+    hicolor-icon-theme
+    adwaita-icon-theme
+    kdePackages.breeze-icons
+  ];
+
+  dontBuild = true;
+  dontDropIconThemeCache = true;
+
+  meta = with lib; {
+    description = "Flat, Pastel, Cute Icons for Linux";
+    homepage = "https://github.com/IgorFerreiraMoraes/Mignon-icon-theme";
+    license = lib.licenses.gpl3Only;
+    maintainers = with maintainers; [ Silk-OT ];
+    mainProgram = "mignon-icon-theme";
+    platforms = platforms.linux;
+  };
+} ''
+  theme_name="Mignon-pastel"
+  theme_color='#99C0ED'
+  dest="$out/share/icons/$theme_name"
+  mkdir -p "$dest"
+
+  cp -r $src/* .
+  chmod u+w -R .
+  sed -i "s/%NAME%/''${theme_name//-/ }/g" "./src/index.theme"
+  cp -r ./src/index.theme "$dest/index.theme"
+
+  mkdir -p "$dest/scalable"
+
+  sed -i "s/#5294e2/$theme_color/g" "./src/scalable/apps/"*.svg "./src/scalable/places/"default-*.svg
+  sed -i "/\ColorScheme-Highlight/s/currentColor/$theme_color/" "./src/scalable/places/"default-*.svg
+  sed -i "/\ColorScheme-Background/s/currentColor/#ffffff/" "./src/scalable/places/"default-*.svg
+
+  cp -r ./src/scalable/{apps,devices,mimetypes} "$dest/scalable"
+  cp -r ./src/scalable/places "$dest/scalable/places"
+
+  cp -r links/scalable "$dest/"
+
+  find "$dest" -xtype l -exec rm {} +
+
+  ln -sr "$dest/scalable" "$dest/scalable@2x"
+''
