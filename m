From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonixd: drop
Date: Fri, 30 Oct 2026 02:55:45 +0000
Message-ID: <580785.patch.8be79eee8b8a@nixpkgs.nixlore.dev>
In-Reply-To: <580785@nixpkgs.nixlore.dev>
References: <580785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580785/commits/8be79eee8b8a1053cd856d4fccae8620750a16bd
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonixd/package.nix | 34 ------------------------------
 pkgs/top-level/aliases.nix         |  1 +
 2 files changed, 1 insertion(+), 34 deletions(-)
 delete mode 100644 pkgs/by-name/so/sonixd/package.nix

diff --git a/pkgs/by-name/so/sonixd/package.nix b/pkgs/by-name/so/sonixd/package.nix
deleted file mode 100644
index fb8927682302..000000000000
--- a/pkgs/by-name/so/sonixd/package.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchurl,
-  appimageTools,
-}:
-
-let
-  pname = "sonixd";
-  version = "0.15.5";
-  src = fetchurl {
-    url = "https://github.com/jeffvli/sonixd/releases/download/v${version}/Sonixd-${version}-linux-x86_64.AppImage";
-    sha256 = "sha256-j8B+o/CJ5SsZPMNbugyP3T9Kb+xuxlVxH02loxlwwDg=";
-  };
-  appimageContents = appimageTools.extract { inherit pname version src; };
-in
-appimageTools.wrapType2 rec {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/${pname}.desktop -t $out/share/applications
-    substituteInPlace $out/share/applications/${pname}.desktop \
-      --replace 'Exec=AppRun --no-sandbox %U' 'Exec=${pname}'
-    cp -r ${appimageContents}/usr/share/icons $out/share
-  '';
-
-  meta = {
-    description = "Full-featured Subsonic/Jellyfin compatible desktop music player";
-    homepage = "https://github.com/jeffvli/sonixd";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ onny ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "sonixd";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 556338ec82dd..ff8fc02e58ba 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2494,6 +2494,7 @@ mapAliases {
   solarc-gtk-theme = throw "'solarc-gtk-theme' has been removed because it depended on 'gtk-engine-murrine', which was removed because it was unmaintained upstream and depended on GTK 2."; # Added 2026-07-22
   soldat-unstable = throw "'soldat-unstable' has been renamed to/replaced by 'opensoldat'"; # Converted to throw 2025-10-27
   somatic-sniper = throw "somatic-sniper has been removed as it was archived in 2020 and fails to build."; # Added 2025-10-14
+  sonixd = throw "'sonixd' has been removed as it is archived upstream and unmaintained. Consider using 'feishin', which is a rewrite by the original author."; # Added 2026-10-30
   sonusmix = throw "'sonusmix' has been removed due to lack of maintenance"; # Added 2025-08-27
   soulseekqt = throw "'soulseekqt' has been removed due to lack of maintenance in Nixpkgs in a long time. Consider using 'nicotine-plus' or 'slskd' instead."; # Added 2025-06-07
   soundfont-generaluser = warnAlias "'soundfont-generaluser' has been renamed to 'soundfont-generaluser-gs'" soundfont-generaluser-gs; # Added 2026-02-26
