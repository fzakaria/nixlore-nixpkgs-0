From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/67] materia-theme: remove
Date: Wed, 22 Jul 2026 15:57:35 +0000
Message-ID: <544598.patch.ecd317db5284@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/ecd317db5284dad1d739c6a43b61481ef04a87a1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/ma/materia-theme/package.nix | 54 -----------------------
 pkgs/top-level/aliases.nix                |  1 +
 2 files changed, 1 insertion(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/ma/materia-theme/package.nix

diff --git a/pkgs/by-name/ma/materia-theme/package.nix b/pkgs/by-name/ma/materia-theme/package.nix
deleted file mode 100644
index 109d87adc303..000000000000
--- a/pkgs/by-name/ma/materia-theme/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  sassc,
-  gnome-shell,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  gdk-pixbuf,
-  librsvg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "materia-theme";
-  version = "20210322";
-
-  src = fetchFromGitHub {
-    owner = "nana-4";
-    repo = "materia-theme";
-    rev = "v${version}";
-    sha256 = "1fsicmcni70jkl4jb3fvh7yv0v9jhb8nwjzdq8vfwn256qyk0xvl";
-  };
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    sassc
-  ];
-
-  buildInputs = [
-    gnome-themes-extra
-    gdk-pixbuf
-    librsvg
-  ];
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  mesonFlags = [
-    "-Dgnome_shell_version=${lib.versions.majorMinor gnome-shell.version}"
-  ];
-
-  postInstall = ''
-    rm $out/share/themes/*/COPYING
-  '';
-
-  meta = {
-    description = "Material Design theme for GNOME/GTK based desktop environments";
-    homepage = "https://github.com/nana-4/materia-theme";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 94b4fb5864f1..da5bf70c6ddf 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1557,6 +1557,7 @@ mapAliases {
   massif-visualizer = throw "'massif-visualizer' has been removed due to outdated KF5 dependencies."; # Added 2026-05-01
   mastodon-bot = throw "'mastodon-bot' has been removed because it was archived by upstream in 2021."; # Added 2025-11-07
   matcha-gtk-theme = throw "'matcha-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
+  materia-theme = throw "'materia-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   material-kwin-decoration = throw "'material-kwin-decoration' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   mathlibtools = throw "mathlibtools has been removed as it was archived upstream in 2023"; # Added 2025-07-09
   matomo_5 = throw "'matomo_5' has been renamed to/replaced by 'matomo'"; # Converted to throw 2025-10-27
