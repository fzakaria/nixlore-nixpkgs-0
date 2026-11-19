From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sopwith: 2.8.0 -> 2.9.0
Date: Thu, 19 Nov 2026 09:25:05 +0000
Message-ID: <590299.patch.2f032243b9f4@nixpkgs.nixlore.dev>
In-Reply-To: <590299@nixpkgs.nixlore.dev>
References: <590299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590299/commits/2f032243b9f4307f46e270d49bf9528375f5f683
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/so/sopwith/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sopwith/package.nix b/pkgs/by-name/so/sopwith/package.nix
index 5a9247e6e33d..11d836466c51 100644
--- a/pkgs/by-name/so/sopwith/package.nix
+++ b/pkgs/by-name/so/sopwith/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sopwith";
-  version = "2.8.0";
+  version = "2.9.0";
 
   src = fetchFromGitHub {
     owner = "fragglet";
     repo = "sdl-sopwith";
     tag = "sdl-sopwith-${finalAttrs.version}";
-    hash = "sha256-s7npLid3GYZArQmctSwOu8zeC+mSfTiiiOaOEa9dcrg=";
+    hash = "sha256-pSxNW1WVe3Zq8m+cRJr1zeDx+8SUuav+lvM4PTYpRxo=";
   };
 
   nativeBuildInputs = [
@@ -31,6 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
   ];
 
+  # Keep high scores per-user instead of installing a system-wide file into /var/games
+  configureFlags = [ "--with-hiscores-path=" ];
+
   meta = {
     homepage = "https://github.com/fragglet/sdl-sopwith";
     description = "Classic biplane shoot ‘em-up game";
