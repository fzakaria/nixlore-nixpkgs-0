From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xonotic: add meta.mainProgram
Date: Sun, 30 Aug 2026 17:01:05 +0000
Message-ID: <558105.patch.86a37a5d4e22@nixpkgs.nixlore.dev>
In-Reply-To: <558105@nixpkgs.nixlore.dev>
References: <558105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558105/commits/86a37a5d4e229a58b14bf822e3b970793727fa57
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/xonotic/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/games/xonotic/default.nix b/pkgs/games/xonotic/default.nix
index 8c5f4a7f3975..3dced799e8dc 100644
--- a/pkgs/games/xonotic/default.nix
+++ b/pkgs/games/xonotic/default.nix
@@ -204,6 +204,15 @@ let
             --add-needed ${libtheora}/lib/libtheora.so \
             $out/bin/xonotic-sdl
       '';
+
+    meta.mainProgram = "xonotic-${
+      if withSDL then
+        "sdl"
+      else if withGLX then
+        "glx"
+      else
+        "dedicated"
+    }";
   };
 
 in
@@ -232,6 +241,7 @@ rec {
         desktopItems = [ desktopItem ];
         meta = meta // {
           hydraPlatforms = [ ];
+          mainProgram = if withSDL || withGLX then "xonotic" else "xonotic-dedicated";
         };
       }
       (
