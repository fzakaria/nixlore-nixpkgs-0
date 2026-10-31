From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sweethome3d.application: 7.5 -> 7.6.1
Date: Sat, 31 Oct 2026 20:45:15 +0000
Message-ID: <581530.patch.c33d1fd4c663@nixpkgs.nixlore.dev>
In-Reply-To: <581530@nixpkgs.nixlore.dev>
References: <581530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581530/commits/c33d1fd4c663b587d9f7c31df03bd5cf569b6155
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A manual update is needed due to the double loading of UserPreferences, which is
handled through patching. Also, fix GL loading by enabling offload rendering.

closes #71752
---
 pkgs/applications/misc/sweethome3d/default.nix | 4 ++--
 pkgs/applications/misc/sweethome3d/linux.nix   | 6 +++++-
 2 files changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/sweethome3d/default.nix b/pkgs/applications/misc/sweethome3d/default.nix
index 976be3b8e862..0da213e0e62d 100644
--- a/pkgs/applications/misc/sweethome3d/default.nix
+++ b/pkgs/applications/misc/sweethome3d/default.nix
@@ -7,11 +7,11 @@
 
 let
   pname = "sweethome3d";
-  version = "7.5";
+  version = "7.6.1";
 
   src = fetchzip {
     url = "mirror://sourceforge/sweethome3d/SweetHome3D-${version}-src.zip";
-    hash = "sha256-+rAhq5sFXC34AMYCcdAYZzrUa3LDy4S5Zid4DlEVvTQ=";
+    hash = "sha256-6ZPQo9ZFiUMeQKagxs2rtyi8r99Wtimt/1tqn60GwPc=";
   };
 
   patches = [
diff --git a/pkgs/applications/misc/sweethome3d/linux.nix b/pkgs/applications/misc/sweethome3d/linux.nix
index c76a9d54ca18..36e91da51fdb 100644
--- a/pkgs/applications/misc/sweethome3d/linux.nix
+++ b/pkgs/applications/misc/sweethome3d/linux.nix
@@ -75,6 +75,10 @@ stdenv.mkDerivation {
   ];
 
   postPatch = ''
+    substituteInPlace src/com/eteks/sweethome3d/SweetHome3DBootstrap.java \
+      --replace-fail '"com.eteks.sweethome3d",' \
+        '"com.eteks.sweethome3d", "com.sm.sweethome3d",'
+
     addAutoPatchelfSearchPath ${jdk}/lib/openjdk/lib/
     autoPatchelf lib
 
@@ -124,7 +128,7 @@ stdenv.mkDerivation {
     makeWrapper ${jdk}/bin/java $out/bin/${meta.mainProgram} \
       --prefix XDG_DATA_DIRS : "$XDG_ICON_DIRS:${gtk3.out}/share:${gsettings-desktop-schemas}/share:$out/share:$GSETTINGS_SCHEMAS_PATH" \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}" \
-      --add-flags "-Dsun.java2d.opengl=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
+      --add-flags "-Dsun.java2d.opengl=true -Dcom.eteks.sweethome3d.j3d.useOffScreen3DView=true -jar $out/share/java/SweetHome3D-${version}.jar -cp $out/share/java/Furniture.jar:$out/share/java/Textures.jar:$out/share/java/Help.jar -d${toString stdenv.hostPlatform.parsed.cpu.bits}"
 
 
     # remember the store paths found inside the .jar libraries. note that
