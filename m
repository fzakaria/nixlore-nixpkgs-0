From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] sddm-astronaut: refactor
Date: Fri, 20 Feb 2026 01:33:24 +0000
Message-ID: <492325.patch.d09dda8038d7@nixpkgs.nixlore.dev>
In-Reply-To: <492325@nixpkgs.nixlore.dev>
References: <492325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492325/commits/d09dda8038d75eeb2bb3b24b700c1be5758f86c4
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Drop rec
- Move local let variables to global let
- Inline homepage URL
---
 pkgs/by-name/sd/sddm-astronaut/package.nix | 46 ++++++++++------------
 1 file changed, 21 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/sd/sddm-astronaut/package.nix b/pkgs/by-name/sd/sddm-astronaut/package.nix
index 330c0ca4f122..45c69844946b 100644
--- a/pkgs/by-name/sd/sddm-astronaut/package.nix
+++ b/pkgs/by-name/sd/sddm-astronaut/package.nix
@@ -7,7 +7,12 @@
   themeConfig ? null,
   embeddedTheme ? "astronaut",
 }:
-stdenvNoCC.mkDerivation rec {
+let
+  configFile = (formats.ini { }).generate "" { General = themeConfig; };
+  basePath = "$out/share/sddm/themes/sddm-astronaut-theme";
+  sedString = "ConfigFile=Themes/";
+in
+stdenvNoCC.mkDerivation {
   pname = "sddm-astronaut";
   version = "1.0-unstable-2025-01-05";
 
@@ -26,34 +31,25 @@ stdenvNoCC.mkDerivation rec {
     qtvirtualkeyboard
   ];
 
-  installPhase =
-    let
-      iniFormat = formats.ini { };
-      configFile = iniFormat.generate "" { General = themeConfig; };
-
-      basePath = "$out/share/sddm/themes/sddm-astronaut-theme";
-      sedString = "ConfigFile=Themes/";
-    in
-    ''
-      mkdir -p ${basePath}
-      cp -r $src/* ${basePath}
-    ''
-    + lib.optionalString (embeddedTheme != "astronaut") ''
-
-      # Replaces astronaut.conf with embedded theme in metadata.desktop on line 9.
-      # ConfigFile=Themes/astronaut.conf.
-      sed -i "s|^${sedString}.*\\.conf$|${sedString}${embeddedTheme}.conf|" ${basePath}/metadata.desktop
-    ''
-    + lib.optionalString (themeConfig != null) ''
-      chmod u+w ${basePath}/Themes/
-      ln -sf ${configFile} ${basePath}/Themes/${embeddedTheme}.conf.user
-    '';
+  installPhase = ''
+    mkdir -p ${basePath}
+    cp -r $src/* ${basePath}
+  ''
+  + lib.optionalString (embeddedTheme != "astronaut") ''
+
+    # Replaces astronaut.conf with embedded theme in metadata.desktop on line 9.
+    # ConfigFile=Themes/astronaut.conf.
+    sed -i "s|^${sedString}.*\\.conf$|${sedString}${embeddedTheme}.conf|" ${basePath}/metadata.desktop
+  ''
+  + lib.optionalString (themeConfig != null) ''
+    chmod u+w ${basePath}/Themes/
+    ln -sf ${configFile} ${basePath}/Themes/${embeddedTheme}.conf.user
+  '';
 
   meta = {
     description = "Modern looking qt6 sddm theme";
-    homepage = "https://github.com/${src.owner}/${src.repo}";
+    homepage = "https://github.com/Keyitdev/sddm-astronaut-theme";
     license = lib.licenses.gpl3;
-
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       danid3v
