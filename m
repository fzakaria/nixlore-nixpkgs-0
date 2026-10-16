From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] raylib-games: 2026-05-07 -> 0-unstable-2026-08-13
Date: Fri, 16 Oct 2026 15:50:37 +0000
Message-ID: <574886.patch.bf5d2b4e21b6@nixpkgs.nixlore.dev>
In-Reply-To: <574886@nixpkgs.nixlore.dev>
References: <574886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574886/commits/bf5d2b4e21b6350aff3ee70129fac1606ffccd33
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raylib-games/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/raylib-games/package.nix b/pkgs/by-name/ra/raylib-games/package.nix
index ae24ae776976..28d63c9a986a 100644
--- a/pkgs/by-name/ra/raylib-games/package.nix
+++ b/pkgs/by-name/ra/raylib-games/package.nix
@@ -3,17 +3,18 @@
   stdenv,
   fetchFromGitHub,
   raylib,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation {
   pname = "raylib-games";
-  version = "2026-05-07";
+  version = "0-unstable-2026-08-13";
 
   src = fetchFromGitHub {
     owner = "raysan5";
     repo = "raylib-games";
-    rev = "2175f1fe857aa91a749b66482359545f28cc596f";
-    hash = "sha256-gmCbBcS5tlq6jySvDPUqZz4ONyDkSeUdgAd20c5sUls=";
+    rev = "318688c759eaf391b36b9f893355c038fcf56419";
+    hash = "sha256-KVxpYNdFMOxzDQ4PHC4uBYVl+ng1WF5mEYBxeK4Mv5k=";
   };
 
   buildInputs = [ raylib ];
@@ -52,10 +53,16 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Collection of games made with raylib";
     homepage = "https://www.raylib.com/games.html";
     license = lib.licenses.zlib;
-    inherit (raylib.meta) platforms;
+    inherit (raylib.meta)
+      platforms
+      maintainers
+      teams
+      ;
   };
 }
