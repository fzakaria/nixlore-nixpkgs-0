From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] mpvScripts.modernx-zydezu: expose font directories
Date: Tue, 25 Aug 2026 20:34:00 +0000
Message-ID: <556524.patch.a8ca310fe2ab@nixpkgs.nixlore.dev>
In-Reply-To: <556524@nixpkgs.nixlore.dev>
References: <556524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556524/commits/a8ca310fe2ab3514670aecc65bd59326cb3d9ad4
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix b/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix
index 64f7951287a8..ddbedabd96b4 100644
--- a/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix
+++ b/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix
@@ -3,7 +3,6 @@
   buildLua,
   fetchFromGitHub,
   installFonts,
-  makeFontsConf,
   mpvScripts,
   nix-update-script,
 }:
@@ -21,13 +20,7 @@ buildLua (finalAttrs: {
 
   nativeBuildInputs = [ installFonts ];
 
-  passthru.extraWrapperArgs = [
-    "--set"
-    "FONTCONFIG_FILE"
-    (toString (makeFontsConf {
-      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
-    }))
-  ];
+  passthru.fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
 
   passthru.updateScript = nix-update-script { };
 
