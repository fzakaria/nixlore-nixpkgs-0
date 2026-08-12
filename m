From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mricron: drop
Date: Wed, 12 Aug 2026 02:28:50 +0000
Message-ID: <551720.patch.962461d7f24c@nixpkgs.nixlore.dev>
In-Reply-To: <551720@nixpkgs.nixlore.dev>
References: <551720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551720/commits/962461d7f24cb9b3575ef41853f7bdc78f36b9a7
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appears unmaintained and still depends on gtk2. Upstream recommends
folks use mricroGL anyways, which isn't packaged in nixpkgs but if
demand is there, should be packaged instead of this.
---
 pkgs/by-name/mr/mricron/package.nix | 89 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 89 deletions(-)
 delete mode 100644 pkgs/by-name/mr/mricron/package.nix

diff --git a/pkgs/by-name/mr/mricron/package.nix b/pkgs/by-name/mr/mricron/package.nix
deleted file mode 100644
index 81c2c1a0a160..000000000000
--- a/pkgs/by-name/mr/mricron/package.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  atk,
-  autoPatchelfHook,
-  cairo,
-  copyDesktopItems,
-  freetype,
-  fontconfig,
-  lib,
-  stdenv,
-  fetchurl,
-  gtk2,
-  glib,
-  gdk-pixbuf,
-  makeWrapper,
-  makeDesktopItem,
-  pango,
-  unzip,
-  libx11,
-  zlib,
-}:
-stdenv.mkDerivation (finalAttrs: {
-
-  pname = "mricron";
-  version = "1.0.20190902";
-  src = fetchurl {
-    url = "https://github.com/neurolabusc/MRIcron/releases/download/v${finalAttrs.version}/MRIcron_linux.zip";
-    hash = "sha256-C155u9dvYEyWRfTv3KNQFI6aMWIAjgvdSIqMuYVIOQA=";
-  };
-
-  nativeBuildInputs = [
-    autoPatchelfHook
-    copyDesktopItems
-    makeWrapper
-    unzip
-  ];
-
-  buildInputs = [
-    atk
-    cairo
-    freetype
-    fontconfig
-    gtk2
-    glib
-    gdk-pixbuf
-    pango
-    libx11
-    zlib
-  ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    mkdir -p $out/share/icons/hicolor/256x256/apps
-
-    install -Dm777 ./MRIcron $out/bin/mricron
-    install -Dm444 -t $out/share/icons/hicolor/scalable/apps/ ./Resources/mricron.svg
-  '';
-
-  desktopItems = [
-    (makeDesktopItem {
-      type = "Application";
-      name = "mricron";
-      desktopName = "MRIcron";
-      comment = "Application to display NIfTI medical imaging data";
-      exec = "mricron %U";
-      icon = "mricron";
-      categories = [
-        "Graphics"
-        "MedicalSoftware"
-        "Science"
-      ];
-      terminal = false;
-      keywords = [
-        "medical"
-        "imaging"
-        "nifti"
-      ];
-    })
-  ];
-
-  meta = {
-    description = "Application to display NIfTI medical imaging data";
-    homepage = "https://people.cas.sc.edu/rorden/mricron/index.HTML";
-    license = lib.licenses.bsd1;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ adriangl ];
-    mainProgram = "mricron";
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 24690e20f4af..fb41c2082b26 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1671,6 +1671,7 @@ mapAliases {
   mpdWithFeatures = warnAlias "mpdWithFeatures has been replaced by mpd.override" mpd.override; # Added 2025-08-08
   mpris-discord-rpc = throw "'mpris-discord-rpc' has been renamed to 'music-discord-rpc'."; # Added 2025-09-14
   mpw = throw "'mpw' has been removed, as upstream development has moved to Spectre, which is packaged as 'spectre-cli'"; # Added 2025-10-26
+  mricron = throw "'mricron' has been removed, as it depended on the deprecated GTK2 engine."; # Added 2026-08-11
   mrpeach = throw "'mrpeach' has been removed as it is unmaintained"; # Added 2025-10-06
   mrxvt = throw "'mrxvt' has been removed due to lack of maintenance upstream"; # Added 2025-09-25
   msalsdk-dbusclient = throw "'msalsdk-dbusclient' has been removed, as it is no longer needed by 'intune-portal'"; # Added 2026-02-11
