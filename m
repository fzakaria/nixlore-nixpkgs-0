From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mpvScripts.uosc: expose font directories
Date: Tue, 25 Aug 2026 20:34:04 +0000
Message-ID: <556524.patch.82fa6ab29ce0@nixpkgs.nixlore.dev>
In-Reply-To: <556524@nixpkgs.nixlore.dev>
References: <556524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556524/commits/82fa6ab29ce08d6fafa2f6640a21eb8b999284db
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/uosc.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/uosc.nix b/pkgs/by-name/mp/mpv/scripts/uosc.nix
index 9da59e8a5109..20a83301b801 100644
--- a/pkgs/by-name/mp/mpv/scripts/uosc.nix
+++ b/pkgs/by-name/mp/mpv/scripts/uosc.nix
@@ -2,7 +2,6 @@
   lib,
   fetchFromGitHub,
   gitUpdater,
-  makeFontsConf,
   buildLua,
   buildGoModule,
   installFonts,
@@ -30,13 +29,8 @@ buildLua (finalAttrs: {
   };
 
   # the script uses custom "texture" fonts as the background for ui elements.
-  # In order for mpv to find them, we need to adjust the fontconfig search path.
+  passthru.fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
   passthru.extraWrapperArgs = [
-    "--set"
-    "FONTCONFIG_FILE"
-    (toString (makeFontsConf {
-      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
-    }))
     "--set"
     "MPV_UOSC_ZIGGY"
     (lib.getExe' finalAttrs.tools "ziggy")
