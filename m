From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rott{,-shareware}: drop
Date: Sun, 25 Jan 2026 11:42:18 +0000
Message-ID: <483616.patch.e854fff06964@nixpkgs.nixlore.dev>
In-Reply-To: <483616@nixpkgs.nixlore.dev>
References: <483616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483616/commits/e854fff069646957bb5dd8483407407d633716ab
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It fails to build with C23 because `true` and `false` are now keywords.
It's easy to fix but there is little reason to prefer this version over
the maintained fork 'taradino' which is already packaged.

Related to: https://github.com/NixOS/nixpkgs/issues/475479

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/ro/rott/package.nix | 80 --------------------------------
 pkgs/top-level/aliases.nix       |  2 +
 pkgs/top-level/all-packages.nix  |  4 --
 3 files changed, 2 insertions(+), 84 deletions(-)
 delete mode 100644 pkgs/by-name/ro/rott/package.nix

diff --git a/pkgs/by-name/ro/rott/package.nix b/pkgs/by-name/ro/rott/package.nix
deleted file mode 100644
index 7eeef91b2f76..000000000000
--- a/pkgs/by-name/ro/rott/package.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchzip,
-  SDL_compat,
-  SDL_mixer,
-  makeDesktopItem,
-  copyDesktopItems,
-  unzip,
-  buildShareware ? false,
-  withSharewareData ? buildShareware,
-}:
-assert withSharewareData -> buildShareware;
-
-let
-  datadir = "share/data/rott-shareware/";
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rott";
-  version = "1.1.2";
-
-  __structuredAttrs = true;
-  srcs = [
-    (fetchurl {
-      url = "https://icculus.org/rott/releases/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
-      hash = "sha256-ECUW6MMS9rC79sYj4fAcv7vDFKzorf4fIB1HsVvZJ/8=";
-    })
-  ]
-  ++ lib.optional withSharewareData (fetchzip {
-    url = "http://icculus.org/rott/share/1rott13.zip";
-    hash = "sha256-l0pP+mNPAabGh7LZrwcB6KOhPRSycrZpAlPVTyDXc6Y=";
-    stripRoot = false;
-  });
-
-  sourceRoot = "rott-${finalAttrs.version}/rott";
-
-  nativeBuildInputs = [ copyDesktopItems ] ++ lib.optional withSharewareData unzip;
-
-  buildInputs = [
-    SDL_compat
-    SDL_mixer
-  ];
-
-  enableParallelBuilding = true;
-
-  makeFlags = [
-    "SHAREWARE=${if buildShareware then "1" else "0"}"
-    ''EXTRACFLAGS=-DDATADIR=\"${if withSharewareData then "${placeholder "out"}/${datadir}" else ""}\"''
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    ${lib.optionalString withSharewareData ''
-      mkdir -p "$out/${datadir}"
-      unzip -d "$out/${datadir}" ../../source/ROTTSW13.SHR
-    ''}
-    install -Dm755 -t $out/bin rott
-
-    runHook postInstall
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      name = "rott";
-      exec = "rott";
-      desktopName = "Rise of the Triad: ${if buildShareware then "The HUNT Begins" else "Dark War"}";
-      categories = [ "Game" ];
-    })
-  ];
-
-  meta = {
-    description = "SDL port of Rise of the Triad";
-    mainProgram = "rott";
-    homepage = "https://icculus.org/rott/";
-    license = with lib.licenses; [ gpl2Plus ] ++ lib.optional withSharewareData unfreeRedistributable;
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index eb2f7f1580fa..22c6b50836f2 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1718,6 +1718,8 @@ mapAliases {
   rofi-wayland-unwrapped = throw "'rofi-wayland-unwrapped' has been merged into 'rofi-unwrapped'"; # Added 2025-09-06
   root5 = throw "root5 has been removed from nixpkgs because it's a legacy version"; # Added 2025-07-17
   rote = throw "rote has been removed due to lack of upstream maintenance"; # Added 2025-09-10
+  rott = throw "'rott' has been dropped in favor of its maintained fork 'taradino'"; # Added 2026-01-25
+  rott-shareware = throw "'rott-shareware' has been dropped in favor of its maintained fork 'taradino-shareware'"; # Added 2026-01-25
   rpPPPoE = warnAlias "'rpPPPoE' has been renamed to 'rp-pppoe'" rp-pppoe; # Added 2026-02-12
   rquickshare-legacy = throw "The legacy version depends on insecure package libsoup2, please use the main version"; # Added 2025-10-09
   rr-unstable = throw "'rr-unstable' has been renamed to/replaced by 'rr'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a74ca9d7fd5c..e5a7b751f66e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11377,10 +11377,6 @@ with pkgs;
     quake3hires
     ;
 
-  rott-shareware = callPackage ../by-name/ro/rott/package.nix {
-    buildShareware = true;
-  };
-
   inherit (callPackage ../by-name/sc/scummvm/games.nix { })
     beneath-a-steel-sky
     broken-sword-25
