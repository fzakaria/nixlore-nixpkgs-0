From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mpvScripts.modernx: expose font directories
Date: Tue, 25 Aug 2026 20:34:01 +0000
Message-ID: <556524.patch.0d5dbe9551f1@nixpkgs.nixlore.dev>
In-Reply-To: <556524@nixpkgs.nixlore.dev>
References: <556524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556524/commits/0d5dbe9551f15e70561b85d92fc5002c1f2b882a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/modernx.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/modernx.nix b/pkgs/by-name/mp/mpv/scripts/modernx.nix
index 886ba96a437f..e229a952f497 100644
--- a/pkgs/by-name/mp/mpv/scripts/modernx.nix
+++ b/pkgs/by-name/mp/mpv/scripts/modernx.nix
@@ -3,7 +3,6 @@
   buildLua,
   fetchFromGitHub,
   installFonts,
-  makeFontsConf,
   nix-update-script,
 }:
 buildLua (finalAttrs: {
@@ -20,13 +19,7 @@ buildLua (finalAttrs: {
 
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
 
