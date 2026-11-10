From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] sweethome3d: make the Java2D OpenGL pipeline opt-in
Date: Tue, 10 Nov 2026 21:26:52 +0000
Message-ID: <586416.patch.1438c0c8c7e5@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/1438c0c8c7e5510d0b947449566b52bf1884b783
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d/linux.nix   |  3 ++-
 pkgs/by-name/sw/sweethome3d/package.nix | 28 ++++++++++++++++---------
 2 files changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sw/sweethome3d/linux.nix b/pkgs/by-name/sw/sweethome3d/linux.nix
index 1d9972de267f..576f73bd82b1 100644
--- a/pkgs/by-name/sw/sweethome3d/linux.nix
+++ b/pkgs/by-name/sw/sweethome3d/linux.nix
@@ -21,6 +21,7 @@
   meta,
   patches,
   passthru,
+  enableJava2dOpenGL,
 }:
 
 let
@@ -128,7 +129,7 @@ stdenv.mkDerivation {
     makeWrapper ${jdk}/bin/java $out/bin/${meta.mainProgram} \
       --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
-      --add-flags "-Dsun.java2d.opengl=true -Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+      --add-flags "${lib.optionalString enableJava2dOpenGL "-Dsun.java2d.opengl=true "}-Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
 
 
     # remember the store paths found inside the .jar libraries. note that
diff --git a/pkgs/by-name/sw/sweethome3d/package.nix b/pkgs/by-name/sw/sweethome3d/package.nix
index 91c881eb6501..c06d29b83a9b 100644
--- a/pkgs/by-name/sw/sweethome3d/package.nix
+++ b/pkgs/by-name/sw/sweethome3d/package.nix
@@ -4,6 +4,9 @@
   fetchzip,
   stdenv,
   callPackage,
+
+  # Smoother 2D views, but they stop repainting under XWayland
+  enableJava2dOpenGL ? false,
 }:
 
 let
@@ -45,14 +48,19 @@ let
     furniture-editor = throw "'sweethome3d.furniture-editor' has been renamed to 'sweethome3d-furniture-editor'";
     textures-editor = throw "'sweethome3d.textures-editor' has been renamed to 'sweethome3d-textures-editor'";
   };
+
+  common = {
+    inherit
+      pname
+      version
+      src
+      meta
+      patches
+      passthru
+      ;
+  };
 in
-callPackage (if stdenv.hostPlatform.isDarwin then ./darwin.nix else ./linux.nix) {
-  inherit
-    pname
-    version
-    src
-    meta
-    patches
-    passthru
-    ;
-}
+if stdenv.hostPlatform.isDarwin then
+  callPackage ./darwin.nix common
+else
+  callPackage ./linux.nix (common // { inherit enableJava2dOpenGL; })
