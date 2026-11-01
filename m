From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] prusa-slicer: remove unnecessary override args
Date: Sun, 01 Nov 2026 15:21:34 +0000
Message-ID: <581801.patch.f3c88d1175ae@nixpkgs.nixlore.dev>
In-Reply-To: <581801@nixpkgs.nixlore.dev>
References: <581801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581801/commits/f3c88d1175aee4cc4b83fa14e6a40c30a18a52d9
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove overrides in the package definition that seem to only exist for
the benefit of the super-slicer fork.  This is more of a breaking
change, since it's possible there are external consumers of this package
that rely on having access to these overrides.

No derivation changes as a result of this commit.
---
 pkgs/by-name/pr/prusa-slicer/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pr/prusa-slicer/package.nix b/pkgs/by-name/pr/prusa-slicer/package.nix
index 48fd2f10c408..07f3bccd0b99 100644
--- a/pkgs/by-name/pr/prusa-slicer/package.nix
+++ b/pkgs/by-name/pr/prusa-slicer/package.nix
@@ -42,14 +42,7 @@
   z3,
   libjpeg,
   nix-update-script,
-  wxGTK-override ? null,
-  opencascade-override ? null,
 }:
-let
-  wxGTK-override' = if wxGTK-override == null then wxwidgets_3_2 else wxGTK-override;
-  opencascade-override' =
-    if opencascade-override == null then opencascade-occt_7_6_1 else opencascade-override;
-in
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "prusa-slicer";
   version = "2.9.7";
@@ -111,7 +104,7 @@ clangStdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    wxGTK-override'
+    wxwidgets_3_2
   ]
   ++ lib.optionals clangStdenv.hostPlatform.isLinux [
     wrapGAppsHook3
@@ -132,11 +125,11 @@ clangStdenv.mkDerivation (finalAttrs: {
     mpfr
     nanosvg-fltk
     nlopt
-    opencascade-override'
+    opencascade-occt_7_6_1
     openvdb
     qhull
     onetbb
-    wxGTK-override'
+    wxwidgets_3_2
     libbgcode
     heatshrink
     catch2_3
