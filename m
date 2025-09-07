From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] xemu: enable __structuredArgs
Date: Sun, 07 Sep 2025 10:58:44 +0000
Message-ID: <440881.patch.2b052a06865a@nixpkgs.nixlore.dev>
In-Reply-To: <440881@nixpkgs.nixlore.dev>
References: <440881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440881/commits/2b052a06865a973b12231740708d7278c133a66f
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/xe/xemu/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index 9769f40f82b4..211d180fa121 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
       find subprojects -type d -name .git -prune -execdir rm -r {} +
     '';
   };
-
+  __structuredAttrs = true;
   nativeBuildInputs = [
     SDL2
     meson
@@ -158,4 +158,3 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
   };
 })
-# TODO: investigate failure when using __structuredAttrs
