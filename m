From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] numix-solarized-gtk-theme: reinit at 20230408
Date: Tue, 29 Sep 2026 22:20:58 +0000
Message-ID: <568405.patch.a4bd8c6adc69@nixpkgs.nixlore.dev>
In-Reply-To: <568405@nixpkgs.nixlore.dev>
References: <568405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568405/commits/a4bd8c6adc692fd56c4095a084faf47f27e22516
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 .../nu/numix-solarized-gtk-theme/package.nix  | 78 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  1 -
 2 files changed, 78 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix

diff --git a/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix b/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix
new file mode 100644
index 000000000000..51a233161e33
--- /dev/null
+++ b/pkgs/by-name/nu/numix-solarized-gtk-theme/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gdk-pixbuf,
+  glib,
+  inkscape,
+  nix-update-script,
+  python3,
+  sassc,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "numix-solarized-gtk-theme";
+  version = "20230408";
+
+  src = fetchFromGitHub {
+    owner = "Ferdi265";
+    repo = "numix-solarized-gtk-theme";
+    tag = finalAttrs.version;
+    hash = "sha256-r5xCe8Ew+/SuCUaZ0yjlumORTy/y1VwbQQjQ6uEyGsY=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    gdk-pixbuf
+    glib
+    inkscape
+    python3
+    sassc
+  ];
+
+  postPatch = ''
+    patchShebangs scripts
+
+    substituteInPlace Makefile \
+      --replace-fail '$(DESTDIR)'/usr $out
+
+    # The GTK2 theme needs gtk-engine-murrine, which is no longer packaged.
+    # Removing the sources also keeps the preprocess step from generating its
+    # gtkrc once per colour variant.
+    rm -r src/gtk-2.0
+    substituteInPlace scripts/utils.sh \
+      --replace-fail 'assets gtk-2.0 metacity-1' 'assets metacity-1'
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    for theme in colors/*.colors; do
+      theme="''${theme##*/}"
+      make THEME="''${theme/.colors/}" install
+    done
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Solarized versions of the Numix GTK theme";
+    longDescription = ''
+      This is a fork of the Numix GTK theme that replaces the colors of the theme
+      and icons to use the solarized theme with a solarized green accent color.
+      This theme supports both the dark and light theme, just as Numix proper.
+    '';
+    homepage = "https://github.com/Ferdi265/numix-solarized-gtk-theme";
+    downloadPage = "https://github.com/Ferdi265/numix-solarized-gtk-theme/releases";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ FlorianFranzen ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d37d58656ef..d37975784c28 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1919,7 +1919,6 @@ mapAliases {
   nufraw-thumbnailer = throw "'nufraw-thumbnailer' has been removed as the UI depended on the deprecated GTK2 engine."; # Added 2026-08-03
   nuget-to-nix = throw "nuget-to-nix has been removed as it was deprecated in favor of nuget-to-json. Please use nuget-to-json instead"; # Added 2025-08-28
   numix-gtk-theme = throw "'numix-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
-  numix-solarized-gtk-theme = throw "'numix-solarized-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   numix-sx-gtk-theme = throw "'numix-sx-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   nushellFull = throw "'nushellFull' has been renamed to/replaced by 'nushell'"; # Converted to throw 2025-10-27
   nuXmv = warnAlias "'nuXmv' has been renamed to 'nuxmv'" nuxmv; # Added 2026-02-08
