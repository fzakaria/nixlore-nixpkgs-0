From: "noradtux" <noradtux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: 2.9.4 -> 2.9.5
Date: Wed, 20 May 2026 14:39:15 +0000
Message-ID: <522253.patch.306eb06af290@nixpkgs.nixlore.dev>
In-Reply-To: <522253@nixpkgs.nixlore.dev>
References: <522253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522253/commits/306eb06af290436be78c0d6b874cd8dd149eca77
X-GitHub-Login: noradtux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prusa-slicer/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index d9661ec1d9c4..2529acf23b33 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -19,6 +19,7 @@
   gmp,
   gtk3,
   hicolor-icon-theme,
+  hidapi,
   libpng,
   mpfr,
   nanosvg,
@@ -61,14 +62,14 @@ let
 in
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "prusa-slicer";
-  version = "2.9.4";
+  version = "2.9.5";
   # Build with clang even on Linux, because GCC uses absolutely obscene amounts of memory
   # on this particular code base (OOM with 32GB memory and --cores 16 on GCC, succeeds
   # with --cores 32 on clang).
   src = fetchFromGitHub {
     owner = "prusa3d";
     repo = "PrusaSlicer";
-    hash = "sha256-1ilgr9RaIoWvj0TDVc20XjjUUcNtnicR7KlE0ii3GQE=";
+    hash = "sha256-tVC/hIykg0flc9HgB4ddJqUEVolZ4Lu/Cx5I10Z2eCI=";
     rev = "version_${finalAttrs.version}";
   };
 
@@ -132,6 +133,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     gmp
     gtk3
     hicolor-icon-theme
+    hidapi
     libpng
     mpfr
     nanosvg-fltk
