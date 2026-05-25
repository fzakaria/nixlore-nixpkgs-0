From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dfhack: move env variables into env for structuredAttrs
Date: Mon, 25 May 2026 23:17:06 +0000
Message-ID: <524238.patch.55f0fdf30bb1@nixpkgs.nixlore.dev>
In-Reply-To: <524238@nixpkgs.nixlore.dev>
References: <524238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524238/commits/55f0fdf30bb191ec7ff67ae5220e39c668edb3cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b58a49e4e426db359e529159d7e08ec1ff5f02e3)
---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 23bf1b462982..1bd3a49945c9 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -145,8 +145,19 @@ stdenv.mkDerivation {
     # Use SDL_GetPrefPath since this takes XDG_DATA_HOME into account (which is correct).
     ++ optional (versionAtLeast version "52.02-r2") ./use-df-linux-dir.patch;
 
-  # gcc 11 fix
-  CXXFLAGS = optionalString (versionOlder version "0.47.05-r3") "-fpermissive";
+  env = {
+    # gcc 11 fix
+    CXXFLAGS = optionalString (versionOlder version "0.47.05-r3") "-fpermissive";
+
+    NIX_CFLAGS_COMPILE = toString (
+      [
+        "-Wno-error=deprecated-enum-enum-conversion"
+      ]
+      ++ optionals (versionOlder version "0.47") [
+        "-fpermissive"
+      ]
+    );
+  };
 
   nativeBuildInputs = [
     cmake
@@ -200,11 +211,6 @@ stdenv.mkDerivation {
     "-DCMAKE_PROJECT_TOP_LEVEL_INCLUDES=${fetchOverrides}"
   ];
 
-  NIX_CFLAGS_COMPILE = [
-    "-Wno-error=deprecated-enum-enum-conversion"
-  ]
-  ++ optionals (versionOlder version "0.47") [ "-fpermissive" ];
-
   preFixup = ''
     # Wrap dfhack scripts.
     if [ -f $out/dfhack ]; then
