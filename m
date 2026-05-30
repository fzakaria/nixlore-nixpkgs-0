From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] heptabase: remove
Date: Sat, 30 May 2026 22:37:30 +0000
Message-ID: <526153.patch.13e60f907019@nixpkgs.nixlore.dev>
In-Reply-To: <526153@nixpkgs.nixlore.dev>
References: <526153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526153/commits/13e60f90701969fa29dd56935574dee31a995544
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- package is broken
- the last time its maintainer @luftmensch-luftmensch has interacted with it was 2025-07-27 in #428642, since then the r-ryantm prs have been merged by random committers
- the newest bot updates #509953 have been open and unmerged for more than 6 weeks
- 2 weeks ago at https://github.com/NixOS/nixpkgs/pull/509953#issuecomment-4467067787, i asked the maintainer to maintain their package by merging the bot updates to fix breakage after old releases are deleted upstream, no reaction
- honestly who cares about this proprietary ai slop
---
 pkgs/by-name/he/heptabase/package.nix | 39 ---------------------------
 pkgs/top-level/aliases.nix            |  1 +
 2 files changed, 1 insertion(+), 39 deletions(-)
 delete mode 100644 pkgs/by-name/he/heptabase/package.nix

diff --git a/pkgs/by-name/he/heptabase/package.nix b/pkgs/by-name/he/heptabase/package.nix
deleted file mode 100644
index 62519c6e81ca..000000000000
--- a/pkgs/by-name/he/heptabase/package.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  appimageTools,
-  fetchurl,
-}:
-let
-  pname = "heptabase";
-  version = "1.87.2";
-  src = fetchurl {
-    url = "https://github.com/heptameta/project-meta/releases/download/v${version}/Heptabase-${version}.AppImage";
-    hash = "sha256-6O6ksa0mCUoAfXW8jzh1n7zAfLZTA45va9o6J2ghKgU=";
-  };
-
-  appimageContents = appimageTools.extractType2 { inherit pname version src; };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-
-  extraInstallCommands = ''
-    install -Dm444 ${appimageContents}/project-meta.desktop -T $out/share/applications/heptabase.desktop
-    install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/0x0/apps/project-meta.png $out/share/icons/hicolor/512x512/apps/${pname}.png
-
-    substituteInPlace $out/share/applications/heptabase.desktop \
-      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=heptabase %U' \
-      --replace-fail 'Icon=project-meta' 'Icon=${pname}'
-
-  '';
-
-  meta = {
-    changelog = "https://github.com/heptameta/project-meta/releases/tag/v${version}";
-    description = "Visual note-taking tool for learning complex topics";
-    homepage = "https://heptabase.com/";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
-    mainProgram = "heptabase";
-    platforms = [ "x86_64-linux" ];
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 6e724d605ade..a11d89971e3b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -948,6 +948,7 @@ mapAliases {
   haxe_4_1 = throw "'haxe_4_1' has been removed as it reached its end of life. Migrate to 'haxe_4_3'.";
   helix-gpt = throw "helix-gpt was deprecated in January 2026 and has been since removed"; # Added 2026-02-05
   HentaiAtHome = throw "'HentaiAtHome' has been renamed to/replaced by 'hentai-at-home'"; # Converted to throw 2025-10-27
+  heptabase = throw "'heptabase' bas been removed due to lack of maintenance."; # Added 2026-05-31
   hiawatha = throw "hiawatha has been removed, since it is no longer actively supported upstream, nor well maintained in nixpkgs"; # Added 2025-09-10
   hibernate = throw "hibernate has been removed due to lack of maintenance"; # Added 2025-09-10
   hiddify-app = throw "hiddify-app has been removed, since it is unmaintained"; # Added 2025-08-20
