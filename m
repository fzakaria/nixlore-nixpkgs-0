From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arc-browser: drop
Date: Wed, 03 Sep 2025 07:38:46 +0000
Message-ID: <439774.patch.9b485a00bce1@nixpkgs.nixlore.dev>
In-Reply-To: <439774@nixpkgs.nixlore.dev>
References: <439774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439774/commits/9b485a00bce1ed3db168ea89e1ff6548d44f6396
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arc-browser/package.nix | 66 -------------------------
 pkgs/top-level/aliases.nix              |  1 +
 2 files changed, 1 insertion(+), 66 deletions(-)
 delete mode 100644 pkgs/by-name/ar/arc-browser/package.nix

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
deleted file mode 100644
index 8dcedf453eb2..000000000000
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  undmg,
-  writeShellApplication,
-  curl,
-  common-updater-scripts,
-  xmlstarlet,
-}:
-
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "arc-browser";
-  version = "1.109.0-67185";
-
-  src = fetchurl {
-    url = "https://releases.arc.net/release/Arc-${finalAttrs.version}.dmg";
-    hash = "sha256-zVErRSKMd5xhIB5fyawBNEatenHnm+q7VLAE78PLkmY=";
-  };
-
-  nativeBuildInputs = [ undmg ];
-
-  sourceRoot = "Arc.app";
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p "$out/Applications/Arc.app"
-    cp -R . "$out/Applications/Arc.app"
-
-    runHook postInstall
-  '';
-
-  dontFixup = true;
-
-  passthru.updateScript = lib.getExe (writeShellApplication {
-    name = "arc-browser-update-script";
-    runtimeInputs = [
-      curl
-      common-updater-scripts
-      xmlstarlet
-    ];
-    text = ''
-      latest_version_string="$(curl -s "https://releases.arc.net/updates.xml" | xmlstarlet sel -N sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle" -t -v "//item[1]/sparkle:shortVersionString" -n)"
-      version_part="''${latest_version_string%% (*}"
-      build_part="''${latest_version_string##*\(}"
-      build_part="''${build_part%\)*}"
-      version="''${version_part}-''${build_part}"
-
-      update-source-version arc-browser "$version"
-    '';
-  });
-
-  meta = {
-    description = "Arc from The Browser Company";
-    homepage = "https://arc.net/";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ ];
-    knownVulnerabilities = [ "unmaintained" ];
-    platforms = [
-      "aarch64-darwin"
-      "x86_64-darwin"
-    ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 159f12b66d78..01cddaa10118 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -461,6 +461,7 @@ mapAliases {
   appthreat-depscan = dep-scan; # Added 2024-04-10
   arangodb = throw "arangodb has been removed, as it was unmaintained and the packaged version does not build with supported GCC versions"; # Added 2025-08-12
   arb = throw "'arb' has been removed as it has been merged into 'flint3'"; # Added 2025-03-28
+  arc-browser = throw "arc-browser was removed due to being unmaintained"; # Added 2025-09-03
   arcanist = throw "arcanist was removed as phabricator is not supported and does not accept fixes"; # Added 2024-06-07
   archipelago-minecraft = throw "archipelago-minecraft has been removed, as upstream no longer ships minecraft as a default APWorld."; # Added 2025-07-15
   archivebox = throw "archivebox has been removed, since the packaged version was stuck on django 3."; # Added 2025-08-01
