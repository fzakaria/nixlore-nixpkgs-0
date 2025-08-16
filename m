From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] freecad: enable ifc unconditionally
Date: Sat, 16 Aug 2025 22:02:23 +0000
Message-ID: <434327.patch.e4732a88f3d9@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327/commits/e4732a88f3d9df3790c224f158cac8c38bfed49e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #370121

follow-up to #330190

The BIM workspace depends on ifc, there is little reason
why it should be conditional to a flag that causes a
from-source rebuild. It should just be always enabled.

(cherry picked from commit f772e38277b387b1e225987fb84ed61af38174b3)
---
 pkgs/by-name/fr/freecad/package.nix       | 6 ++----
 pkgs/by-name/fr/freecad/tests/default.nix | 2 --
 2 files changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 215101d9a4c6..e8b3cf5279e7 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -25,7 +25,7 @@
   pkg-config,
   python3Packages,
   spaceNavSupport ? stdenv.hostPlatform.isLinux,
-  ifcSupport ? false,
+  ifcSupport ? false, # Now a no-op, retained on 25.05 branch for backport compat.
   stdenv,
   swig,
   vtk,
@@ -45,6 +45,7 @@ let
     [
       boost
       gitpython # for addon manager
+      ifcopenshell
       matplotlib
       opencamlib
       pivy
@@ -56,9 +57,6 @@ let
       pyyaml # (at least for) PyrateWorkbench
       scipy
     ]
-    ++ lib.optionals ifcSupport [
-      ifcopenshell
-    ]
     ++ lib.optionals (qtVersion == 5) [
       pyside2
       pyside2-tools
diff --git a/pkgs/by-name/fr/freecad/tests/default.nix b/pkgs/by-name/fr/freecad/tests/default.nix
index 954aadaf17ff..26fa5db07640 100644
--- a/pkgs/by-name/fr/freecad/tests/default.nix
+++ b/pkgs/by-name/fr/freecad/tests/default.nix
@@ -1,9 +1,7 @@
 {
   callPackage,
-  freecad,
 }:
 {
   python-path = callPackage ./python-path.nix { };
   modules = callPackage ./modules.nix { };
-  withIfcSupport = freecad.override { ifcSupport = true; };
 }
