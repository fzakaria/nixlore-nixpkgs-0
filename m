From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/67] lavanda-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:23 +0000
Message-ID: <544598.patch.7fb43cc4bec0@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/7fb43cc4bec0d7635316114b07aebb0d0f610d03
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/la/lavanda-gtk-theme/package.nix | 52 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 52 deletions(-)
 delete mode 100644 pkgs/by-name/la/lavanda-gtk-theme/package.nix

diff --git a/pkgs/by-name/la/lavanda-gtk-theme/package.nix b/pkgs/by-name/la/lavanda-gtk-theme/package.nix
deleted file mode 100644
index c1b90a389779..000000000000
--- a/pkgs/by-name/la/lavanda-gtk-theme/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  fetchFromGitHub,
-  gnome-themes-extra,
-  gtk-engine-murrine,
-  jdupes,
-  lib,
-  sassc,
-  stdenvNoCC,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "lavanda-gtk-theme";
-  version = "2024-04-28";
-
-  src = fetchFromGitHub {
-    owner = "vinceliuice";
-    repo = "Lavanda-gtk-theme";
-    rev = version;
-    hash = "sha256-2ryhdgLHSNXdV9QesdB0rpXkr3i2vVqXWDDC5fNuL1c=";
-  };
-
-  nativeBuildInputs = [
-    jdupes
-    sassc
-  ];
-
-  buildInputs = [ gnome-themes-extra ];
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  preInstall = ''
-    mkdir -p $out/share/themes
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    bash install.sh -d $out/share/themes
-
-    jdupes --quiet --link-soft --recurse $out/share
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Lavanda gtk theme for linux desktops";
-    homepage = "https://github.com/vinceliuice/Lavanda-gtk-theme";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dretyuiop ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9a696258fe2c..e64b9e80b792 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1222,6 +1222,7 @@ mapAliases {
   LASzip = throw "'LASzip' has been renamed to/replaced by 'laszip'"; # Converted to throw 2025-10-27
   latinmodern-math = throw "'latinmodern-math' has been renamed to/replaced by 'lmmath'"; # Converted to throw 2025-10-27
   latte-dock = throw "'latte-dock' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
+  lavanda-gtk-theme = throw "'lavanda-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   layan-kde = throw "'layan-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   lazarus-qt = throw "'lazarus-qt' has been renamed to/replaced by 'lazarus-qt5'"; # Converted to throw 2025-10-27
   leaf = throw "'leaf' has been removed as it is unmaintained. Consider using 'fastfetch' instead"; # Added 2026-04-24
