From: "nemeott" <123220311+nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore-evolution: 3.7.0-unstable-2026-03-03 -> musescore-evolution: 3.7.0-unstable-2026-03-11
Date: Sun, 15 Mar 2026 23:46:43 +0000
Message-ID: <500250.patch.cd78c07933f2@nixpkgs.nixlore.dev>
In-Reply-To: <500250@nixpkgs.nixlore.dev>
References: <500250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500250/commits/cd78c07933f2986bd5b17037765bfd543f3cc0ac
X-GitHub-Login: nemeott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update package and remove patch (fixed in MuseScore Evolution now)
---
 pkgs/by-name/mu/musescore-evolution/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
index 833ca12c694d..75272cd2e6ef 100644
--- a/pkgs/by-name/mu/musescore-evolution/package.nix
+++ b/pkgs/by-name/mu/musescore-evolution/package.nix
@@ -22,26 +22,21 @@
   libopus,
   tinyxml-2,
   qt5, # Needed for musescore 3.X
-  fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "musescore-evolution";
-  version = "3.7.0-unstable-2026-03-03";
+  version = "3.7.0-unstable-2026-03-11";
 
   src = fetchFromGitHub {
     owner = "Jojo-Schmitz";
     repo = "MuseScore";
-    rev = "67504236fa073783f6616545185ec8bde6c22647";
-    hash = "sha256-QUUvUkdrJ4iL6cgDob+PdVRZp44kzHeoOi2N0Xb51To=";
+    rev = "2713642a8a0378f6d6465bbf6fdc74aaa21b4c85";
+    hash = "sha256-FQiAcb9vihdyQt2tZHMLMBp72e/i5xieVoQMVh5BrP4=";
   };
 
   patches = [
     ./musescore-evolution-pch-fix.patch
-    (fetchpatch {
-      url = "https://github.com/Jojo-Schmitz/MuseScore/commit/bbaa38ba2babb339043f87d50cec3240ca49fe0b.patch";
-      hash = "sha256-TbbrBo4uWCHeAs0Er3eYL+i0JWafI0zhetLpFjN0xg8=";
-    })
   ];
 
   # From top-level CMakeLists.txt:
