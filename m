From: "DroidCoil" <168860683+DroidCoil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] Update default.nix
Date: Sun, 04 Jan 2026 21:32:38 +0000
Message-ID: <476960.patch.35e6491ede60@nixpkgs.nixlore.dev>
In-Reply-To: <476960@nixpkgs.nixlore.dev>
References: <476960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476960/commits/35e6491ede6082c1d0d403c629a9129ae4f9f107
X-GitHub-Login: DroidCoil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/dwarf-fortress/dfhack/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index c3c1d9b988e0..0072e9145759 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -127,6 +127,7 @@ stdenv.mkDerivation {
     # Use SDL_GetPrefPath since this takes XDG_DATA_HOME into account (which is correct).
     ++ optional (versionAtLeast version "52.02-r2") ./use-df-linux-dir.patch;
 
+
   # gcc 11 fix
   CXXFLAGS = optionalString (versionOlder version "0.47.05-r3") "-fpermissive";
 
@@ -195,10 +196,11 @@ stdenv.mkDerivation {
     "-DSTONESENSE_INTERNAL_SO=OFF"
   ];
 
-  NIX_CFLAGS_COMPILE = [
-    "-Wno-error=deprecated-enum-enum-conversion"
-  ]
-  ++ optionals (versionOlder version "0.47") [ "-fpermissive" ];
+NIX_CFLAGS_COMPILE = [
+  "-Wno-error=unused-result"
+  "-Wno-unused-result"
+  "-Wno-error=deprecated-enum-enum-conversion"
+] ++ optionals (versionOlder version "0.47") [ "-fpermissive" ];
 
   preFixup = ''
     # Wrap dfhack scripts.
