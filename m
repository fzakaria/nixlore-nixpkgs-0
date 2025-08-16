From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] freecad: enable gmsh integration
Date: Sat, 16 Aug 2025 22:02:28 +0000
Message-ID: <434327.patch.02e44a75c8b9@nixpkgs.nixlore.dev>
In-Reply-To: <434327@nixpkgs.nixlore.dev>
References: <434327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434327/commits/02e44a75c8b99d760c702935c4b90232dad53c3e
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c7e08edcf0761463a2d89a9688c96fc07cb30de4)
---
 pkgs/by-name/fr/freecad/package.nix | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index e53a07da2970..0e12c0d1ca10 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -37,6 +37,8 @@
   qt5,
   qt6,
   nix-update-script,
+  gmsh,
+  which,
 }:
 let
   pythonDeps =
@@ -151,6 +153,11 @@ freecad-utils.makeCustomizable (
       })
     ];
 
+    postPatch = ''
+      substituteInPlace src/Mod/Fem/femmesh/gmshtools.py \
+        --replace-fail 'self.gmsh_bin = "gmsh"' 'self.gmsh_bin = "${lib.getExe gmsh}"'
+    '';
+
     cmakeFlags = [
       "-Wno-dev" # turns off warnings which otherwise makes it hard to see what is going on
       "-DBUILD_DRAWING=ON"
@@ -191,13 +198,20 @@ freecad-utils.makeCustomizable (
 
     dontWrapGApps = true;
 
-    qtWrapperArgs = [
-      "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
-      "--prefix PATH : ${libredwg}/bin"
-      "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
-      "\${gappsWrapperArgs[@]}"
-    ]
-    ++ lib.optionals (!withWayland) [ "--set QT_QPA_PLATFORM xcb" ];
+    qtWrapperArgs =
+      let
+        binPath = lib.makeBinPath [
+          libredwg
+          which # for locating tools
+        ];
+      in
+      [
+        "--set COIN_GL_NO_CURRENT_CONTEXT_CHECK 1"
+        "--prefix PATH : ${binPath}"
+        "--prefix PYTHONPATH : ${python3Packages.makePythonPath pythonDeps}"
+        "\${gappsWrapperArgs[@]}"
+      ]
+      ++ lib.optionals (!withWayland) [ "--set QT_QPA_PLATFORM xcb" ];
 
     postFixup = ''
       mv $out/share/doc $out
