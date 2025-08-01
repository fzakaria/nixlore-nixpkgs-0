From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] arc-browser: use `xmlstartlet` for `passthru.updateScript`
Date: Fri, 01 Aug 2025 20:22:28 +0000
Message-ID: <430209.patch.7f554347eb5a@nixpkgs.nixlore.dev>
In-Reply-To: <430209@nixpkgs.nixlore.dev>
References: <430209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430209/commits/7f554347eb5a6d0a7aa3924bd9c82189b6a1c3ae
X-GitHub-Login: fm7-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
 
