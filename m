From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] mpvScripts.modernz: expose font directories
Date: Tue, 25 Aug 2026 20:34:02 +0000
Message-ID: <556524.patch.deed0f9858fc@nixpkgs.nixlore.dev>
In-Reply-To: <556524@nixpkgs.nixlore.dev>
References: <556524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556524/commits/deed0f9858fc06e5194f30ac7af6cab4bdd89f0f
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/modernz.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/modernz.nix b/pkgs/by-name/mp/mpv/scripts/modernz.nix
index b1e96ef65519..4d46f3693426 100644
--- a/pkgs/by-name/mp/mpv/scripts/modernz.nix
+++ b/pkgs/by-name/mp/mpv/scripts/modernz.nix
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
 
