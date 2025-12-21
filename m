From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shades-of-gray-theme: drop
Date: Sun, 21 Dec 2025 00:37:02 +0000
Message-ID: <472842.patch.5e7cd9e4b8c0@nixpkgs.nixlore.dev>
In-Reply-To: <472842@nixpkgs.nixlore.dev>
References: <472842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472842/commits/5e7cd9e4b8c0d5bd3d747b6067d7234f56a2bdbc
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sh/shades-of-gray-theme/package.nix       | 36 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 2 files changed, 1 insertion(+), 36 deletions(-)
 delete mode 100644 pkgs/by-name/sh/shades-of-gray-theme/package.nix

diff --git a/pkgs/by-name/sh/shades-of-gray-theme/package.nix b/pkgs/by-name/sh/shades-of-gray-theme/package.nix
deleted file mode 100644
index 58bad3698352..000000000000
--- a/pkgs/by-name/sh/shades-of-gray-theme/package.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gtk_engines,
-  gtk-engine-murrine,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "shades-of-gray-theme";
-  version = "1.3.0";
-
-  src = fetchFromGitHub {
-    owner = "WernerFP";
-    repo = "shades-of-gray-theme";
-    rev = version;
-    sha256 = "13ydym0i3032g5dyrnl5wxpvxv57b43q7iaq5achpmaixgn58gs8";
-  };
-
-  buildInputs = [ gtk_engines ];
-
-  propagatedUserEnvPkgs = [ gtk-engine-murrine ];
-
-  installPhase = ''
-    mkdir -p $out/share/themes
-    cp -a Shades-of-gray* $out/share/themes/
-  '';
-
-  meta = {
-    description = "Flat dark GTK theme with ergonomic contrasts";
-    homepage = "https://github.com/WernerFP/Shades-of-gray-theme";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.romildo ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6a29a1e02b88..78cd4ca6914e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1452,6 +1452,7 @@ mapAliases {
   session-desktop-appimage = throw "'session-desktop-appimage' has been renamed to/replaced by 'session-desktop'"; # Converted to throw 2025-10-27
   sexp = throw "'sexp' has been renamed to/replaced by 'sexpp'"; # Converted to throw 2025-10-27
   shadered = throw "shadered has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-01
+  shades-of-gray-theme = throw "'shades-of-gray-theme' has been removed because upstream is a 404"; # Added 2025-12-20
   shared_desktop_ontologies = throw "'shared_desktop_ontologies' has been removed as it had been abandoned upstream"; # Added 2025-11-09
   shipyard = throw "'shipyard' has been renamed to/replaced by 'jumppad'"; # Converted to throw 2025-10-27
   siduck76-st = throw "'siduck76-st' has been renamed to/replaced by 'st-snazzy'"; # Converted to throw 2025-10-27
