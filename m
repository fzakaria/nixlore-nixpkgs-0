From: "[Assassin]" <ShyAssassin@assassin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayvr: Fix pactl path
Date: Sun, 15 Nov 2026 14:59:02 +0000
Message-ID: <588624.patch.a689a2e66e82@nixpkgs.nixlore.dev>
In-Reply-To: <588624@nixpkgs.nixlore.dev>
References: <588624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588624/commits/a689a2e66e82ac13141b4af801ab2c28bd61b7bb
X-GitHub-Login: ShyAssassin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wayvr/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index 7c65df65d21e..de715c49c3c2 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -83,7 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env.SHADERC_LIB_DIR = "${lib.getLib shaderc}/lib";
 
   postPatch = ''
-    substituteAllInPlace dash-frontend/src/util/pactl_wrapper.rs \
+    substituteInPlace dash-frontend/src/util/pactl_wrapper.rs \
       --replace-fail '"pactl"' '"${lib.getExe' pulseaudio "pactl"}"'
 
     # steam_utils also calls xdg-open as well as steam. Those should probably be pulled from the environment
@@ -137,6 +137,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       Scrumplex
       ImSapphire
+      ShyAssassin
     ];
     platforms = lib.platforms.linux;
     broken = stdenv.hostPlatform.isAarch64 && withOpenVR;
