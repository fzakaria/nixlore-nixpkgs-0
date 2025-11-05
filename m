From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] freecad: find gmsh via path
Date: Wed, 05 Nov 2025 21:01:27 +0000
Message-ID: <458943.patch.10a667073ebb@nixpkgs.nixlore.dev>
In-Reply-To: <458943@nixpkgs.nixlore.dev>
References: <458943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458943/commits/10a667073ebbbb24b3a468a00ed091899abca1f8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 52 +++++++++++++++++++----------
 1 file changed, 35 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 22fbb4681e8b..1a8ac28944e7 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -51,6 +51,12 @@ let
     vtk
   ];
 
+  externalTools = [
+    libredwg
+    gmsh # gmsh FEM plugin for meshing
+    which # for locating tools
+  ];
+
   freecad-utils = callPackage ./freecad-utils.nix { inherit (python3Packages) python; };
 in
 freecad-utils.makeCustomizable (
@@ -116,13 +122,32 @@ freecad-utils.makeCustomizable (
         url = "https://github.com/FreeCAD/FreeCAD/commit/60aa5ff3730d77037ffad0c77ba96b99ef0c7df3.patch?full_index=1";
         hash = "sha256-K6PWQ1U+/fsjDuir7MiAKq71CAIHar3nKkO6TKYl32k=";
       })
+      # required for gmsh path patch to apply, preference entry to set Gmsh log verbosity
+      (fetchpatch {
+        url = "https://github.com/FreeCAD/FreeCAD/commit/be8dfbfc7e4435faf84c20d641ba67330e35cdab.patch?full_index=1";
+        hash = "sha256-ERRrIaARL8xC8j5dhQ6Dvvs1tysHyvFEcLUNG0BAZzQ=";
+      })
+      # required for gmsh patch to apply, preference entry to set Gmsh number of threads
+      (fetchpatch {
+        url = "https://github.com/FreeCAD/FreeCAD/commit/ad414a1878634c82a773ec6a9f95a29f2914b625.patch?full_index=1";
+        hash = "sha256-cEgG1c6VqEiklEHIQQ2FF2aTb9d9OwII+6K8PQK6O/o=";
+      })
+      # required for gmsh path patch to apply, updates some UI strings
+      (fetchpatch {
+        url = "https://github.com/FreeCAD/FreeCAD/commit/dd702da1bc014ca8282d8da2ea24674ff8120b59.patch?full_index=1";
+        hash = "sha256-pnutlGBoUpws5kfjcOgUJ6Lty5LatPkl2qeSOgpShfE=";
+        includes = [
+          "src/Mod/Fem/Gui/DlgSettingsFemGmsh.ui"
+          "src/Mod/Fem/Gui/DlgSettingsFemGmshImp.cpp"
+        ];
+      })
+      # allow loading gmsh from PATH
+      (fetchpatch {
+        url = "https://github.com/FreeCAD/FreeCAD/commit/8a7314631131339d58d3b00626875969a5298bd2.patch?full_index=1";
+        hash = "sha256-RWZ3ndED2OSvUcfwCUO19Q73OOLSy7U0mridKfJx1RI=";
+      })
     ];
 
-    postPatch = ''
-      substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
-        --replace-fail 'self.gmsh_bin = "gmsh"' 'self.gmsh_bin = "${lib.getExe gmsh}"'
-    '';
-
     cmakeFlags = [
       "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
       "-DBUILD_DRAWING=ON"
@@ -134,18 +159,11 @@ freecad-utils.makeCustomizable (
       "-DREECAD_USE_EXTERNAL_KDL=ON"
     ];
 
-    qtWrapperArgs =
-      let
-        binPath = lib.makeBinPath [
-          libredwg
-          which # for locating tools
-        ];
-      in
-      [
-        "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
-        "--prefix PATH : ${binPath}"
-        "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
-      ];
+    qtWrapperArgs = [
+      "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
+      "--prefix PATH : ${lib.makeBinPath externalTools}"
+      "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
+    ];
 
     postFixup = ''
       mv $out/share/doc $out
