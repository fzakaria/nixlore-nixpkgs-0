From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/67] andromeda-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:03 +0000
Message-ID: <544598.patch.88809b5e8c9b@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/88809b5e8c9b7c1c7eb7b4d38a851cc02d3d13cf
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 .../an/andromeda-gtk-theme/package.nix        | 69 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 69 deletions(-)
 delete mode 100644 pkgs/by-name/an/andromeda-gtk-theme/package.nix

diff --git a/pkgs/by-name/an/andromeda-gtk-theme/package.nix b/pkgs/by-name/an/andromeda-gtk-theme/package.nix
deleted file mode 100644
index 281c0eee0b57..000000000000
--- a/pkgs/by-name/an/andromeda-gtk-theme/package.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gtk-engine-murrine,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "andromeda-gtk-theme";
-  version = "0-unstable-2024-06-24";
-
-  srcs = [
-    (fetchFromGitHub {
-      owner = "EliverLara";
-      repo = "Andromeda-gtk";
-      rev = "1d86d5cab146a1841bfe2e5c4f0a109b315cfd98";
-      hash = "sha256-YzmNo7WZjF/BLKgT2wJXk0ms8bb5AydFcfPzFmRrhkU=";
-      name = "Andromeda";
-    })
-
-    (fetchFromGitHub {
-      owner = "EliverLara";
-      repo = "Andromeda-gtk";
-      rev = "7b0f5508269695054306eec10bd56ef5598ddf4a";
-      hash = "sha256-Bi5G3zs1bFYbOf74864eZHPUIJvBbByQNtDfqkNUSxo=";
-      name = "Andromeda-standard-buttons";
-    })
-  ];
-
-  sourceRoot = ".";
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/themes
-    cp -a Andromeda* $out/share/themes
-
-    # remove uneeded files, which are not distributed in https://www.gnome-look.org/p/2039961/
-    rm -rf $out/share/themes/*/.gitignore
-    rm -rf $out/share/themes/*/Art
-    rm -rf $out/share/themes/*/LICENSE
-    rm -rf $out/share/themes/*/README.md
-    rm -rf $out/share/themes/*/{package.json,package-lock.json,Gulpfile.js}
-    rm -rf $out/share/themes/*/src
-    rm -rf $out/share/themes/*/cinnamon/*.scss
-    rm -rf $out/share/themes/*/gnome-shell/{earlier-versions,extensions,*.scss}
-    rm -rf $out/share/themes/*/gtk-2.0/{assets.svg,assets.txt,links.fish,render-assets.sh}
-    rm -rf $out/share/themes/*/gtk-3.0/{apps,widgets,*.scss}
-    rm -rf $out/share/themes/*/gtk-4.0/{apps,widgets,*.scss}
-    rm -rf $out/share/themes/*/xfwm4/{assets,render_assets.fish}
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Elegant dark theme for gnome, mate, budgie, cinnamon, xfce";
-    homepage = "https://github.com/EliverLara/Andromeda-gtk";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      jakedevs
-      romildo
-    ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 90080c45cbdb..3c8b3d8c2399 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -300,6 +300,7 @@ mapAliases {
   androidndkPkgs_24 = throw "androidndkPkgs_24 has been removed, as it is EOL"; # Added 2025-08-09
   androidndkPkgs_25 = throw "androidndkPkgs_25 has been removed, as it is EOL"; # Added 2025-08-09
   androidndkPkgs_26 = throw "androidndkPkgs_26 has been removed, as it is EOL"; # Added 2025-08-09
+  andromeda-gtk-theme = throw "'andromeda-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   anew = throw "'anew' has been removed, as it has been unmaintained upstream since March 2022"; # Added 2026-01-01
   anime-downloader = throw "'anime-downloader' has been removed as it was broken and unmaintained. Consider using 'animdl' instead"; # Added 2026-05-03
   anonymousPro = anonymous-pro-fonts; # Added 2026-02-08
