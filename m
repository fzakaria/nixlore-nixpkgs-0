From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] barrage: disable sdltest on darwin, unbreak
Date: Sun, 01 Nov 2026 21:41:25 +0000
Message-ID: <581955.patch.b68b2802af38@nixpkgs.nixlore.dev>
In-Reply-To: <581955@nixpkgs.nixlore.dev>
References: <581955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581955/commits/b68b2802af38cb3a2718f39ce040127ecf1e207d
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/barrage/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/barrage/package.nix b/pkgs/by-name/ba/barrage/package.nix
index 584699787285..4b76b6dbbc09 100644
--- a/pkgs/by-name/ba/barrage/package.nix
+++ b/pkgs/by-name/ba/barrage/package.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "void refresh_screen()" "void refresh_screen(SDL_Surface *screen)"
   '';
 
+  configureFlags = lib.optionals stdenv.hostPlatform.isDarwin [ "--disable-sdltest" ];
+
   buildInputs = [
     SDL
     SDL_mixer
@@ -34,6 +36,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "barrage";
     maintainers = [ ];
     inherit (SDL.meta) platforms;
-    broken = stdenv.hostPlatform.isDarwin;
   };
 })
