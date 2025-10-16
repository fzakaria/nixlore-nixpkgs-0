From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] sdl3: assert ibusSupport -> dbusSupport
Date: Thu, 16 Oct 2025 02:23:24 +0000
Message-ID: <452455.patch.6afc6e29fbce@nixpkgs.nixlore.dev>
In-Reply-To: <452455@nixpkgs.nixlore.dev>
References: <452455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452455/commits/6afc6e29fbce08f8c8b5d8f4aaaf85a6831736cc
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9539fbd235440b724db22776ad1449fdd7e4ecf9)
---
 pkgs/by-name/sd/sdl3/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index 7c09ad0c52a4..e1143c5fbc54 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -54,6 +54,7 @@
 assert lib.assertMsg (
   waylandSupport -> openglSupport
 ) "SDL3 requires OpenGL support to enable Wayland";
+assert lib.assertMsg (ibusSupport -> dbusSupport) "SDL3 requires dbus support to enable ibus";
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3";
