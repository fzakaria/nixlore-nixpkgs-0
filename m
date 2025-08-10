From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] arc-browser: use `xmlstartlet` for `passthru.updateScript`
Date: Sun, 10 Aug 2025 11:52:25 +0000
Message-ID: <432504.patch.41300da938b6@nixpkgs.nixlore.dev>
In-Reply-To: <432504@nixpkgs.nixlore.dev>
References: <432504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432504/commits/41300da938b69800de50beb23593490d4eb7b8d7
X-GitHub-Login: Sean-on-Git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51d4adf6c8fe74e6b95083019187f7b644db9dc8)
---
 pkgs/by-name/ar/arc-browser/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ar/arc-browser/package.nix b/pkgs/by-name/ar/arc-browser/package.nix
index ebe4fc34719f..e365130286dd 100644
--- a/pkgs/by-name/ar/arc-browser/package.nix
+++ b/pkgs/by-name/ar/arc-browser/package.nix
@@ -6,6 +6,7 @@
   writeShellApplication,
   curl,
   common-updater-scripts,
+  xmlstarlet,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -37,14 +38,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runtimeInputs = [
       curl
       common-updater-scripts
+      xmlstarlet
     ];
     text = ''
-      redirect_url="$(curl -s -L -f "https://releases.arc.net/release/Arc-latest.dmg" -o /dev/null -w '%{url_effective}')"
-      # The url scheme is: https://releases.arc.net/release/Arc-1.23.4-56789.dmg
-      # We strip everything before 'Arc-' and after '.dmg'
-      version="''${redirect_url##*/Arc-}"
-      version="''${version%.dmg}"
-      update-source-version arc-browser "$version" --file=./pkgs/by-name/ar/arc-browser/package.nix
+      latest_version_string="$(curl -s "https://releases.arc.net/updates.xml" | xmlstarlet sel -N sparkle="http://www.andymatuschak.org/xml-namespaces/sparkle" -t -v "//item[1]/sparkle:shortVersionString" -n)"
+      version_part="''${latest_version_string%% (*}"
+      build_part="''${latest_version_string##*\(}"
+      build_part="''${build_part%\)*}"
+      version="''${version_part}-''${build_part}"
+
+      update-source-version arc-browser "$version"
     '';
   });
 
