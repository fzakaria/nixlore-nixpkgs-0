From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] arc-theme: reinit without gtk2 theme
Date: Sat, 15 Aug 2026 19:32:06 +0000
Message-ID: <553074.patch.a4cd9d7302a7@nixpkgs.nixlore.dev>
In-Reply-To: <553074@nixpkgs.nixlore.dev>
References: <553074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553074/commits/a4cd9d7302a7475855abb3cfc24d5e3d99a04dbe
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-theme/package.nix | 68 +++++++++++++++++++++++++++
 pkgs/top-level/aliases.nix            |  1 -
 2 files changed, 68 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/ar/arc-theme/package.nix

diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
new file mode 100644
index 000000000000..9d1c0697fcc1
--- /dev/null
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  glib,
+  inkscape,
+  meson,
+  ninja,
+  python3,
+  sassc,
+  makeFontsConf,
+  cinnamon,
+  gnome-shell,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "arc-theme";
+  version = "20221218";
+
+  src = fetchFromGitHub {
+    owner = "jnsh";
+    repo = "arc-theme";
+    tag = finalAttrs.version;
+    hash = "sha256-7VmqsUCeG5GwmrVdt9BJj0eZ/1v+no/05KwGFb7E9ns=";
+  };
+
+  nativeBuildInputs = [
+    glib # for glib-compile-resources
+    inkscape
+    meson
+    ninja
+    python3
+    sassc
+  ];
+
+  postPatch = ''
+    patchShebangs meson/install-file.py
+  '';
+
+  preBuild = ''
+    # Shut up inkscape's warnings about creating profile directory
+    export HOME="$TMPDIR"
+  '';
+
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = makeFontsConf { fontDirectories = [ ]; };
+
+  mesonFlags = [
+    # Exclude gtk2 since it's no longer supported
+    "-Dthemes=cinnamon,gnome-shell,gtk3,gtk4,metacity,plank,unity,xfwm"
+    # "-Dvariants=light,darker,dark,lighter"
+    "-Dcinnamon_version=${cinnamon.version}"
+    "-Dgnome_shell_version=${gnome-shell.version}"
+    # You will need to patch gdm to make use of this.
+    "-Dgnome_shell_gresource=true"
+  ];
+
+  meta = {
+    description = "Flat theme with transparent elements for GTK 3, GTK 2 and Gnome Shell";
+    homepage = "https://github.com/jnsh/arc-theme";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      simonvandel
+      romildo
+    ];
+  };
+})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e10d08b3f8cc..aba29a36538b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -330,7 +330,6 @@ mapAliases {
   appthreat-depscan = throw "'appthreat-depscan' has been renamed to/replaced by 'dep-scan'"; # Converted to throw 2025-10-27
   arangodb = throw "arangodb has been removed, as it was unmaintained and the packaged version does not build with supported GCC versions"; # Added 2025-08-12
   arc-browser = throw "arc-browser was removed due to being unmaintained"; # Added 2025-09-03
-  arc-theme = throw "'arc-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   arc_unpacker = throw "'arc_unpacker' has been moved to 'arc-unpacker'"; # Added 2026-07-28
   archi = throw "'archi' has been removed, since its upstream maintainers do not want it packaged"; # Added 2025-11-18
   archipelago-minecraft = throw "archipelago-minecraft has been removed, as upstream no longer ships minecraft as a default APWorld."; # Added 2025-07-15
