From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badlion-client: drop
Date: Sun, 22 Nov 2026 19:41:13 +0000
Message-ID: <591822.patch.646e0931b412@nixpkgs.nixlore.dev>
In-Reply-To: <591822@nixpkgs.nixlore.dev>
References: <591822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591822/commits/646e0931b412f314e72817232016126974b8f766
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/badlion-client/package.nix | 43 ----------------------
 pkgs/top-level/aliases.nix                 |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/ba/badlion-client/package.nix

diff --git a/pkgs/by-name/ba/badlion-client/package.nix b/pkgs/by-name/ba/badlion-client/package.nix
deleted file mode 100644
index 1a7bd7cbd3cd..000000000000
--- a/pkgs/by-name/ba/badlion-client/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  fetchurl,
-  appimageTools,
-  makeWrapper,
-}:
-
-appimageTools.wrapAppImage rec {
-  pname = "badlion-client";
-  version = "4.5.4";
-
-  src = appimageTools.extract {
-    inherit pname version;
-    src = fetchurl {
-      name = "badlion-client-linux";
-      # https://www.badlion.net/download/client/latest/linux
-      url = "https://web.archive.org/web/20250416011033/https://client-updates.badlion.net/BadlionClient";
-      hash = "sha256-M2aG3vb1EBpvx8ODs67Ua1R7lBXSe2oIcSwFzSz91n4=";
-    };
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands = ''
-    install -Dm444 ${src}/BadlionClient.desktop $out/share/applications/BadlionClient.desktop
-    install -Dm444 ${src}/BadlionClient.png -t $out/share/icons
-    substituteInPlace $out/share/applications/BadlionClient.desktop \
-      --replace-fail "Exec=AppRun --no-sandbox %U" "Exec=badlion-client"
-    wrapProgram $out/bin/badlion-client \
-      --set APPIMAGE 1
-  '';
-
-  extraPkgs = pkgs: [ pkgs.libxshmfence ];
-
-  meta = {
-    description = "Most Complete All-In-One Mod Library for Minecraft with 100+ Mods, FPS Improvements, and more";
-    homepage = "https://client.badlion.net";
-    license = lib.licenses.unfree;
-    maintainers = [ ];
-    mainProgram = "badlion-client";
-    platforms = [ "x86_64-linux" ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 5880831c4756..55673f818863 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -401,6 +401,7 @@ mapAliases {
   ayu-theme-gtk = throw "'ayu-theme-gtk' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   b43FirmwareCutter = warnAlias "'b43FirmwareCutter' has been renamed to 'b43-fwcutter'" b43-fwcutter; # Added 2026-02-08
   backlight-auto = throw "'backlight-auto' has been removed as it relies on Zig 0.12 which has been dropped."; # Added 2025-08-22
+  badlion-client = throw "'badlion-client' has been discontinued; use 'lunar-client' instead."; # Added 2026-11-22
   badtouch = throw "'badtouch' has been renamed to/replaced by 'authoscope'"; # Converted to throw 2025-10-27
   balatro-mod-manager = throw "'balatro-mod-manager' has been removed as it was discontinued"; # Added 2026-11-02
   banana-vera = throw "'banana-vera' has been removed as it relies on python3.10"; # Added 2026-02-09
