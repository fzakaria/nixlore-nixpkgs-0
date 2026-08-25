From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mpvScripts.uosc: use installFonts hook
Date: Tue, 25 Aug 2026 20:33:58 +0000
Message-ID: <556524.patch.65602febb954@nixpkgs.nixlore.dev>
In-Reply-To: <556524@nixpkgs.nixlore.dev>
References: <556524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556524/commits/65602febb954150a4af02a531ab04a517f60092a
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/uosc.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/uosc.nix b/pkgs/by-name/mp/mpv/scripts/uosc.nix
index 36cfa3de6769..9da59e8a5109 100644
--- a/pkgs/by-name/mp/mpv/scripts/uosc.nix
+++ b/pkgs/by-name/mp/mpv/scripts/uosc.nix
@@ -5,6 +5,7 @@
   makeFontsConf,
   buildLua,
   buildGoModule,
+  installFonts,
 }:
 
 buildLua (finalAttrs: {
@@ -20,6 +21,8 @@ buildLua (finalAttrs: {
   };
   passthru.updateScript = gitUpdater { };
 
+  nativeBuildInputs = [ installFonts ];
+
   tools = buildGoModule {
     pname = "uosc-bin";
     inherit (finalAttrs) version src;
@@ -28,7 +31,6 @@ buildLua (finalAttrs: {
 
   # the script uses custom "texture" fonts as the background for ui elements.
   # In order for mpv to find them, we need to adjust the fontconfig search path.
-  postInstall = "cp -r src/fonts $out/share";
   passthru.extraWrapperArgs = [
     "--set"
     "FONTCONFIG_FILE"
