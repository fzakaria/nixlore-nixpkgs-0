From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hamsket: drop
Date: Mon, 26 Oct 2026 03:42:35 +0000
Message-ID: <579072.patch.1008b140186c@nixpkgs.nixlore.dev>
In-Reply-To: <579072@nixpkgs.nixlore.dev>
References: <579072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579072/commits/1008b140186c1801ebfbfa44f7b96ca811db4bd7
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hamsket/package.nix | 49 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/by-name/ha/hamsket/package.nix

diff --git a/pkgs/by-name/ha/hamsket/package.nix b/pkgs/by-name/ha/hamsket/package.nix
deleted file mode 100644
index 94320d1c30d1..000000000000
--- a/pkgs/by-name/ha/hamsket/package.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-  makeDesktopItem,
-}:
-
-let
-  pname = "hamsket";
-  version = "0.6.5";
-
-  src = fetchurl {
-    url = "https://github.com/TheGoddessInari/hamsket/releases/download/nightly/Hamsket-${version}.AppImage";
-    sha256 = "sha256-r85ZwcalBd/nCIBxOaQk7XClxj7VZtxwky4eWWm2tZ8=";
-  };
-
-  desktopItem = (
-    makeDesktopItem {
-      desktopName = "Hamsket";
-      name = pname;
-      exec = pname;
-      icon = pname;
-      categories = [ "Network" ];
-    }
-  );
-
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    mkdir -p $out/share/applications $out/share/icons/hicolor/256x256/apps
-    install -Dm644 ${appimageContents}/usr/share/icons/hicolor/256x256/apps/hamsket*.png $out/share/icons/hicolor/256x256/apps/${pname}.png
-    install -Dm644 ${desktopItem}/share/applications/* $out/share/applications
-  '';
-
-  meta = {
-    description = "Free and open source messaging and emailing app that combines common web applications into one";
-    homepage = "https://github.com/TheGoddessInari/hamsket";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ nova-madeline ];
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 2bc17c406b44..36685b413123 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1207,6 +1207,7 @@ mapAliases {
   gxneur = throw "'gxneur' has been removed due to lack of maintenance and reliance on gnome2 and 2to3."; # Added 2025-08-17
   gyroflow-bin = warnAlias "'gyroflow-bin' has been replaced by 'gyroflow'" gyroflow; # Added 2026-08-02
   hacpack = throw "hacpack has been removed from nixpkgs, as it has been taken down upstream"; # Added 2025-09-26
+  hamsket = throw "hamsket is no longer actively maintained by upstream"; # Added 2026-10-26
   harmony-music = throw "harmony-music is unmaintained and has been removed"; # Added 2025-08-26
   hasmail = throw "'hasmail' has been removed, as the GTK 2 project is no longer maintained upstream."; # Added 2026-05-22
   haxe_4_0 = throw "'haxe_4_0' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
