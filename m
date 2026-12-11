From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] powermanga: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:11:37 +0000
Message-ID: <600691.patch.52775c6c9b05@nixpkgs.nixlore.dev>
In-Reply-To: <600691@nixpkgs.nixlore.dev>
References: <600691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600691/commits/52775c6c9b05e805897e1c8b450296ec961c976b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powermanga/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/po/powermanga/package.nix b/pkgs/by-name/po/powermanga/package.nix
index 50f51acc53e7..30b467745eee 100644
--- a/pkgs/by-name/po/powermanga/package.nix
+++ b/pkgs/by-name/po/powermanga/package.nix
@@ -18,9 +18,13 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-2nU/zoOQWm2z/Y6mXHDFfWYjYshsQp1saVRBcUT5Q+g=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     autoconf
     automake
+    SDL # sdl.m4
   ];
 
   buildInputs = [
@@ -33,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./bootstrap
   '';
 
+  configureFlags = [ "SDL_CONFIG=${lib.getExe' (lib.getDev SDL) "sdl-config"}" ];
+
   installFlags = [
     # Default is $(out)/games
     "gamesdir=$(out)/bin"
