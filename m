From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/42] barrage: disable sdltest on darwin, unbreak
Date: Sat, 31 Oct 2026 23:28:50 +0000
Message-ID: <581583.patch.17094774c74f@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583/commits/17094774c74fe5e5a272ff9561563a14aaaf257f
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
