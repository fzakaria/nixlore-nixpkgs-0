From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/12] prusa-slicer: remove super-slicer handling
Date: Sun, 01 Nov 2026 15:21:33 +0000
Message-ID: <581801.patch.7d7f14d73b5d@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/7d7f14d73b5d1eb2434b34e32969e817e9f97086
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that super-slicer is packaged without depending on the internals of
the prusa-slicer package definition, remove code in the prusa-slicer
definition that exists purely to handle super-slicer being a downstream
dependency.

No derivation changes as a result of this commit.
---
 pkgs/by-name/pr/prusa-slicer/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 3de94f26f347..48fd2f10c408 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -63,7 +63,6 @@ clangStdenv.mkDerivation (finalAttrs: {
     rev = "version_${finalAttrs.version}";
   };
 
-  # only applies to prusa slicer because super-slicer overrides *all* patches
   patches = [
     # https://github.com/NixOS/nixpkgs/issues/415703
     # https://gitlab.archlinux.org/archlinux/packaging/packages/prusa-slicer/-/merge_requests/5
@@ -75,8 +74,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     ./catch2_3_15.patch
   ];
 
-  # (not applicable to super-slicer fork)
-  postPatch = lib.optionalString (finalAttrs.pname == "prusa-slicer") (
+  postPatch = (
     # Patch required for GCC 14, but breaks on clang
     lib.optionalString clangStdenv.cc.isGNU ''
       substituteInPlace src/slic3r-arrange/include/arrange/DataStoreTraits.hpp \
@@ -205,9 +203,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     fi
 
     # Fix resources folder location on macOS
-    substituteInPlace src/${
-      if finalAttrs.pname == "prusa-slicer" then "CLI/Setup.cpp" else "PrusaSlicer.cpp"
-    } \
+    substituteInPlace src/CLI/Setup.cpp \
       --replace-fail "#ifdef __APPLE__" "#if 0"
   '';
 
