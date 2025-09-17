From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] prusa-slicer: 2.9.2 -> 2.9.3
Date: Wed, 17 Sep 2025 16:32:02 +0000
Message-ID: <443800.patch.c4affc80334d@nixpkgs.nixlore.dev>
In-Reply-To: <443800@nixpkgs.nixlore.dev>
References: <443800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443800/commits/c4affc80334d4c55125dac76c295aa262ada9ffc
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 3a44a7ee4736..e0e5a32ab5b9 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -24,6 +24,7 @@
   mpfr,
   nanosvg,
   nlopt,
+  nlohmann_json,
   opencascade-occt_7_6_1,
   openvdb,
   qhull,
@@ -62,12 +63,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prusa-slicer";
-  version = "2.9.2";
+  version = "2.9.3";
 
   src = fetchFromGitHub {
     owner = "prusa3d";
     repo = "PrusaSlicer";
-    hash = "sha256-j/fdEgcFq0nWBLpyapwZIbBIXCnqEWV6Tk+6sTHk/Bc=";
+    hash = "sha256-B2uHrh09xKehmxnk3I4MHIjBfB/pGgFXC6R5k10JoJY=";
     rev = "version_${finalAttrs.version}";
   };
 
@@ -133,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
     catch2_3
     webkitgtk_4_1
     z3
+    nlohmann_json
   ]
   ++ lib.optionals withSystemd [
     systemd
