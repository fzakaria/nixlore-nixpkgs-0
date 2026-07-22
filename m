From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/67] layan-gtk-theme: remove
Date: Wed, 22 Jul 2026 15:57:24 +0000
Message-ID: <544598.patch.ec165b31ec60@nixpkgs.nixlore.dev>
In-Reply-To: <544598@nixpkgs.nixlore.dev>
References: <544598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544598/commits/ec165b31ec600a05f5d2fc869a5b87773af9650e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on gtk-engine-murrine, which is being removed from nixpkgs.
---
 pkgs/by-name/la/layan-gtk-theme/package.nix | 39 ---------------------
 pkgs/top-level/aliases.nix                  |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/la/layan-gtk-theme/package.nix

diff --git a/pkgs/by-name/la/layan-gtk-theme/package.nix b/pkgs/by-name/la/layan-gtk-theme/package.nix
deleted file mode 100644
index 4fd104475f92..000000000000
--- a/pkgs/by-name/la/layan-gtk-theme/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenv,
-  fetchFromGitHub,
-  lib,
-  gtk-engine-murrine,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "layan-gtk-theme";
-  version = "2023-05-23";
-
-  src = fetchFromGitHub {
-    owner = "vinceliuice";
-    repo = "layan-gtk-theme";
-    rev = finalAttrs.version;
-    sha256 = "sha256-R8QxDMOXzDIfioAvvescLAu6NjJQ9zhf/niQTXZr+yA=";
-  };
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  postPatch = ''
-    patchShebangs install.sh
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/share/themes
-    unset name && ./install.sh -d $out/share/themes
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Flat Material Design theme for GTK 3, GTK 2 and Gnome-Shell";
-    homepage = "https://github.com/vinceliuice/Layan-gtk-theme";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.vanilla ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index e64b9e80b792..536edea86b4e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1223,6 +1223,7 @@ mapAliases {
   latinmodern-math = throw "'latinmodern-math' has been renamed to/replaced by 'lmmath'"; # Converted to throw 2025-10-27
   latte-dock = throw "'latte-dock' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   lavanda-gtk-theme = throw "'lavanda-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
+  layan-gtk-theme = throw "'layan-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   layan-kde = throw "'layan-kde' has been removed, as it is only compatible with Plasma 5, which is EOL"; # Added 2025-08-20
   lazarus-qt = throw "'lazarus-qt' has been renamed to/replaced by 'lazarus-qt5'"; # Converted to throw 2025-10-27
   leaf = throw "'leaf' has been removed as it is unmaintained. Consider using 'fastfetch' instead"; # Added 2026-04-24
