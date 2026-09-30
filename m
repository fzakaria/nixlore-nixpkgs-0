From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: 1.1.3 -> 1.1.4
Date: Wed, 30 Sep 2026 11:52:13 +0000
Message-ID: <568610.patch.2f8d6e82f3fc@nixpkgs.nixlore.dev>
In-Reply-To: <568610@nixpkgs.nixlore.dev>
References: <568610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568610/commits/2f8d6e82f3fc15bc5af85c4bf4f41327e77dc74f
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index b27991389cf3..712f3037a287 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -6,7 +6,6 @@
   doxygen,
   eigen,
   fetchFromGitHub,
-  fetchpatch,
   fmt,
   graphviz,
   gts,
@@ -62,13 +61,13 @@ in
 freecad-utils.makeCustomizable (
   stdenv.mkDerivation (finalAttrs: {
     pname = "freecad";
-    version = "1.1.3";
+    version = "1.1.4";
 
     src = fetchFromGitHub {
       owner = "FreeCAD";
       repo = "FreeCAD";
       tag = finalAttrs.version;
-      hash = "sha256-RP68rd19wX4gDD5PuRQ1J4Z9Qmp5HpEg6sC94RRMEdI=";
+      hash = "sha256-VB2jxacRtpLeVaCMuHqGDzNZKx5wqOJXYlbJEpDXB70=";
       fetchSubmodules = true;
     };
 
@@ -106,16 +105,6 @@ freecad-utils.makeCustomizable (
     ]
     ++ pythonDeps;
 
-    patches = [
-      ./0001-NIXOS-don-t-ignore-PYTHONPATH.patch
-      (fetchpatch {
-        # https://github.com/FreeCAD/FreeCAD/pull/30899
-        # fix COIN3D_MICRO_VERSION regex for coin 4.0.10
-        url = "https://github.com/FreeCAD/FreeCAD/commit/e3e56059865849c6b1c85161f69183ad872414e3.patch";
-        hash = "sha256-qe0wn7DwvQT/pmrSCa44+orMetztpw8DZ+NhDJEYAMw=";
-      })
-    ];
-
     postPatch = ''
       substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
         --replace-fail 'self.gmsh_bin = ""' 'self.gmsh_bin = "${lib.getExe gmsh}"'
