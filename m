From: "yuannan" <brandon@emergence.ltd>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl-jstest: 0.2.2-unstable-2025-03-27 -> 0.2.2-unstable-2025-12-05
Date: Fri, 05 Dec 2025 22:43:53 +0000
Message-ID: <468247.patch.031ab8b21161@nixpkgs.nixlore.dev>
In-Reply-To: <468247@nixpkgs.nixlore.dev>
References: <468247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468247/commits/031ab8b2116160c8465d6665bdfa787a2864f538
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl-jstest/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sd/sdl-jstest/package.nix b/pkgs/by-name/sd/sdl-jstest/package.nix
index cd9afdb4cdb1..7eb0e8a218eb 100644
--- a/pkgs/by-name/sd/sdl-jstest/package.nix
+++ b/pkgs/by-name/sd/sdl-jstest/package.nix
@@ -8,17 +8,18 @@
   ncurses,
   docbook_xsl,
   git,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
   pname = "sdl-jstest";
-  version = "0.2.2-unstable-2025-03-27";
+  version = "0.2.2-unstable-2025-12-05";
 
   src = fetchFromGitHub {
     owner = "Grumbel";
     repo = "sdl-jstest";
-    rev = "917d27b3b45a335137bd2c8597f8bcf2bac8a569";
-    hash = "sha256-lUHI72fcIEllbcieUrp9A/iKSjUHqmKOUXbzdXCV5jE=";
+    rev = "c3bb98945be0c6cb4ef54e9bbc1647a2b1bb4a6c";
+    hash = "sha256-1+8KkQj8mHkPP2lsMR3vl38FuphRTseL356/KBsFzfw=";
     fetchSubmodules = true;
   };
 
@@ -36,12 +37,18 @@ stdenv.mkDerivation {
 
   cmakeFlags = [ (lib.cmakeBool "BUILD_SDL_JSTEST" false) ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
   meta = {
     homepage = "https://github.com/Grumbel/sdl-jstest";
     description = "Simple SDL joystick test application for the console";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      yuannan
+    ];
     mainProgram = "sdl2-jstest";
   };
 }
